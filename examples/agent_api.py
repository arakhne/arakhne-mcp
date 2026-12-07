"""Find a design and price it through the arakhne agent API, with Python's standard library only.

    python3 examples/agent_api.py "a sleepy moon"

Nothing is ordered: placing an order (POST /orders) needs the buyer's own yes, a shipping address
and an Indian mobile number, and anything paid online is paid by the buyer on arakhne.in.
"""
import json
import sys
import urllib.parse
import urllib.request

API = "https://api.arakhne.in/agent/v1"


def get(path):
    with urllib.request.urlopen(API + path, timeout=30) as r:
        return json.load(r)


def post(path, body):
    req = urllib.request.Request(API + path, data=json.dumps(body).encode(), method="POST",
                                 headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)


def main():
    words = " ".join(sys.argv[1:]) or "moon"
    found = get("/designs?" + urllib.parse.urlencode({"q": words, "limit": 5}))
    # Only designs marked "match" fit the words; the rest are close in look. With no match, say so
    # before offering anything similar, or make a custom design (POST /custom-designs).
    designs = [d for d in found.get("designs", []) if d.get("match") == "match"]
    if not designs:
        print(f"No design matches {words!r}. Similar ones:")
        for d in found.get("designs", []):
            print(f"{d['id']:>6}  {d['title']}  {d['url']}")
        return
    for d in designs:
        print(f"{d['id']:>6}  {d['title']}  ({d['product_name']}, from Rs {d['price_inr']})  {d['url']}")

    d = get(f"/designs/{designs[0]['id']}")
    color = d["default_color"]
    size = (d.get("sizes_by_color") or {}).get(color, d["sizes"])[0]
    quote = post("/quote", {"items": [{"design_id": d["id"], "product": d["product"], "color": color,
                                       "size": size, "qty": 1}], "payment": "prepaid"})
    print(f"\n{d['title']} on {d['product_name']}, {color}, {size}: Rs {quote['total_inr']} delivered, "
          f"tax included (orderable: {quote['orderable']})")


if __name__ == "__main__":
    main()
