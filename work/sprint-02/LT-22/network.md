# S2-03 · Вариант 2.2 · LT-22

## Топология
- R1: Gi0/0.30 = 10.22.30.1, Gi0/0.40 = 10.22.40.1
- SW1: VLAN 30 Fa0/2, trunk Gi0/1 — 30,40
- SW2: VLAN 30 Fa0/4, VLAN 40 Fa0/6, trunk Gi0/1, Gi0/2 — 30,40
- PC-WH 10.22.30.10 (VLAN 30), PC-DISP 10.22.30.11 (VLAN 30), SRV 10.22.40.10 (VLAN 40)

## Проверки до ACL
- ping шлюза, PC↔PC, PC→SRV — OK (4/4).

## ACL на R1
- ACL: LT22-VLAN30-IN (extended), Gi0/0.30 inbound.
- 10 permit tcp 10.22.30.0 0.0.0.255 host 10.22.40.10 eq www
- 20 deny icmp 10.22.30.0 0.0.0.255 host 10.22.40.10
- 30 deny ip 10.22.30.0 0.0.0.255 10.22.40.0 0.0.0.255
- 40 permit ip any any

## Проверки после ACL
- ping PC→SRV — 100% loss, Destination host unreachable (ICMP запрещён).
- HTTP PC→SRV — открывается (разрешён).
- ping PC-WH → PC-DISP — 4/4 OK.
- ping шлюза 10.22.30.1 — 4/4 OK.   