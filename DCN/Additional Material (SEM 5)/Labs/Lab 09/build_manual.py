"""Fill the Lab 9 handout: screenshots, observations, Table 1. Output: Lab_09_aa10287.docx"""
import copy, os
from docx import Document
from docx.shared import Inches, Pt
from PIL import Image

here = os.path.dirname(os.path.abspath(__file__))
SH = os.path.join(here, "shots")
doc = Document(os.path.join(here, "Lab9_handout.docx"))
P = doc.paragraphs

def txt(p, s):
    for r in p.runs[1:]:
        r._r.getparent().remove(r._r)
    if p.runs:
        p.runs[0].text = s
    else:
        p.add_run(s)

txt(P[0], "Name & ID: Azyan Ahmed (aa10287), Hasan Shahid (ms10290)     Date: 31 Oct 2026")

# ---- Table 1 (device, protocol, IP scheme) ----
t = doc.tables[4]
for c_ in t.rows[0].cells:
    for p_ in c_.paragraphs:
        p_.paragraph_format.keep_with_next = True
rows = {
    "PC0": ("--", "FastEthernet0: 192.168.44.2/24, default gateway 192.168.44.1"),
    "PC1": ("--", "FastEthernet0: 10.10.22.2/24, default gateway 10.10.22.1"),
    "Router0": ("OSPF process 1, router-id 1.1.1.1, area 0",
                "Gi0/0: 192.168.44.1/24\nGi0/1: 192.168.55.1/24"),
    "Router1": ("OSPF process 1, router-id 2.2.2.2, area 0",
                "Gi0/0: 192.168.55.2/24\nGi0/1: 172.16.10.1/24"),
    "Router2": ("OSPF process 1, router-id 3.3.3.3, area 0",
                "Gi0/0: 172.16.10.2/24\nGi0/1: 10.10.22.1/24"),
}
for row in t.rows[1:]:
    name = row.cells[0].text.strip()
    if name in rows:
        for c, v in zip(row.cells[1:], rows[name]):
            c.text = v

TEMPLATE = [p for p in doc.paragraphs if p.text.strip().startswith('Here are the most important features')][0]

def find(prefix):
    for p in doc.paragraphs:
        if p.text.strip().startswith(prefix):
            return p
    raise KeyError(prefix)

class Cursor:
    def __init__(self, anchor):
        self.a = anchor._p
    def _new(self):
        np = copy.deepcopy(TEMPLATE._p)  # plain body paragraph, runs stripped below
        for ch in list(np):
            if ch.tag.endswith("}r") or ch.tag.endswith("}hyperlink"):
                np.remove(ch)
        self.a.addnext(np)
        self.a = np
        from docx.text.paragraph import Paragraph
        return Paragraph(np, TEMPLATE._parent)
    def text(self, s, bold=False, italic=False):
        p = self._new()
        r = p.add_run(s)
        r.bold = bold
        r.italic = italic
        r.font.size = Pt(11)
        return p
    def img(self, name, caption):
        path = os.path.join(SH, name + ".png")
        w = Image.open(path).size[0]
        p = self._new()
        p.add_run().add_picture(path, width=Inches(min(6.2, max(3.2, w / 105))))
        c = self._new()
        r = c.add_run(caption)
        r.italic = True
        r.font.size = Pt(9)

# ================= Task 1 =================
c = Cursor(find("Configure and create the below topology"))
c.img("T1_topology", "Figure 1. Task 1 topology in Packet Tracer with interface names and IPs labelled.")
c.text("Ports follow the handout diagram. PC0 sits on Router0 Gi0/0, Router0 Gi0/1 goes to Router1 Gi0/0, "
       "Router1 Gi0/1 goes to Router2 Gi0/0, and Router2 Gi0/1 feeds PC1. Table 1 holds the addressing.")

c = Cursor(doc.tables[5].cell(0, 0).paragraphs[0])  # response box under the first ping prompt
c.img("T1_ping_before_ospf", "Figure 2. Ping from PC0 to PC1 before OSPF is configured.")
c.text("Observation: all four pings failed (0 received, 100% loss). Three of them came back as \"Destination host "
       "unreachable\" from 192.168.44.1, which is Router0 itself, and one timed out. Router0 only knows its two "
       "connected networks, so it has no route to 10.10.22.0/24 and drops the packet. The ping never gets past the first router.")

