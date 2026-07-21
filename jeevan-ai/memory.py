"""Memory system — saves facts, preferences, and conversation history."""
import os, json, datetime, re

DATA_DIR = os.path.join(os.path.dirname(__file__), "data")
os.makedirs(DATA_DIR, exist_ok=True)

FACTS_FILE = os.path.join(DATA_DIR, "facts.json")
PREFERENCES_FILE = os.path.join(DATA_DIR, "preferences.json")
CONVERSATION_FILE = os.path.join(DATA_DIR, "conversations.json")
SUMMARY_FILE = os.path.join(DATA_DIR, "summary.json")

def load_json(path):
    try:
        with open(path) as f: return json.load(f)
    except: return {}

def save_json(path, data):
    with open(path, "w") as f: json.dump(data, f, indent=2)

def save_fact(key, value):
    facts = load_json(FACTS_FILE)
    facts[key] = {"value": value, "timestamp": datetime.datetime.now().isoformat()}
    save_json(FACTS_FILE, facts)

def get_fact(key):
    facts = load_json(FACTS_FILE)
    return facts.get(key, {}).get("value")

def get_all_facts():
    return load_json(FACTS_FILE)

def save_preference(key, value):
    prefs = load_json(PREFERENCES_FILE)
    prefs[key] = {"value": value, "timestamp": datetime.datetime.now().isoformat()}
    save_json(PREFERENCES_FILE, prefs)

def get_preference(key):
    prefs = load_json(PREFERENCES_FILE)
    return prefs.get(key, {}).get("value")

def get_all_preferences():
    return load_json(PREFERENCES_FILE)

def save_conversation(role, content):
    convos = load_json(CONVERSATION_FILE)
    if "messages" not in convos:
        convos["messages"] = []
    convos["messages"].append({
        "role": role, "content": content,
        "timestamp": datetime.datetime.now().isoformat()
    })
    if len(convos["messages"]) > 100:
        convos["messages"] = convos["messages"][-100:]
    save_json(CONVERSATION_FILE, convos)

def get_recent_conversations(n=10):
    convos = load_json(CONVERSATION_FILE)
    return convos.get("messages", [])[-n:]

def save_summary(summary):
    summaries = load_json(SUMMARY_FILE)
    summaries[datetime.date.today().isoformat()] = summary
    save_json(SUMMARY_FILE, summaries)

def get_today_summary():
    summaries = load_json(SUMMARY_FILE)
    return summaries.get(datetime.date.today().isoformat(), "")

def learn_from_conversation(text, response):
    facts = re.findall(r"(?:my name is|i am|i'm|call me)\s+(\w+)", text.lower())
    for name in facts:
        save_fact("user_name", name.title())
    preferences = re.findall(r"(?:i like|i love|i prefer|my favorite)\s+(\w[\w\s]*)", text.lower())
    for pref in preferences:
        save_preference("likes", pref.strip())
