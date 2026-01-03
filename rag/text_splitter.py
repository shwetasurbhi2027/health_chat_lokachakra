from langchain_text_splitters import RecursiveCharacterTextSplitter


def split_documents_into_chunks(documents):
    """
    Splits loaded documents into smaller overlapping chunks
    suitable for semantic search.
    """

    splitter = RecursiveCharacterTextSplitter(
        chunk_size=500,
        chunk_overlap=100
    )

    return splitter.split_documents(documents)
