"""Airlock demo service: a tiny Flask app that runs the same on a laptop and on AWS Lambda."""

import logging
import os

from flask import Flask, jsonify

logging.basicConfig(level=logging.INFO)
log = logging.getLogger("airlock")

app = Flask(__name__)

# Baked into the image at build time, so /version proves which commit is live.
VERSION = os.environ.get("GIT_SHA", "dev")


@app.get("/")
def index():
    return jsonify(service="airlock", message="Shipped through the airlock.")


@app.get("/health")
def health():
    return jsonify(status="ok")


@app.get("/version")
def version():
    return jsonify(version=VERSION)