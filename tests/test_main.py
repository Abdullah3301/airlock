from app.main import app


def test_index_says_hello():
    response = app.test_client().get("/")
    assert response.status_code == 200
    assert response.get_json()["service"] == "airlock"


def test_health_is_ok():
    response = app.test_client().get("/health")
    assert response.status_code == 200
    assert response.get_json() == {"status": "ok"}


def test_version_reports_the_build():
    response = app.test_client().get("/version")
    assert response.status_code == 200
    assert response.get_json()["version"]