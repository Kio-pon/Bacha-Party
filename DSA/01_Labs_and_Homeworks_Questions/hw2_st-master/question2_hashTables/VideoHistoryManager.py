from VideoHistoryHashTable import *
import csv

def process_record(r):
    return r["Video_ID"], {
        "Video_URL": r["Video_URL"],
        "Views": r["Views"], 
        "Likes": r["Likes"], 
        "Dislikes": r["Dislikes"]
    }

def create_VideoHistory(VideoRecords):
    s = 7
    t = create_hashtable(s)
    for r in VideoRecords:
        k, d = process_record(r)
        t, s = put(t, k, d, s)
    return t

def parse_operation(l):
    p = l.split(';')
    o = p[0].split()
    return o[0], o[1], p[1:] if len(p) > 1 else []

def handle_watch(h, v, p, c, n, z):
    r, _ = get(h, v, z, c, n)
    if r:
        Update(h, v, "Views", z, c, n)
    else:
        h, _ = put(h, v, {"Video_URL": p[0], "Views": int(p[1]) + 1, "Likes": int(p[2]), "Dislikes": int(p[3])}, z)
    return h

def perform_Operations(H, operationFile):
    c = {}
    n = 1
    z = len(H)
    
    with open(operationFile, 'r') as f:
        for l in (x.strip() for x in f if x.strip()):
            a, v, p = parse_operation(l)
            
            if a == "Watch":
                H = handle_watch(H, v, p, c, n, z)
            elif a in ("Like", "Dislike"):
                Update(H, v, a + "s", z, c, n)
            elif a == "Delete":
                H, _ = delete(H, v, z, c, n)
            n += 1
    return c, H

def load_data(f):
    d = []
    with open(f, newline='') as x:
        r = csv.DictReader(x, delimiter=';')
        for i in r:
            d.append({
                "Video_ID": i["Video_ID"],
                "Video_URL": i["Video_URL"],
                "Views": int(i["Views"]),
                "Likes": int(i["Likes"]),
                "Dislikes": int(i["Dislikes"])
            })
    return d    

def main(filename):
    return load_data(filename)

if __name__ == "__main__":
    v = main("watchedVideos.csv")
    h = create_VideoHistory(v)
    c, f = perform_Operations(h, "Operations1.csv")
    
    print("Collision Path:", c)
    print("Final Hash Table:", f)
