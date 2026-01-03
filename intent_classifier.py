import pickle
import numpy as np
from sentence_transformers import SentenceTransformer

# Load model (CPU recommended for Flask POC)
model = SentenceTransformer(
    "sentence-transformers/all-mpnet-base-v2",
    device="cpu"
)

# Load intent vectors
with open("intent_vectors.pkl", "rb") as f:
    intent_vectors = pickle.load(f)

THRESHOLD = 0.40

def predict_intent(query: str):
    query_vec = model.encode(
        [query],
        convert_to_numpy=True,
        normalize_embeddings=True
    )[0]

    scores = {}
    for intent, vec in intent_vectors.items():
        scores[intent] = float(np.dot(query_vec, vec))

    best_intent = max(scores, key=scores.get)
    confidence = scores[best_intent]

    if confidence < THRESHOLD:
        return "fallback", round(confidence, 3), best_intent

    return best_intent, round(confidence, 3), None
