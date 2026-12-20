def has_cycle(prereqs):
    visited = set()
    in_stack = set()

    def dfs(u):
        visited.add(u)
        in_stack.add(u)
        for p in prereqs.get(u, []):
            if p not in visited:
                if dfs(p):
                    return True
            elif p in in_stack:
                return True
        in_stack.remove(u)
        return False

    for node in prereqs.keys():
        if node not in visited:
            if dfs(node):
                return True
    return False
