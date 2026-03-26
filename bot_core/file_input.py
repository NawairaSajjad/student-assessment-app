# import fitz #module from pymupdf
# import requests


# doc = input(" attach your notes, it must be pdf format")
# process_doc = fitz.open(doc)
# text = ""
# for pages in process_doc:
#     text += pages.get_text()
# print(text)
    
# chunks = []
# chunk_size = 300
# overlap_size = 50
# start = 0
# while start< len(text):
#     end = start + chunk_size
#     chunk = text[start:end]
#     chunks.append(chunk)
#     start += chunk_size-overlap_size
    
# # chunk_data = [{
# #     "chunk_id" : i+1,
# #     "text" : c,
# # }for i,c in enumerate(chunks)]

# def create_embedding(text):
#        req = requests.post("http://localhost:11434/api/embed", 
#                            json= {
#                                "model": "bge-m3",
#                                "input" : text,
#                            })
#        embedd = req.json()["embeddings"]
#        return embedd
   
# chunk_embeddings = create_embedding(chunks) 










# import fitz  # PyMuPDF
# import requests

# chunks = []
# chunk_embeddings = []


# def extract_text_from_pdf(pdf_path):
#     """Extract all text from the given PDF file."""
#     doc = fitz.open(pdf_path)
#     text = ""
#     for page in doc:
#         text += page.get_text()
#     return text


# def create_chunks(text, chunk_size=300, overlap=50):
#     """Split extracted text into overlapping chunks."""
#     global chunks
#     chunks = []

#     start = 0
#     while start < len(text):
#         end = start + chunk_size
#         chunk = text[start:end]
#         chunks.append(chunk)
#         start += chunk_size - overlap

#     return chunks


# def create_embedding(text_list):
#     """
#     Send text or list of text chunks to Ollama embed API.
#     Returns embeddings for each chunk.
#     """
#     response = requests.post(
#         "http://localhost:11434/api/embed",
#         json={
#             "model": "bge-m3",
#             "input": text_list,
#         },
#     )

#     print("Embedding API Response:", response.json())   # Optional debugging

#     return response.json()["embeddings"]


# def process_pdf(pdf_path):
#     """
#     Main function called by FastAPI:
#     - Extracts text
#     - Chunks text
#     - Creates embeddings
#     - Stores results globally
#     """
#     global chunk_embeddings

#     text = extract_text_from_pdf(pdf_path)

#     create_chunks(text)


#     chunk_embeddings = create_embedding(chunks)

#     return chunk_embeddings

import fitz  # PyMuPDF
import requests

chunks = []
chunk_embeddings = []


def extract_text_from_pdf(pdf_path):
    """Extract text from PDF."""
    doc = fitz.open(pdf_path)
    text = ""
    for page in doc:
        text += page.get_text()
    return text


def create_chunks(text, chunk_size=300, overlap=50):
    """Split text into chunks."""
    global chunks
    chunks = []

    start = 0
    while start < len(text):
        end = start + chunk_size
        chunk = text[start:end]
        chunks.append(chunk)
        start += chunk_size - overlap

    return chunks


def create_embedding(text_list):
    """Create embeddings using Ollama."""
    response = requests.post(
        "http://localhost:11434/api/embed",
        json={"model": "bge-m3", "input": text_list},
    )
    return response.json()["embeddings"]


def process_pdf(pdf_path):
    """Main function for FastAPI."""
    global chunk_embeddings

    text = extract_text_from_pdf(pdf_path)
    create_chunks(text)
    chunk_embeddings = create_embedding(chunks)

    return chunk_embeddings
