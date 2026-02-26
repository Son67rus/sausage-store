from flask import Flask, jsonify
import os
import requests
import pymongo
from apscheduler.schedulers.background import BackgroundScheduler
from flask import Flask

app = Flask(__name__)

MONGODB_URI = os.environ.get('SPRING_DATA_MONGODB_URI') or "mongodb://localhost:27017/test"
client = pymongo.MongoClient(MONGODB_URI)
parsedUri = pymongo.uri_parser.parse_uri(MONGODB_URI)
db = client[parsedUri['database']]


@app.route('/health')
@app.route('/')
def home():
    return jsonify("I'm alive")


def load_report():
    response = requests.get("https://d5dg7f2abrq3u84p3vpr.apigw.yandexcloud.net/report")
    db.reports.insert_one(response.json())
    print("Inserted a new report to the database: " + response.text)


if __name__ == "__main__":
    sched = BackgroundScheduler(daemon=True)
    sched.add_job(load_report, 'interval', minutes=5)
    sched.start()
    load_report()
    port = int(os.environ.get('PORT', 8080))  # ✅ Default 8080 если PORT не задан
    app.run(host='0.0.0.0', debug=False, port=port, use_reloader=False)
