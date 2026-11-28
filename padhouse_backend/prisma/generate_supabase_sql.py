import sqlite3
import json
import re
from datetime import datetime, timezone

SQLITE_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\dev.db"
SCHEMA_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\full_schema_utf8.sql"
OUTPUT_PATH = r"d:\WORK\web\Padhouse\padhouse_backend\prisma\supabase_dump.sql"

with open(SCHEMA_PATH, "r", encoding="utf-8") as f:
    schema_sql = f.read()

# 1. Idempotent CREATE TYPE
def make_type_idempotent(match):
    type_name = match.group(1)
    enum_values = match.group(2)
    return f"""DO $$ BEGIN
    CREATE TYPE "{type_name}" AS ENUM ({enum_values});
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;"""

schema_sql = re.sub(
    r'CREATE TYPE "([^"]+)" AS ENUM \(([^)]+)\);',
    make_type_idempotent,
    schema_sql
)

# 2. Idempotent CREATE TABLE
schema_sql = re.sub(r'CREATE TABLE "([^"]+)"', r'CREATE TABLE IF NOT EXISTS "\1"', schema_sql)

# 3. Idempotent CREATE INDEX & CREATE UNIQUE INDEX
schema_sql = re.sub(r'CREATE UNIQUE INDEX "([^"]+)"', r'CREATE UNIQUE INDEX IF NOT EXISTS "\1"', schema_sql)
schema_sql = re.sub(r'CREATE INDEX "([^"]+)"', r'CREATE INDEX IF NOT EXISTS "\1"', schema_sql)

# 4. Idempotent FOREIGN KEYS (ADD CONSTRAINT)
def make_fk_idempotent(match):
    table_name = match.group(1)
    constraint_name = match.group(2)
    rest = match.group(3)
    return f"""DO $$ BEGIN
    ALTER TABLE "{table_name}" ADD CONSTRAINT "{constraint_name}" {rest};
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;"""

schema_sql = re.sub(
    r'ALTER TABLE "([^"]+)" ADD CONSTRAINT "([^"]+)" ([^;]+);',
    make_fk_idempotent,
    schema_sql
)

# SQLite Connection
conn = sqlite3.connect(SQLITE_PATH)
conn.row_factory = sqlite3.Row
cur = conn.cursor()

TABLE_ORDER = [
    'User',
    'CustomerProfile',
    'Address',
    'Category',
    'Product',
    'ProductImage',
    'ProductVariant',
    'Inventory',
    'InventoryMovement',
    'Cart',
    'CartItem',
    'Order',
    'OrderItem',
    'OrderStatusHistory',
    'Review',
    'Warranty',
    'Coupon',
    'CouponRedemption',
    'Competitor',
    'CompetitorProductMatch',
    'CompetitorPriceHistory',
    'CompetitorPromotion',
    'SocialAccount',
    'SocialAnalyticsSnapshot',
    'ContentCalendarItem',
    'Bundle',
    'BundleItem',
    'FlashSale',
    'FlashSaleItem',
    'GiftCard',
    'LoyaltyAccount',
    'LoyaltyTransaction',
    'Referral',
    'RefreshToken'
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

    # Numeric check
    if isinstance(val, (int, float)):
        # But wait: is it a timestamp stored as int in SQLite?
        # Check column name
        if col_name.endswith('At') or col_name.endswith('Date') or col_name in ('historyStart', 'recordedDate', 'startDate', 'endDate'):
            # Convert timestamp ms to ISO string
            try:
                if val > 100000000000: # ms
                    dt = datetime.fromtimestamp(val / 1000.0, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S.%f')[:-3] + '+00'
                    return f"'{dt}'"
                elif val > 1000000000: # seconds
                    dt = datetime.fromtimestamp(val, tz=timezone.utc).strftime('%Y-%m-%d %H:%M:%S') + '+00'
                    return f"'{dt}'"
            except:
                pass
        return str(val)

    s = str(val)

    # Check if string is integer timestamp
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

    # Normal string escaping: single quotes -> ''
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
        
        insert_sql = f'-- =============================================\n-- Data for {table} ({len(rows)} records)\n-- =============================================\nINSERT INTO "{table}" ({col_list_str})\nVALUES\n'
        insert_sql += ",\n".join(lines)
        insert_sql += "\nON CONFLICT DO NOTHING;\n"
        insert_blocks.append(insert_sql)
    except Exception as e:
        print(f"Error extracting {table}: {e}")

now_str = datetime.now(timezone.utc).isoformat()
final_sql = f"""-- ========================================================
-- PadHouse Supabase / PostgreSQL Complete Database Setup
-- Generated: {now_str}
-- Complete Tables, Types, Indexes, Constraints, & Seed Data
-- ========================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

{schema_sql}

-- ========================================================
-- DATA INSERTS ({len(insert_blocks)} Tables with Seed Data)
-- ========================================================

""" + "\n".join(insert_blocks)

with open(OUTPUT_PATH, "w", encoding="utf-8") as f:
    f.write(final_sql)

print(f"Successfully generated {OUTPUT_PATH}")
print(f"Total size: {len(final_sql)} characters")
