from flask import Flask, jsonify
app = Flask(__name__)
@app.route('/')
def index():
    return jsonify(message='Homework 11 CI/CD', student='刘松凌24281167')
@app.route('/health')
def health():
    return jsonify(status='ok')

