import sqlite3
import json
import re
import os
from datetime import datetime, timezone

SQLITE_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\dev.db"
SCHEMA_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\full_schema_utf8.sql"
OUTPUT_COMBINED = r"d:\WORK\web\Padhouse\supabase_setup.sql"

with open(SCHEMA_PATH, "r", encoding="utf-8") as f:
    schema_sql = f.read()

# 1. Enums
enum_matches = list(re.finditer(r'CREATE TYPE "([^"]+)" AS ENUM \(([^)]+)\);', schema_sql))
enums = []
for m in enum_matches:
    type_name = m.group(1)
    vals = m.group(2)
    sql = f"""DO $$ BEGIN
    CREATE TYPE "{type_name}" AS ENUM ({vals});
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;"""
    enums.append((f'النوع (Enum): {type_name}', sql))

# 2. Tables & their Indexes
table_matches = list(re.finditer(r'(CREATE TABLE "([^"]+)" \([\s\S]*?\n\);)', schema_sql))
tables = []
for m in table_matches:
    raw_tbl = m.group(1)
    tbl_name = m.group(2)
    tbl_sql = re.sub(r'CREATE TABLE "([^"]+)"', r'CREATE TABLE IF NOT EXISTS "\1"', raw_tbl)
    
    # Find indexes for this table
    # Pattern: CREATE (UNIQUE )?INDEX ... ON "tbl_name"(...);
    idx_pattern = rf'(CREATE (?:UNIQUE )?INDEX "([^"]+)" ON "{tbl_name}"[\s\S]*?;)'
    idx_matches = list(re.finditer(idx_pattern, schema_sql))
    idx_sqls = []
    for im in idx_matches:
        idx_code = im.group(1)
        idx_code = re.sub(r'CREATE UNIQUE INDEX "([^"]+)"', r'CREATE UNIQUE INDEX IF NOT EXISTS "\1"', idx_code)
        idx_code = re.sub(r'CREATE INDEX "([^"]+)"', r'CREATE INDEX IF NOT EXISTS "\1"', idx_code)
        idx_sqls.append(idx_code)
    
    combined_tbl_sql = tbl_sql
    if idx_sqls:
        combined_tbl_sql += "\n\n-- فهارس الجدول:\n" + "\n".join(idx_sqls)
    
    tables.append((f'جدول: {tbl_name}', combined_tbl_sql, tbl_name))

# 3. Foreign Keys grouped by table
fk_matches = list(re.finditer(r'ALTER TABLE "([^"]+)" ADD CONSTRAINT "([^"]+)" ([^;]+);', schema_sql))
fks_by_table = {}
for m in fk_matches:
    tbl_name = m.group(1)
    c_name = m.group(2)
    rest = m.group(3)
    fk_sql = f"""DO $$ BEGIN
    ALTER TABLE "{tbl_name}" ADD CONSTRAINT "{c_name}" {rest};
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;"""
    fks_by_table.setdefault(tbl_name, []).append(fk_sql)

fks = []
for tbl_name, fk_list in fks_by_table.items():
    fks.append((f'علاقات ومفاتيح جدول: {tbl_name}', "\n\n".join(fk_list)))

# 4. Data Inserts by table
conn = sqlite3.connect(SQLITE_PATH)
conn.row_factory = sqlite3.Row
cur = conn.cursor()

TABLE_ORDER = [
    'User', 'CustomerProfile', 'Address', 'Category', 'Product',
    'ProductImage', 'ProductVariant', 'Inventory', 'InventoryMovement',
    'Cart', 'CartItem', 'Order', 'OrderItem', 'OrderStatusHistory',
    'Review', 'Warranty', 'Coupon', 'CouponRedemption',
    'Competitor', 'CompetitorProductMatch', 'CompetitorPriceHistory', 'CompetitorPromotion',
    'SocialAccount', 'SocialAnalyticsSnapshot', 'ContentCalendarItem',
    'Bundle', 'BundleItem', 'FlashSale', 'FlashSaleItem', 'GiftCard',
    'LoyaltyAccount', 'LoyaltyTransaction', 'Referral', 'RefreshToken'
]

