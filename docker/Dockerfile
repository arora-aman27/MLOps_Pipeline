FROM python:3.10
COPY model.pkl
RUN pip install fastapi scikit-learn
CMD ["uvicorn","app:app"]