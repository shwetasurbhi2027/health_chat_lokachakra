def format_orders(rows):
    lines = ["📦 Your Orders:"]
    for r in rows:
        lines.append(f"- Order ID: {r['order_id']} | Status: {r['status']}")
    return "\n".join(lines)


def format_invoices(rows):
    lines = ["🧾 Your Invoices:"]
    for r in rows:
        lines.append(f"- Invoice ID: {r['invoice_id']} | Amount: ₹{r['total_amount']}")
    return "\n".join(lines)


def format_tickets(rows):
    lines = ["🎫 Your Support Tickets:"]
    for r in rows:
        lines.append(f"- Ticket ID: {r['ticket_id']} | Status: {r['status']}")
    return "\n".join(lines)
