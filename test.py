from chatbot_core import chatbot_response

user_id = "u001"  # replace with real one

queries = [
    "List all my orders",
    "Show my invoices",
    "What is my latest order status?",
    "Do I have open tickets?"
]

for q in queries:
    print("User:", q)
    print("Bot:", chatbot_response(q, user_id))
    print("-" * 60)