c = Cursor(doc.tables[6].cell(0, 0).paragraphs[0])  # response box for the router-id screenshots
c.img("T1_cfg_Router0", "Figure 3. Router0 interface and OSPF configuration (router-id 1.1.1.1).")
c.img("T1_cfg_Router1", "Figure 4. Router1 interface and OSPF configuration (router-id 2.2.2.2).")
c.img("T1_cfg_Router2", "Figure 5. Router2 interface and OSPF configuration (router-id 3.3.3.3).")
c.text("Each router advertises only the two networks it is attached to, using a 0.0.0.255 wildcard mask, all in area 0. "
       "I set the router-id after the network statements, and Packet Tracer said it would only apply after a restart "
       "of the process. The neighbor table still showed IP addresses as neighbor IDs until I ran "
       "clear ip ospf process on each router. After that the IDs showed up as 1.1.1.1, 2.2.2.2 and 3.3.3.3.")

c = Cursor(find("Ping PC0 to PC1 and write down the response"))
c.img("T1_ping_after_ospf", "Figure 6. Ping from PC0 to PC1 after OSPF has converged.")
c.text("Observation: 3 of 4 replies, with TTL=125 and time under 1 ms. The first request timed out because the PCs "
       "and routers had no ARP entries yet, which is normal for the first ping in Packet Tracer. TTL started at 128 "
       "and dropped by 3, so the packet crossed three routers (Router0, Router1, Router2). This is the same ping that "
       "failed completely in Figure 2.")

c = Cursor(find("Run show ip protocol on any one Router and show ip route on"))
c.img("T1_proto_Router0", "Figure 7. show ip protocols on Router0.")
c.text("Discussion (show ip protocols): Router0 runs ospf 1 with Router ID 1.1.1.1 and one normal area. It routes for "
       "192.168.44.0 and 192.168.55.0, both in area 0. The routing information sources list 1.1.1.1, 2.2.2.2 and "
       "3.3.3.3, all with distance 110, so Router0 has heard from every router in the network and not just its neighbour. "
       "Maximum path is 4, which is the default for equal-cost load balancing.")
c.img("T1_route_Router0", "Figure 8. show ip route on Router0.")
c.img("T1_route_Router1", "Figure 9. show ip route on Router1.")
c.img("T1_route_Router2", "Figure 10. show ip route on Router2.")
c.text("Discussion (show ip route): every router has its connected networks (C) and local /32 addresses (L), plus "
       "OSPF routes (O) for the networks it is not attached to, all with [110/x]. Router0 reaches 10.10.22.0/24 "
       "at cost 3 through 192.168.55.2, which is the sum of three Gigabit links at cost 1 each. Router1 sits in the "
       "middle, so it needs only one hop to either end: 192.168.44.0/24 at cost 2 and 10.10.22.0/24 at cost 2. "
       "Router2 mirrors Router0, with 192.168.44.0/24 at cost 3 through 172.16.10.1. No static routes were "
       "entered anywhere, so every O entry came from OSPF.")

c = Cursor([p for p in doc.paragraphs if p.text.strip().startswith("show ip ospf") and "Router 0, 1 and 2" in p.text][0])
c.img("T1_nbr_Router0", "Figure 11. show ip ospf neighbor on Router0.")
c.img("T1_nbr_Router1", "Figure 12. show ip ospf neighbor on Router1.")
c.img("T1_nbr_Router2", "Figure 13. show ip ospf neighbor on Router2.")
c.text("Observation: Router0 and Router2 each have one neighbor and Router1 has two. Every state is FULL. On the "
       "192.168.55.0 segment Router1 (2.2.2.2) is the DR and Router0 is the BDR. On the 172.16.10.0 segment Router2 "
       "(3.3.3.3) is the DR and Router1 is the BDR. All priorities are 1, so the highest router ID won each election.")

iface_anchor = None
for p in doc.paragraphs:
    if p.text.strip().startswith("show ip ospf") and "interface" in p.text:
        iface_anchor = p
        break
c = Cursor(iface_anchor)
c.img("T1_int_Router0", "Figure 14. show ip ospf interface on Router0.")
c.text("Observation: both interfaces are in area 0 under process 1 with Router ID 1.1.1.1. The network type is "
       "BROADCAST, cost is 1 (a Gigabit link), and the timers are Hello 10 and Dead 40. Gi0/0 faces the PC, so no "
       "neighbor ever forms there. Router0 becomes DR on that segment by default, with a neighbor count of 0. "
       "Gi0/1 is the real link: Router0 is the BDR and Router1 (2.2.2.2) is the DR.")

# ================= Task 2 =================
c = Cursor(find("Attach screenshot of all configuration steps"))
c.img("T2_topology", "Figure 15. Task 2 topology. R2 is the ABR between area 0 and area 1.")
c.img("T2_cfg_R1", "Figure 16. R1 configuration (area 0).")
c.img("T2_cfg_R2", "Figure 17. R2 configuration (area 0 and area 1).")
c.img("T2_cfg_R3", "Figure 18. R3 configuration (area 1).")
c.text("R1 advertises both of its networks in area 0 and R3 advertises both of its networks in area 1. R2 is the one "
       "router with a foot in each: 172.16.0.0 0.0.255.255 goes in area 0 and 192.168.0.0 0.0.0.255 goes in area 1. "
       "The 172.16.0.0/16 link needs the wildcard 0.0.255.255, which is different from the /24 links.")

