import math

def create_hashtable(size):
    return [{"ID": None, "DATA": None} for _ in range(size)]

def is_prime(n):
    if n < 2: return False
    return all(n % i != 0 for i in range(2, int(math.sqrt(n)) + 1))

def next_prime(n):
    while not is_prime(n): n += 1
    return n

def hash_sum(k):
    return sum(map(ord, k))

def hash_function(k, s):
    return (hash_sum(k) >> 4) % s

def collision_resolver(k, o, s):
    return (o + hash_sum(k) // s) % s

def count_used(h):
    return sum(1 for e in h if e["ID"] and e["ID"] != '#')

def resize_hashtable(h, s, i):
    t = s * 2 if i else max(s // 2, 7)
    n = next_prime(t)
    r = create_hashtable(n)
    
    for e in h:
        if e["ID"] and e["ID"] != '#':
            p = hash_function(e["ID"], n)
            while r[p]["ID"]:
                p = collision_resolver(e["ID"], p, n)
            r[p]["ID"], r[p]["DATA"] = e["ID"], e["DATA"]
    
    return r, n

def loadFactor(h, s):
    return count_used(h) / s

def handle_resize(h, s):
    l = loadFactor(h, s)
    if l > 0.75: return resize_hashtable(h, s, True)
    if l < 0.30: return resize_hashtable(h, s, False)
    return h, s

def put(h, k, d, s):
    p = hash_function(k, s)
    i = p
    
    while True:
        if h[p]["ID"] is None or h[p]["ID"] == k:
            h[p]["ID"], h[p]["DATA"] = k, d
            break
        p = collision_resolver(k, p, s)
        if p == i: break

    return handle_resize(h, s)

def track_path(h, k, s, p, o):
    v = hash_function(k, s)
    t = [v]
    x = v
    
    while h[v]["ID"] != k and h[v]["ID"] is not None:
        v = collision_resolver(k, v, s)
        if v == x: break
        t.append(v)
    
    p[o] = t
    return v, x

def Update(h, k, c, s, p, o):
    v, _ = track_path(h, k, s, p, o)
    
    if h[v]["ID"] == k and c in h[v]["DATA"]:
        h[v]["DATA"][c] += 1

def UpdateAtIndex(h, i, c):
    if c in h[i]["DATA"]:
        h[i]["DATA"][c] += 1

def get(h, k, s, p, o):
    v, x = track_path(h, k, s, p, o)

    if h[v]["ID"] == k: 
        return h[v]["DATA"], v
    
    print("Item not found")
    return None, None

def delete(h, k, s, p, o):
    v, x = track_path(h, k, s, p, o)

    if h[v]["ID"] == k:
        h[v]["ID"] = h[v]["DATA"] = '#'
    else:
        print("Item not found")
    
    return handle_resize(h, s)
