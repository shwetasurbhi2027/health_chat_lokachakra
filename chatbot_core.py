from planner import run_query_planner
from execution_router import execute_plan


def chatbot_response(user_query: str, user_id: str) -> str:
    plan = run_query_planner(user_query)
    print("🧠 FINAL PLAN:", plan)

    if plan is None:
        return "I couldn’t understand your request."

    response = execute_plan(plan, user_id)

    if response is None:
        return "The system is temporarily unavailable."

    return response
