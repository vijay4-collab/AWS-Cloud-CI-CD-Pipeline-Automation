from app.app import app

def test_home_endpoint():
    client = app.test_client()
    response = client.get("/")

    assert response.status_code == 200

    data = response.get_json()

    assert data["message"] == "AWS Cloud CI/CD Pipeline Automation"
    assert data["status"] == "Application is running"
    assert data["version"] == "1.0"


def test_health_endpoint():
    client = app.test_client()
    response = client.get("/health")

    assert response.status_code == 200
    assert response.get_json() == {"status": "healthy"}
