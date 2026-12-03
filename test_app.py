from app import app

def test_index():
    response = app.test_client().get('/')
    assert response.status_code == 200
    assert response.json['message'] == 'Homework 11 CI/CD'

def test_health():
    assert app.test_client().get('/health').json == {'status': 'ok'}
