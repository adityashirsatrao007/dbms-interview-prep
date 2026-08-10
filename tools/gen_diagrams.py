#!/usr/bin/env python3
"""Generate .excalidraw diagram files for the DBMS interview prep repo.

Produces valid Excalidraw v2 JSON files (open in excalidraw.com).
Also emits companion .mmd (mermaid) files for GitHub-native rendering.
"""
import json, os, random

OUT = os.path.join(os.path.dirname(__file__), "..", "diagrams")
os.makedirs(OUT, exist_ok=True)

random.seed(42)
_seq = [0]
def nid():
    _seq[0] += 1
    return f"e{_seq[0]:04d}"

COMMON = dict(
    angle=0,
    fillStyle="solid", strokeWidth=2, strokeStyle="solid", roughness=1,
    opacity=100, groupIds=[], frameId=None, isDeleted=False,
    boundElements=[], link=None, locked=False, version=1, versionNonce=1,
    updated=1720000000000, seed=12345)

def rect(x, y, w, h, label=None, fill="#e3f2fd", stroke="#1e1e1e", rx=None):
    el = dict(type="rectangle", x=x, y=y, width=w, height=h, id=nid(),
              strokeColor=stroke, backgroundColor=fill,
              roundness={"type": 3} if rx is None else {"type": 3},
              **COMMON)
    els.append(el)
    if label:
        els.append(text(x + w/2, y + h/2, label, center=True, w=w, h=h))
    return el

def text(x, y, label, center=False, w=None, h=None, color="#1e1e1e", size=20, bold=False):
    el = dict(id=nid(), type="text", x=x, y=y, width=w or 60, height=h or 25,
              text=label, originalText=label, fontSize=size, fontFamily=1,
              textAlign="center" if center else "left", verticalAlign="middle" if center else "top",
              baseline=round((h or 25)/2), containerId=None, lineHeight=1.25,
              strokeColor=color, backgroundColor="transparent", fillStyle="solid",
              strokeWidth=2, strokeStyle="solid", roughness=1, opacity=100,
              groupIds=[], frameId=None, roundness=None, seed=random.randint(0,1000000),
              version=1, versionNonce=1, isDeleted=False, boundElements=None,
              updated=1720000000000, link=None, locked=False, textWrap=True, angle=0)
    els.append(el)
    return el

def arrow(x1, y1, x2, y2, label=None, color="#1e1e1e", end="arrow"):
    el = dict(id=nid(), type="arrow", x=x1, y=y1,
              width=abs(x2-x1), height=abs(y2-y1),
              points=[[0, 0], [x2-x1, y2-y1]],
              startBinding=None, endBinding=None,
              startArrowhead=None, endArrowhead=end,
              strokeColor=color, backgroundColor="transparent", fillStyle="solid",
              strokeWidth=2, strokeStyle="solid", roughness=1, opacity=100,
              groupIds=[], frameId=None, roundness={"type": 2},
              seed=random.randint(0,1000000), version=1, versionNonce=1,
              isDeleted=False, boundElements=None, updated=1720000000000,
              link=None, locked=False, lastCommittedPoint=None, angle=0)
    els.append(el)
    if label:
        text((x1+x2)/2, (y1+y2)/2, label, center=True)
    return el

def save(name, title="", subtitle=None):
    doc = {
        "type": "excalidraw",
        "version": 2,
        "source": "https://excalidraw.com",
        "elements": els,
        "appState": {
            "gridSize": None, "viewBackgroundColor": "#ffffff",
        },
        "files": {},
    }
    # reset element list for next diagram
    path = os.path.join(OUT, name + ".excalidraw")
    with open(path, "w") as f:
        json.dump(doc, f, indent=2)
    print("wrote", path)

els = []

