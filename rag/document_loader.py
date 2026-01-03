import os
from langchain_community.document_loaders import PyPDFLoader



def load_documents_from_folder(folder_path: str):
    """
    Loads all PDF documents from a given folder
    and returns a list of LangChain Document objects.
    """

    documents = []

    if not os.path.exists(folder_path):
        print(f"⚠️ Folder not found: {folder_path}")
        return documents

    for file_name in os.listdir(folder_path):
        if file_name.lower().endswith(".pdf"):
            file_path = os.path.join(folder_path, file_name)
            print(f"Loading document: {file_name}")

            loader = PyPDFLoader(file_path)
            docs = loader.load()
            documents.extend(docs)

    return documents