def format_val(val, col_name, table_name):
    if val is None:
        return "NULL"
    bool_cols = {
        'isActive', 'isRevoked', 'isDefault', 'isFeatured', 'isPrimary',
        'isVerifiedPurchase', 'isAvailable', 'isVerified'
    }
    if col_name in bool_cols:
        return "TRUE" if val in (1, True, '1', 'true', 'TRUE') else "FALSE"

    if col_name == 'ipadCompatibility' and table_name == 'Product':
        if isinstance(val, str):
            try:
                arr = json.loads(val)
                if isinstance(arr, list):
                    escaped = ["'" + str(x).replace("'", "''") + "'" for x in arr]
                    return f"ARRAY[{', '.join(escaped)}]::TEXT[]"
            except:
                pass
        return "ARRAY[]::TEXT[]"

    if isinstance(val, (int, float)):
        if col_name.endswith('At') or col_name.endswith('Date') or col_name in ('historyStart', 'recordedDate', 'startDate', 'endDate'):
            try:
                if val > 100000000000:
                    dt = datetime.fromtimestamp(val / 1000.0, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S.%f')[:-3] + '+00'
                    return f"'{dt}'"
                elif val > 1000000000:
                    dt = datetime.fromtimestamp(val, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S') + '+00'
                    return f"'{dt}'"
            except:
                pass
        return str(val)

    s = str(val)
    if s.isdigit() and (col_name.endswith('At') or col_name.endswith('Date') or col_name in ('historyStart', 'recordedDate', 'startDate', 'endDate')):
        val_int = int(s)
        try:
            if val_int > 100000000000:
                dt = datetime.fromtimestamp(val_int / 1000.0, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S.%f')[:-3] + '+00'
                return f"'{dt}'"
            elif val_int > 1000000000:
                dt = datetime.fromtimestamp(val_int, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S') + '+00'
                return f"'{dt}'"
        except:
            pass

    escaped_s = s.replace("'", "''")
    return f"'{escaped_s}'"

data_parts = []
for table in TABLE_ORDER:
    try:
        cur.execute(f'SELECT * FROM "{table}"')
        rows = cur.fetchall()
        if not rows:
            continue
        col_names = [d[0] for d in cur.description]
        col_list_str = ", ".join([f'"{c}"' for c in col_names])

        # If more than 15 rows, chunk them into chunks of 15 rows so each part is lightweight!
        chunk_size = 15
        for chunk_idx in range(0, len(rows), chunk_size):
            chunk = rows[chunk_idx:chunk_idx + chunk_size]
            lines = []
            for r in chunk:
                val_strs = [format_val(r[c], c, table) for c in col_names]
                lines.append(f"  ({', '.join(val_strs)})")
            
            insert_sql = f'INSERT INTO "{table}" ({col_list_str})\nVALUES\n'
            insert_sql += ",\n".join(lines)
            insert_sql += "\nON CONFLICT DO NOTHING;\n"

            chunk_label = f"بيانات جدول {table}"
            if len(rows) > chunk_size:
                part_num = (chunk_idx // chunk_size) + 1
                total_chunks = (len(rows) + chunk_size - 1) // chunk_size
                chunk_label += f" (دفعة {part_num} من {total_chunks} - {len(chunk)} سجل)"
            else:
                chunk_label += f" ({len(chunk)} سجل)"

            data_parts.append((chunk_label, insert_sql))
    except Exception as e:
        print(f"Error extracting {table}: {e}")

# Assemble all parts in logical sequence
raw_all_parts = []

# Part: Extension & Schema
raw_all_parts.append(('تفعيل الامتدادات والمخطط (Extensions & Schema)', 'CREATE EXTENSION IF NOT EXISTS "pgcrypto";\nCREATE SCHEMA IF NOT EXISTS "public";'))

# Enums
for title, sql in enums:
    raw_all_parts.append((title, sql))

# Tables
for title, sql, _ in tables:
    raw_all_parts.append((title, sql))

# FKs
for title, sql in fks:
    raw_all_parts.append((title, sql))

# Data Inserts
for title, sql in data_parts:
    raw_all_parts.append((title, sql))

total_parts = len(raw_all_parts)
print(f"Total granular parts created: {total_parts}")

# Format file with ultra clear separators
formatted_blocks = []
header = f"""-- ======================================================================
-- 🚀 PadHouse Supabase Database Setup (مقسم إلى {total_parts} جزء دقيق)
-- كل جزء صغير جداً ومستقل تماماً لضمان عدم حدوث أي خطأ أو ضغط في Supabase
-- طريقة الاستخدام: انسخ من علامة "ابدأ النسخ" إلى علامة "نهاية الجزء" ونفذ جزءاً بجزء
-- ======================================================================
"""
formatted_blocks.append(header)

for i, (title, sql) in enumerate(raw_all_parts, 1):
    part_str = f"""
-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🟢 [الجزء {i} من {total_parts}] ابدأ النسخ من هنا: {title}
-- ╚══════════════════════════════════════════════════════════════════════╝

{sql}

-- 🛑 نهاية [الجزء {i} من {total_parts}] ──────────────────────────────────
"""
    formatted_blocks.append(part_str)

formatted_blocks.append(f"""
-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║ 🎉 تم الانتهاء بنجاح من كافة الأجزاء الـ {total_parts}! قاعدة البيانات جاهزة 100% ║
-- ╚══════════════════════════════════════════════════════════════════════╝
""")

full_output = "\n".join(formatted_blocks)
with open(OUTPUT_COMBINED, "w", encoding="utf-8") as f:
    f.write(full_output)

print(f"File saved to {OUTPUT_COMBINED} with {total_parts} parts.")
