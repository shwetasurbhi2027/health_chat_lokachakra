import os

from rag.document_loader import load_documents_from_folder
from rag.text_splitter import split_documents_into_chunks
from rag.vector_store import VectorStore


class RAGEngine:
    def __init__(self, documents_base_path="RAG/documents"):
        """
        Initializes the RAG engine:
        - loads documents
        - chunks them
        - builds vector index
        This should run ONCE at app startup.
        """

        self.documents_base_path = documents_base_path
        self.vector_store = VectorStore()
        self.initialized = False

        self._initialize_rag()

    def _initialize_rag(self):
        """
        Loads and prepares all documents for retrieval.
        """

        all_documents = []

        # Load documents from each category
        for folder in ["manuals", "policies", "certificates"]:
            folder_path = os.path.join(self.documents_base_path, folder)
            if os.path.exists(folder_path):
                docs = load_documents_from_folder(folder_path)
                all_documents.extend(docs)

        if not all_documents:
            print("⚠️ No documents found for RAG")
            return

        print(f"Loaded {len(all_documents)} document pages")

        # Split documents into chunks
        chunks = split_documents_into_chunks(all_documents)
        print(f"Split into {len(chunks)} chunks")

        if not chunks:
            print("⚠️ No chunks created for RAG")
            return

        # Build vector index
        self.vector_store.build_index(chunks)
        self.initialized = True

    def query(self, user_query: str, top_k: int = 3):
        """
        Handles a user query using RAG retrieval.
        Returns relevant document text or None if not confident.
        """

        # ---- Safety checks ----
        if not self.initialized:
            print("⚠️ RAG not initialized")
            return None

        if not user_query or not user_query.strip():
            return None

        retrieved_chunks = self.vector_store.search(
            user_query,
            top_k=top_k
        )

        if not retrieved_chunks:
            return None

        # Combine retrieved text
        context = "\n\n".join(
            chunk.page_content for chunk in retrieved_chunks
            if chunk.page_content
        )

        if not context.strip():
            return None

        return context