# ---- 1. SQL execution order -----
def sql_exec_order():
    global els
    els = []
    text(40, 20, "SQL LOGICAL EXECUTION ORDER", size=24)
    steps = ["1. FROM / JOIN", "2. WHERE", "3. GROUP BY",
             "4. HAVING", "5. SELECT", "6. DISTINCT",
             "7. ORDER BY", "8. LIMIT / OFFSET"]
    y = 70
    prev = None
    for s in steps:
        r = rect(80, y, 240, 44, s, fill="#fff8e1")
        if prev:
            arrow(prev, y-8, prev, y+2)
        prev = r["x"]
        y += 70
    text(340, 90, "rows get filtered\nbefore grouping;\naggregates only\nvalid in HAVING",
         size=14)
    save("sql-execution-order")

def bplus_tree():
    global els
    els = []
    text(40, 20, "B+ TREE — internal nodes (keys) + leaf linked list", size=20)
    # internal node
    rect(180, 90, 260, 50, None, fill="#e1f5fe")
    text(200, 105, "| 10 | 20 |", size=18)
    # leaves
    for i, (a, b) in enumerate([("1-9", "ptr"), ("11-19", "ptr"), ("21-29", "ptr")]):
        rect(100 + i*220, 220, 170, 46, None, fill="#c8e6c9")
        text(120 + i*220, 236, f"leaf {a}", size=15)
    for i, xs in enumerate([(310, 90), (90, 220), (310, 220), (530, 220)]):
        pass
    arrow(310, 140, 185, 220, label=None)
    arrow(330, 140, 350, 220)
    arrow(360, 140, 530, 220)
    # leaf -> leaf pointers (sibling chain)
    arrow(270, 266, 330, 266, label="next")
    arrow(490, 266, 550, 266, label="next")
    text(60, 320, "All leaves on one level, sorted, linked -> range scans are O(log n + k).", size=14)
    save("bplus-tree")

def transaction_states():
    global els
    els = []
    text(40, 20, "TRANSACTION STATE MACHINE", size=22)
    states = {"Active": (80, 120), "Partially Committed": (380, 120),
              "Committed": (680, 120), "Failed": (380, 320), "Aborted": (680, 320)}
    ids = {}
    for name, (x, y) in states.items():
        ids[name] = rect(x, y, 200, 60, name, fill="#e3f2fd")
    arrow(200, 150, 380, 150)
    arrow(470, 120+25, 540+40, 120+25)  # PC -> Committed
    arrow(560, 180, 560, 320)           # PC -> Failed
    arrow(280, 180, 380, 320)           # Active -> Failed
    arrow(480, 350, 680, 350)           # Failed -> Aborted
    arrow(780, 350, 270, 150) if False else arrow(780, 350, 780, 90)
    save("transaction-states")

def two_phase_lock():
    global els
    els = []
    text(40, 20, "TWO-PHASE LOCKING (2PL)", size=22)
    # growing
    rect(90, 120, 320, 60, None, fill="#c8e6c9")
    text(110, 140, "GROWING PHASE", size=18)
    text(110, 165, "locks acquired, none released", size=14)
    rect(470, 120, 320, 60, None, fill="#ffcdd2")
    text(490, 140, "SHRINKING PHASE", size=18)
    text(490, 165, "locks released, none acquired", size=14)
    arrow(410, 150, 470, 150)
    text(440, 130, "lock point", size=13)
    text(60, 230, "Strict 2PL: keep EXCLUSIVE locks until commit/abort (no cascading aborts).", size=14)
    save("2pl-phases")

def deadlock():
    global els
    els = []
    text(40, 20, "DEADLOCK — circular wait", size=22)
    t1 = rect(120, 120, 180, 60, "T1", fill="#fff8e1"); 
    t2 = rect(420, 120, 180, 60, "T2", fill="#fff8e1")
    resA = rect(120, 320, 180, 60, "holds A\nwants B", fill="#ffe0ec")
    resB = rect(420, 320, 180, 60, "holds B\nwants A", fill="#ffe0ec")
    arrow(210, 180, 210, 320, "holds", color="#d32f2f")
    arrow(420+180-60, 320, 510, 180, "holds", color="#d32f2f")
    arrow(300, 150, 420, 150, "wants", color="#1976d2")
    arrow(210, 350, 420, 350, "wants", color="#1976d2")
    text(60, 420, "Cycle in the waits-for graph -> pick a victim and roll back.", size=14)
    save("deadlock-cycle")

