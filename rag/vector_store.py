import faiss
import numpy as np
from sentence_transformers import SentenceTransformer


class VectorStore:
    def __init__(self):
        # Load the same embedding model used in intent classification
        self.model = SentenceTransformer("sentence-transformers/all-mpnet-base-v2")
        self.index = None
        self.documents = []

    def build_index(self, chunks):
        """
        Creates FAISS index from document chunks.
        """
        if not chunks:
            raise ValueError("No document chunks provided")

        texts = [chunk.page_content for chunk in chunks]

        print("Generating embeddings for document chunks...")
        embeddings = self.model.encode(texts, show_progress_bar=True)

        embeddings = np.array(embeddings).astype("float32")

        dimension = embeddings.shape[1]
        self.index = faiss.IndexFlatL2(dimension)
        self.index.add(embeddings)

        self.documents = chunks
        print(f"FAISS index created with {len(chunks)} chunks")

    def search(self, query, top_k=3):
        """
        Searches the FAISS index for relevant chunks.
        """
        if self.index is None:
            raise ValueError("FAISS index not built yet")

        query_embedding = self.model.encode([query]).astype("float32")
        distances, indices = self.index.search(query_embedding, top_k)

        results = []
        for idx in indices[0]:
            results.append(self.documents[idx])

        return results
