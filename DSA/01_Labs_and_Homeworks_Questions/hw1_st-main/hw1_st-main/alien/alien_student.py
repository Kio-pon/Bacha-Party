from typing import Any
import list_adt_student as listadt

def create_alien() -> dict[str, Any]:
    return {
        'messages': listadt.create_list(100)
    }

def add(seq: int, msg: str, length: int, alienList: dict):
    if len(msg) != length:
        return
        
    if seq == 0:
        delete(seq, msg, length, alienList)
        return
        
    messages = alienList['messages']
    
    if listadt.is_empty(messages):
        R = min_seq = max_seq = seq
        listadt.insert_last((R, msg, min_seq, max_seq), messages)
        return
    
    last_idx = listadt.length(messages) - 1
    last_R, last_msg, last_min, last_max = listadt.get(last_idx, messages)
    
    if seq < last_min:
        new_R = last_R + 1
        new_min = seq
        new_max = last_max
    elif seq > last_max:
        new_R = last_R - 1
        new_min = last_min
        new_max = seq
    else:
        return
    
    listadt.insert_last((new_R, msg, new_min, new_max), messages)

def delete(seq: int, msg: str, length: int, alienList: dict):
    if not listadt.is_empty(alienList['messages']):
        listadt.remove_last(alienList['messages'])

def get_messages(alienList: dict) -> list[str]:
    messages = alienList['messages']
    n = listadt.length(messages)
    # Extract messages without modifying the deque
    msg_list = [listadt.get(i, messages) for i in range(n)]
    # Sort messages by assigned R (first element) in descending order
    msg_list.sort(key=lambda x: x[0], reverse=True)
    return [m[1] for m in msg_list]

def main(filename) -> list[str]:
    alien = create_alien()
    with open(filename, 'r') as file:
        for line in file:
            parts = line.strip().split(" ")
            seq = int(parts[0])
            if seq < 0:
                break
            if len(parts) == 1:
                msg = ""
                length = 0
            else:
                msg = " ".join(parts[1:-1])
                length = int(parts[-1]) if len(parts) > 2 else len(msg)
            add(seq, msg, length, alien)
    result = get_messages(alien)
    return " ".join(result)

