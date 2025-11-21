from flask import Flask

app = Flask(__name__)

@app.get("/")
def home():
    return {"mensaje": "Hola Mundo, Flask"}

@app.get("/version")
def version():
    return {"version": "Flask==3.1.2"}

@app.get("/usuario")
def usuario():
    return {
        "id": 1,
        "nombre": "synapsis tech",
        "rol": "Master"
    }

if __name__ == "__main__":
    app.run(
        host="0.0.0.0",
        port=5000
    )


    # app.run(debug=True, port=5000)
    # app.run(debug=False, port=5000)