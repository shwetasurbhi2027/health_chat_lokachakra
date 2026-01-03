from db import get_db_connection

# -------------------------------
# ORDERS
# -------------------------------
# def get_user_orders(user_id, limit=None):
#     conn = get_db_connection()
#     cursor = conn.cursor(dictionary=True)

#     query = """
#         SELECT o.order_id, o.status
#         FROM user_account u
#         JOIN orders o ON u.client_id = o.client_id
#         WHERE u.user_id = %s
#         ORDER BY o.order_id DESC
#     """
#     params = [user_id]

#     if limit:
#         query += " LIMIT %s"
#         params.append(limit)

#     cursor.execute(query, params)
#     rows = cursor.fetchall()

#     cursor.close()
#     conn.close()
#     return rows
def get_user_orders(user_id, limit=None):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    query = """
        SELECT o.order_id, o.status
        FROM user_account u
        LEFT JOIN orders o ON u.client_id = o.client_id
        WHERE u.user_id = %s
        ORDER BY o.order_id DESC
    """
    params = [user_id]

    if limit:
        query += " LIMIT %s"
        params.append(limit)

    cursor.execute(query, params)
    rows = cursor.fetchall()

    cursor.close()
    conn.close()

    return rows or []   # 🔴 IMPORTANT


def get_latest_order(user_id):
    orders = get_user_orders(user_id, limit=1)
    return orders[0] if orders else None


# -------------------------------
# INVOICES
# -------------------------------
def get_user_invoices(user_id, limit=None):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    query = """
        SELECT i.invoice_id, i.total_amount
        FROM user_account u
        JOIN invoice i ON u.client_id = i.client_id
        WHERE u.user_id = %s
        ORDER BY i.billing_period DESC
    """
    params = [user_id]

    if limit:
        query += " LIMIT %s"
        params.append(limit)

    cursor.execute(query, params)
    rows = cursor.fetchall()

    cursor.close()
    conn.close()
    return rows


# -------------------------------
# TICKETS
# -------------------------------
def get_user_tickets(user_id, status=None):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    query = """
        SELECT ticket_id, status
        FROM ticket
        WHERE service_request_id = %s
    """
    params = [user_id]

    if status:
        query += " AND status = %s"
        params.append(status)

    query += " ORDER BY opened_at DESC"

    cursor.execute(query, params)
    rows = cursor.fetchall()

    cursor.close()
    conn.close()
    return rows