def precedence_graph():
    global els
    els = []
    text(40, 20, "PRECEDENCE (SERIALIZATION) GRAPH", size=22)
    t1 = rect(140, 120, 120, 60, "T1", fill="#e3f2fd")
    t2 = rect(360, 120, 120, 60, "T2", fill="#e3f2fd")
    t3 = rect(250, 300, 120, 60, "T3", fill="#c8e6c9")
    arrow(260, 150, 360, 150, "T1->T2", color="#1976d2")
    arrow(310, 180, 310, 300, "T1->T3", color="#1976d2")
    arrow(360, 180, 360, 300, "T2->T3", color="#1976d2")
    text(550, 140, "acyclic  =>  conflict-serializable", size=15)
    text(550, 300, "cycle    =>  NOT serializable", size=15, color="#d32f2f")
    save("precedence-graph")

def joins():
    global els
    els = []
    text(40, 20, "JOIN SET SEMANTICS", size=22)
    labels = ["INNER", "LEFT", "RIGHT", "FULL", "CROSS", "ANTI"]
    colors = ["#bbdefb", "#c8e6c9", "#fff9c4", "#ffe0b2", "#e1bee7", "#ffcdd2"]
    for i, (lab, col) in enumerate(zip(labels, colors)):
        x = 80 + (i % 3) * 280
        y = 90 + (i // 3) * 190
        rect(x, y, 220, 60, lab, fill=col)
        # two overlapping circles via ellipses
        # draw as simple: two ellipses
        e1 = dict(type="ellipse", x=x+30, y=y+80, width=80, height=60, id=nid(),
                  strokeColor="#1e1e1e", backgroundColor="#bbdefb", **COMMON)
        e2 = dict(type="ellipse", x=x+70, y=y+80, width=80, height=60, id=nid(),
                  strokeColor="#1e1e1e", backgroundColor="#ffccbc", **COMMON)
        els.append(e1); els.append(e2)
    save("joins-venn")

def cap():
    global els
    els = []
    text(40, 20, "CAP THEOREM", size=24)
    # triangle approximation with labels
    rect(120, 150, 60, 40, "C", fill="#bbdefb")
    rect(360, 150, 60, 40, "A", fill="#c8e6c9")
    rect(230, 330, 80, 40, "P", fill="#ffe0b2")
    # edges
    arrow(180, 170, 360, 170, "CP")  
    arrow(280, 190, 270, 330, "AP")
    arrow(190, 190, 230+60, 330)
    text(60, 400, "Network partition: pick C (consistency) or A (availability).", size=14)
    save("cap-theorem")

def replication():
    global els
    els = []
    text(40, 20, "REPLICATION — primary + synchronous replicas", size=22)
    prim = rect(220, 100, 160, 60, "PRIMARY", fill="#c8e6c9")
    for i in range(3):
        rect(60 + i*220, 280, 150, 60, f"REPLICA {i+1}", fill="#e3f2fd")
    arrow(300, 160, 140, 280, "sync ack", color="#1976d2")
    arrow(300, 160, 360, 280, "sync ack", color="#1976d2")
    arrow(300, 160, 580, 280, "async fallback", color="#1976d2")
    text(60, 380, "Quorum read/write (e.g. w=1, r=N) vs. strongest (w=r=N) tune consistency/latency.", size=14)
    save("replication-sharding")

sql_exec_order()
bplus_tree()
transaction_states()
two_phase_lock()
deadlock()
precedence_graph()
joins()
cap()
replication()

print("All excalidraw diagrams generated in", OUT)