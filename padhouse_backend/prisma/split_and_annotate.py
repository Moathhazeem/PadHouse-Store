import sqlite3
import json
import re
import os
from datetime import datetime, timezone

SQLITE_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\dev.db"
SCHEMA_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\full_schema_utf8.sql"
OUTPUT_COMBINED = r"d:\WORK\web\Padhouse\supabase_setup.sql"
PARTS_DIR = r"d:\WORK\web\Padhouse\supabase_parts"
os.makedirs(PARTS_DIR, exist_ok=True)

with open(SCHEMA_PATH, "r", encoding="utf-8") as f:
    schema_sql = f.read()

# 1. Extract and format Enums / Types
enum_matches = list(re.finditer(r'CREATE TYPE "([^"]+)" AS ENUM \(([^)]+)\);', schema_sql))
enums_sql_list = []
for m in enum_matches:
    type_name = m.group(1)
    enum_values = m.group(2)
    enums_sql_list.append(f"""DO $$ BEGIN
    CREATE TYPE "{type_name}" AS ENUM ({enum_values});
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;""")

# 2. Extract and format Tables
table_matches = list(re.finditer(r'(CREATE TABLE "([^"]+)" \([\s\S]*?\n\);)', schema_sql))
tables_sql_list = []
for m in table_matches:
    tbl_block = m.group(1)
    tbl_block = re.sub(r'CREATE TABLE "([^"]+)"', r'CREATE TABLE IF NOT EXISTS "\1"', tbl_block)
    tables_sql_list.append(tbl_block)

# 3. Extract and format Indexes
index_matches = list(re.finditer(r'(CREATE (?:UNIQUE )?INDEX "([^"]+)"[\s\S]*?;)', schema_sql))
indexes_sql_list = []
for m in index_matches:
    idx_block = m.group(1)
    idx_block = re.sub(r'CREATE UNIQUE INDEX "([^"]+)"', r'CREATE UNIQUE INDEX IF NOT EXISTS "\1"', idx_block)
    idx_block = re.sub(r'CREATE INDEX "([^"]+)"', r'CREATE INDEX IF NOT EXISTS "\1"', idx_block)
    indexes_sql_list.append(idx_block)

# 4. Extract and format Foreign Keys
fk_matches = list(re.finditer(r'ALTER TABLE "([^"]+)" ADD CONSTRAINT "([^"]+)" ([^;]+);', schema_sql))
fks_sql_list = []
for m in fk_matches:
    table_name = m.group(1)
    constraint_name = m.group(2)
    rest = m.group(3)
    fks_sql_list.append(f"""DO $$ BEGIN
    ALTER TABLE "{table_name}" ADD CONSTRAINT "{constraint_name}" {rest};
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;""")

# 5. Extract Data from SQLite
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

insert_blocks = []
for table in TABLE_ORDER:
    try:
        cur.execute(f'SELECT * FROM "{table}"')
        rows = cur.fetchall()
        if not rows:
            continue
        col_names = [d[0] for d in cur.description]
        col_list_str = ", ".join([f'"{c}"' for c in col_names])

        lines = []
        for r in rows:
            val_strs = [format_val(r[c], c, table) for c in col_names]
            lines.append(f"  ({', '.join(val_strs)})")
        
        insert_sql = f'-- Data for {table} ({len(rows)} records)\nINSERT INTO "{table}" ({col_list_str})\nVALUES\n'
        insert_sql += ",\n".join(lines)
        insert_sql += "\nON CONFLICT DO NOTHING;\n"
        insert_blocks.append(insert_sql)
    except Exception as e:
        print(f"Error extracting {table}: {e}")

# Build Part 1
part1_content = f"""-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🟢 [الجزء 1 من 4] ابدأ النسخ من هنا: الامتدادات والأنواع (Enums)    ║
-- ║  (انسخ من هذا السطر وحتى علامة توقف الجزء 1 ونفذه في Supabase)        ║
-- ╚══════════════════════════════════════════════════════════════════════╝

CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE SCHEMA IF NOT EXISTS "public";

-- تعريف الأنواع والقوائم (Enums)
""" + "\n\n".join(enums_sql_list) + f"""

-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🛑 نهاية [الجزء 1] - توقف هنا! الصق ما سبق في Supabase واضغط RUN     ║
-- ╚══════════════════════════════════════════════════════════════════════╝
"""

# Build Part 2
part2_content = f"""-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🟢 [الجزء 2 من 4] ابدأ النسخ من هنا: إنشاء الجداول والفهارس         ║
-- ║  (انسخ من هذا السطر وحتى علامة توقف الجزء 2 ونفذه في Supabase)        ║
-- ╚══════════════════════════════════════════════════════════════════════╝

-- إنشاء الجداول (Tables)
""" + "\n\n".join(tables_sql_list) + """

-- إنشاء الفهارس (Indexes)
""" + "\n\n".join(indexes_sql_list) + f"""

-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🛑 نهاية [الجزء 2] - توقف هنا! الصق ما سبق في Supabase واضغط RUN     ║
-- ╚══════════════════════════════════════════════════════════════════════╝
"""

# Build Part 3
part3_content = f"""-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🟢 [الجزء 3 من 4] ابدأ النسخ من هنا: المفاتيح الأجنبية والربط       ║
-- ║  (انسخ من هذا السطر وحتى علامة توقف الجزء 3 ونفذه في Supabase)        ║
-- ╚══════════════════════════════════════════════════════════════════════╝

-- ربط العلاقات والمفاتيح الأجنبية (Foreign Keys)
""" + "\n\n".join(fks_sql_list) + f"""

-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🛑 نهاية [الجزء 3] - توقف هنا! الصق ما سبق في Supabase واضغط RUN     ║
-- ╚══════════════════════════════════════════════════════════════════════╝
"""

# Build Part 4
part4_content = f"""-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🟢 [الجزء 4 من 4] ابدأ النسخ من هنا: إدخال البيانات المبدئية (Data) ║
-- ║  (انسخ من هذا السطر وحتى نهاية الملف ونفذه في Supabase)              ║
-- ╚══════════════════════════════════════════════════════════════════════╝

""" + "\n\n".join(insert_blocks) + f"""

-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║  🎉 اكتمل النقل بنجاح! تم إنشاء كافة الجداول وربطها وتعبئة البيانات ║
-- ╚══════════════════════════════════════════════════════════════════════╝
"""

# Combined File
combined_content = f"""-- ======================================================================
-- 🚀 PadHouse Database Setup for Supabase
-- مقسم إلى 4 أجزاء رئيسية لتسهيل التنفيذ دون مشاكل في Supabase SQL Editor
-- ======================================================================

{part1_content}

{part2_content}

{part3_content}

{part4_content}
"""

with open(OUTPUT_COMBINED, "w", encoding="utf-8") as f:
    f.write(combined_content)

with open(os.path.join(PARTS_DIR, "part1_enums.sql"), "w", encoding="utf-8") as f:
    f.write(part1_content)

with open(os.path.join(PARTS_DIR, "part2_tables.sql"), "w", encoding="utf-8") as f:
    f.write(part2_content)

with open(os.path.join(PARTS_DIR, "part3_foreign_keys.sql"), "w", encoding="utf-8") as f:
    f.write(part3_content)

with open(os.path.join(PARTS_DIR, "part4_data.sql"), "w", encoding="utf-8") as f:
    f.write(part4_content)

print("All parts and combined file generated successfully!")
