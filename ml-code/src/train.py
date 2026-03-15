import joblib
from sklearn.ensemble import RandomForestClassifier
from preprocess import load_data, preprocess
from evaluate import evaluate_model
import os

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

DATA_PATH = os.path.join(BASE_DIR, "data", "churn.csv")
MODEL_PATH = os.path.join(BASE_DIR, "models", "churn_model.pkl")

#DATA_PATH = "ml-code/data/churn.csv"
#MODEL_PATH = "ml-code/models/churn_model.pkl"


def train():

    df = load_data(DATA_PATH)

    X_train, X_test, y_train, y_test = preprocess(df)

    model = RandomForestClassifier(
        n_estimators=100,
        random_state=42
    )

    model.fit(X_train, y_train)

    evaluate_model(model, X_test, y_test)

    joblib.dump(model, MODEL_PATH)

    print("Model saved to", MODEL_PATH)


if __name__ == "__main__":
    train()