# from intent_classifier import predict_intent
# print("🔥 NEW PLANNER LOADED 🔥")

# INTENT_CONFIDENCE_THRESHOLD = 0.55

# # 🔹 Expanded keywords for RAG (VERY IMPORTANT)
# RAG_KEYWORDS = [
#     "policy",
#     "guideline",
#     "regulation",
#     "what does",
#     "what is",
#     "what are",
#     "how does",
#     "do in",
#     "explain",
#     "define",
#     "documentation",
#     "standard",
#     "law",
#     "rules",
#     "ai",
#     "chatbot",
#     "healthcare",
#     "medical",
#     "hospital",
#     "patient",
# ]

# # 🔹 Transactional keywords (forced routing)
# ORDER_KEYWORDS = ["order", "orders"]
# INVOICE_KEYWORDS = ["invoice", "bill", "billing"]
# TICKET_KEYWORDS = ["complaint", "ticket", "issue", "support"]


# def run_query_planner(user_query: str) -> dict:
#     query_lower = user_query.lower()

#     raw = predict_intent(user_query)
#     print("DEBUG raw intent output:", raw)

#     if isinstance(raw, tuple):
#         intent, confidence, _ = raw
#     else:
#         intent = raw
#         confidence = 1.0

#     # ---------------------------
#     # 1️⃣ TRANSACTIONAL (FORCED)
#     # ---------------------------
#     if any(k in query_lower for k in ORDER_KEYWORDS):
#         return {
#             "action": "list",
#             "resource": "orders",
#             "filters": {}
#         }

#     if any(k in query_lower for k in INVOICE_KEYWORDS):
#         return {
#             "action": "list",
#             "resource": "invoices",
#             "filters": {}
#         }

#     if any(k in query_lower for k in TICKET_KEYWORDS):
#         return {
#             "action": "list",
#             "resource": "tickets",
#             "filters": {}
#         }

#     # ---------------------------
#     # 2️⃣ KNOWLEDGE / HEALTHCARE → RAG
#     # ---------------------------
#     if any(k in query_lower for k in RAG_KEYWORDS):
#         return {
#             "action": "RAG",
#             "resource": "documents",
#             "user_query": user_query
#         }

#     # ---------------------------
#     # 3️⃣ LOW CONFIDENCE → RAG
#     # ---------------------------
#     if intent == "fallback" or confidence < INTENT_CONFIDENCE_THRESHOLD:
#         return {
#             "action": "RAG",
#             "resource": "documents",
#             "user_query": user_query
#         }

#     # ---------------------------
#     # 4️⃣ FINAL SAFE FALLBACK
#     # ---------------------------
#     return {
#         "action": "RAG",
#         "resource": "documents",
#         "user_query": user_query
#     }


from intent_classifier import predict_intent

print("🔥 NEW PLANNER LOADED 🔥")

# Reduced threshold slightly to better capture healthcare intents 
# that might otherwise fall into 'fallback'
INTENT_CONFIDENCE_THRESHOLD = 0.45

# 🔹 Expanded keywords for RAG
RAG_KEYWORDS = [
    "policy", "guideline", "regulation", "what does", "what is", 
    "what are", "how does", "do in", "explain", "define", 
    "documentation", "standard", "law", "rules", "ai", 
    "chatbot", "healthcare", "medical", "hospital", "patient"
]

# 🔹 Transactional keywords (forced routing)
ORDER_KEYWORDS = ["order", "orders"]
INVOICE_KEYWORDS = ["invoice", "bill", "billing"]
TICKET_KEYWORDS = ["complaint", "ticket", "issue", "support"]

def run_query_planner(user_query: str) -> dict:
    query_lower = user_query.lower()

    # Get intent prediction
    raw = predict_intent(user_query)
    print("DEBUG raw intent output:", raw)

    if isinstance(raw, tuple):
        intent, confidence, _ = raw
    else:
        intent = raw
        confidence = 1.0

    # ---------------------------
    # 1️⃣ TRANSACTIONAL (FORCED ROUTING)
    # ---------------------------
    if any(k in query_lower for k in ORDER_KEYWORDS):
        return {
            "action": "list",
            "resource": "orders",
            "user_query": user_query,  # Always include query for safety
            "filters": {}
        }

    if any(k in query_lower for k in INVOICE_KEYWORDS):
        return {
            "action": "list",
            "resource": "invoices",
            "user_query": user_query,
            "filters": {}
        }

    if any(k in query_lower for k in TICKET_KEYWORDS):
        return {
            "action": "list",
            "resource": "tickets",
            "user_query": user_query,
            "filters": {}
        }

    # ---------------------------
    # 2️⃣ KNOWLEDGE / HEALTHCARE → RAG
    # ---------------------------
    # Route to RAG if specific healthcare keywords are detected 
    # OR if intent confidence is low
    if any(k in query_lower for k in RAG_KEYWORDS) or \
       intent == "fallback" or \
       confidence < INTENT_CONFIDENCE_THRESHOLD:
        
        return {
            "action": "RAG",
            "resource": "documents",
            "user_query": user_query
        }

    # ---------------------------
    # 3️⃣ FINAL SAFE FALLBACK
    # ---------------------------
    # Default everything else to RAG to maximize use of document data
    return {
        "action": "RAG",
        "resource": "documents",
        "user_query": user_query
    }
