from flask import Flask, render_template, request, session, redirect, jsonify
from chatbot_core import chatbot_response

app = Flask(__name__)
app.secret_key = "dev_secret_key"


# ---------------------------
# Login Route (dummy / DB-based as you already had)
# ---------------------------
@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        user_id = request.form.get("user_id")
        session["user_id"] = user_id
        return redirect("/")
    return render_template("login.html")


# ---------------------------
# Home / Chat UI
# ---------------------------
@app.route("/")
def index():
    if "user_id" not in session:
        return redirect("/login")
    return render_template("chat.html")


# ---------------------------
# Chat API
# ---------------------------
@app.route("/chat", methods=["POST"])
def chat():
    data = request.get_json()
    user_text = data.get("message", "")
    user_id = session.get("user_id")

    response_text = chatbot_response(user_text, user_id)
    return jsonify({"reply": response_text})


# ---------------------------
# Run Server
# ---------------------------
if __name__ == "__main__":
    app.run(debug=False)
