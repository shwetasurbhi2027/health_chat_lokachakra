# from rag.rag_engine import RAGEngine
# from db_tools import get_user_orders, get_user_invoices, get_user_tickets
# from response_formatter import format_orders, format_invoices, format_tickets

# # Initialize RAG once
# rag_engine = RAGEngine()


# def execute_plan(plan: dict, user_id: str) -> str:
#     action = plan.get("action")
#     resource = plan.get("resource")

#     # ---------------------------
#     # RAG (DOCUMENT / KNOWLEDGE)
#     # ---------------------------
#     if action == "RAG":
#         user_query = plan.get("user_query")

#         if not user_query:
#             return "I need more details to search the documents."

#         print("🔍 RAG QUERY TRIGGERED:", user_query)

#         result = rag_engine.query(user_query)

#         if not result:
#             return "I searched the documents but couldn’t find a clear answer."

#         return result

#     # ---------------------------
#     # ORDERS (DEMO SAFE)
#     # ---------------------------
#     if resource == "orders":
#         rows = get_user_orders(user_id)

#         # Always return a response
#         if not rows:
#             return "You do not have any orders."

#         return format_orders(rows)

#     # ---------------------------
#     # INVOICES
#     # ---------------------------
#     if resource == "invoices":
#         rows = get_user_invoices(user_id)

#         if not rows:
#             return "You do not have any invoices."

#         return format_invoices(rows)

#     # ---------------------------
#     # TICKETS
#     # ---------------------------
#     if resource == "tickets":
#         rows = get_user_tickets(user_id)

#         if not rows:
#             return "You do not have any support tickets."

#         return format_tickets(rows)

#     # ---------------------------
#     # FINAL SAFE FALLBACK
#     # ---------------------------
#     return "I can help with orders, invoices, or documentation."

from rag.rag_engine import RAGEngine
from db_tools import get_user_orders, get_user_invoices, get_user_tickets
from response_formatter import format_orders, format_invoices, format_tickets

rag_engine = RAGEngine()

def execute_plan(plan: dict, user_id: str) -> str:
    action = plan.get("action")
    resource = plan.get("resource")
    user_query = plan.get("user_query")

    # 1. RAG / Knowledge Base check
    # If the action is RAG OR if it's a general question
    if action == "RAG" or (resource == "documents"):
        if not user_query:
            return "I need a specific question to search the documents."
        
        print(f"🔍 SEARCHING DOCUMENTS FOR: {user_query}")
        result = rag_engine.query(user_query)
        return result if result else "I couldn't find information on that in the documents."

    # 2. Database Resources
    if resource == "orders":
        rows = get_user_orders(user_id)
        return format_orders(rows) if rows else "You do not have any orders."

    if resource == "invoices":
        rows = get_user_invoices(user_id)
        return format_invoices(rows) if rows else "You do not have any invoices."

    if resource == "tickets":
        rows = get_user_tickets(user_id)
        return format_tickets(rows) if rows else "You do not have any support tickets."

    # 3. Final Fallback (If planner fails, try RAG anyway)
    if user_query:
        return rag_engine.query(user_query)

    return "I can help with orders, invoices, or documentation."