from flask import Flask, jsonify, request
import json
import os
from pathlib import Path

app = Flask(__name__)

# Load all country data
DATA_DIR = Path(__file__).parent.parent / "data" / "countries"

def load_country_data():
    countries = {}
    if DATA_DIR.exists():
        for file in DATA_DIR.glob("*.json"):
            with open(file, 'r', encoding='utf-8') as f:
                data = json.load(f)
                countries[file.stem] = data
    return countries

@app.route('/api/countries', methods=['GET'])
def get_countries():
    countries = load_country_data()
    # Return summary only
    summary = []
    for key, data in countries.items():
        summary.append({
            "code": data.get("code", key.upper()),
            "name": data.get("country", key),
            "flag": data.get("flag", "🌍"),
            "continent": data.get("continent", ""),
            "artists": data.get("categories", {}).get("secular", {}).get("count", 0) + 
                      data.get("categories", {}).get("gospel", {}).get("count", 0),
        })
    return jsonify(summary)

@app.route('/api/country/<code>', methods=['GET'])
def get_country(code):
    countries = load_country_data()
    for key, data in countries.items():
        if data.get("code", "").upper() == code.upper():
            return jsonify(data)
    return jsonify({"error": "Not found"}), 404

@app.route('/api/artists', methods=['GET'])
def get_artists():
    countries = load_country_data()
    all_artists = []
    for key, data in countries.items():
        for cat in ["secular", "gospel"]:
            for artist in data.get("categories", {}).get(cat, {}).get("artists", []):
                artist["country"] = data.get("country", key)
                artist["countryCode"] = data.get("code", key)
                artist["flag"] = data.get("flag", "")
                artist["category"] = cat
                all_artists.append(artist)
    return jsonify(all_artists)

@app.route('/api/search', methods=['GET'])
def search():
    query = request.args.get('q', '').lower()
    if not query:
        return jsonify([])
    
    countries = load_country_data()
    results = []
    for key, data in countries.items():
        for cat in ["secular", "gospel"]:
            for artist in data.get("categories", {}).get(cat, {}).get("artists", []):
                if query in artist.get("name", "").lower():
                    artist["country"] = data.get("country", key)
                    artist["flag"] = data.get("flag", "")
                    results.append(artist)
    return jsonify(results[:20])

# Vercel requires this
def handler(request):
    return app(request)