c = Cursor(doc.tables[8].cell(0, 0).paragraphs[0])  # response box under the Task 2 ping prompt
c.img("T2_ping", "Figure 19. Ping from PC-A (10.0.1.2) to PC-B (90.10.0.2).")
c.text("Observation: 3 of 4 replies at TTL=125, again with the first request lost to ARP. The path crosses area 0, "
       "the ABR and area 1, and the PCs have no idea any of it is split into areas.")

c = Cursor(find("Again, run all below commands"))
c.text("Single area versus multi-area: in Task 1 every learned route is a plain O route and each router holds one "
       "copy of the topology. In Task 2 R1 and R3 mark remote-area networks as O IA (inter-area), and R2 keeps a "
       "separate copy of the topology for each of its areas. The end-to-end behavior is the same in both tasks, "
       "but multi-area keeps the topology database of each router limited to its own area.")

c = Cursor([p for p in doc.paragraphs if p.text.strip().startswith("Run show ip protocol on any one Router and discuss")][0])
c.img("T2_proto_R2", "Figure 20. show ip protocols on R2.")
c.text("Discussion: R2 reports Router ID 2.2.2.2 and \"Number of areas in this router is 2\". It lists 172.16.0.0 "
       "0.0.255.255 under area 0 and 192.168.0.0 0.0.0.255 under area 1. This is the difference from Task 1, where "
       "Router0 reported one area. Having more than one area is what makes R2 an ABR. All three router IDs show "
       "up as sources with distance 110.")

c = Cursor([p for p in doc.paragraphs if p.text.strip().startswith("Run show ip route on all routers and discuss")][0])
c.img("T2_route_R1", "Figure 21. show ip route on R1.")
c.img("T2_route_R2", "Figure 22. show ip route on R2.")
c.img("T2_route_R3", "Figure 23. show ip route on R3.")
c.text("Discussion: R1 reaches 192.168.0.0/24 (cost 2) and 90.10.0.0/24 (cost 3) as O IA routes through 172.16.0.2, "
       "because both networks live in area 1. R3 does the reverse and sees 172.16.0.0/16 (cost 2) and 10.0.1.0/24 "
       "(cost 3) as O IA through 192.168.0.1. R2 has no O IA routes at all. Both areas touch it, so it learns "
       "10.0.1.0/24 and 90.10.0.0/24 as ordinary O routes at cost 2. The costs come from Gigabit links at cost 1 each.")

nbr_anchor = [p for p in doc.paragraphs if p.text.strip().startswith("show ip ospf") and "Router 1, 2 and 3" in p.text][0]
c = Cursor(nbr_anchor)
c.img("T2_nbr_R1", "Figure 24. show ip ospf neighbor on R1.")
c.img("T2_nbr_R2", "Figure 25. show ip ospf neighbor on R2.")
c.img("T2_nbr_R3", "Figure 26. show ip ospf neighbor on R3.")
c.text("Observation: R2 has two FULL neighbors, R1 (1.1.1.1) across area 0 and R3 (3.3.3.3) across area 1. R1 and R3 "
       "have one neighbor each and never see each other. On the area 0 link R2 is the DR and R1 is the BDR. On "
       "the area 1 link R3 is the DR (higher router ID) and R2 is the BDR.")

iface2 = [p for p in doc.paragraphs if p.text.strip().startswith("show ip ospf") and "interface" in p.text][-1]
c = Cursor(iface2)
c.img("T2_int_R2", "Figure 27. show ip ospf interface on R2.")
c.text("Observation: this is where the two areas show up on one router. Gi0/0 (172.16.0.2/16) is in Area 0 and "
       "Gi0/1 (192.168.0.1/24) is in Area 1, both under process 1 with Router ID 2.2.2.2. Cost is 1 on each, and "
       "the Hello 10 and Dead 40 timers match the neighbors, which is required for the adjacencies to come up.")

from docx.oxml import OxmlElement
from docx.oxml.ns import qn
for ti, prompt in ((5, "Ping PC0 to PC1 and note the response"), (8, "Ping PCs and attach the response")):
    tr = doc.tables[ti].rows[0]._tr
    trPr = tr.get_or_add_trPr()
    if trPr.find(qn("w:cantSplit")) is None:
        trPr.append(OxmlElement("w:cantSplit"))
    find(prompt).paragraph_format.keep_with_next = True

out = os.path.join(here, "Lab_09_aa10287_ms10290.docx")
doc.save(out)
print("saved", out)
