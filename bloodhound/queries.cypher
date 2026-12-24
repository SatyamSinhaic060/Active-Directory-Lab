Show all computers/VMs in MYDFIR.LOCAL only:
MATCH (c:Computer)
WHERE c.domain = "MYDFIR.LOCAL"
RETURN c

Show the full domain graph (all connected VMs, users, and groups) for MYDFIR.LOCAL:
MATCH p=(c:Computer)-[r]-(n)
WHERE c.domain = "MYDFIR.LOCAL" AND n.domain = "MYDFIR.LOCAL"
RETURN p

Table view of all MYDFIR.LOCAL hosts:
MATCH (c:Computer)
WHERE c.domain = "MYDFIR.LOCAL"
RETURN c.name AS Hostname, c.operatingsystem AS OS, c.enabled AS Enabled
