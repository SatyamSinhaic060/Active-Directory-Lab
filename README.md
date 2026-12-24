# Active Directory Purple-Team & Detection Engineering Lab

An isolated Active Directory lab simulating multi-stage attacks with Atomic Red Team (via LimaCharlie), detecting and correlating activity in Splunk, and analyzing identity/privilege relationships in BloodHound Community Edition.

> **Sanitization & Scope Note:** All captures come from an isolated VirtualBox `Hacking_Lab` environment. Only **WindowsADDC** (`MYDFIR.LOCAL`) and **WindowsTarget!** are domain-joined. Separate ADCS/pathfinding captures referencing `PHANTOM.CORP` are included strictly as reference examples and are not part of the `MYDFIR.LOCAL` incident timeline. Crop or blur any personal browser tabs, emails, or credentials before publishing.

---

## Architecture & Scope

| Component | Role / Notes | Domain Membership | Evidence |
| :--- | :--- | :--- | :--- |
| **WindowsADDC** | Active Directory Domain Controller (`MYDFIR.LOCAL`) | Joined | `architecture/screenshots/vm.png`, `detections/screenshots/D&R1 rule.jpg`[cite: 6, 10] |
| **WindowsTarget!** | Windows target workstation for attack execution/telemetry | Joined | `architecture/screenshots/vm.png` |
| **LimaCharlie (`EDR Cyberpunk`)** | Cloud sensor & `ext-atomic-red-team` orchestration | External telemetry | `attacks/screenshots/limacharli_extension.png`, `attacks/screenshots/attack_id.png`[cite: 7, 8] |
| **Splunk Enterprise (10.2.0)** | Log aggregation, scheduled alerts, and correlation searches | Non-AD | `detections/screenshots/alerts.jpg`, `detections/screenshots/D&R1 rule.jpg` |
| **BloodHound CE (`v9.7.0-rc4`)** | Identity, group, ACL, and pathfinding analysis | Graph export | `bloodhound/screenshots/bloodhound2.png`–`bloodhound5.jpg`[cite: 1, 2, 3, 4] |

---

## Attack-to-Detection & Graph Matrix

| Stage / Focus | Tooling / Artifacts | Key Indicators / Relationships | Repository Evidence |
| :--- | :--- | :--- | :--- |
| **Execution** | LimaCharlie `ext-atomic-red-team` | MITRE execution tests (e.g., `T1197`, `T1047`, `T1053.003`, `T1059.*`) | `attacks/screenshots/limacharli_extension.png`, `attacks/screenshots/attack_id.png`[cite: 7, 8] |
| **Credential Access** | Splunk scheduled alerts | LSASS memory dump & Kerberoasting request alerts (`EventCode=4769`) | `detections/screenshots/alerts.jpg`, `detections/screenshots/D&R1 rule.jpg`[cite: 9, 10] |
| **Persistence** | Splunk alerts + correlation | Account creation/persistence (`EventCode=4720`), `T1136.001_ADMIN` | `detections/screenshots/alerts.jpg`, `detections/screenshots/D&R1 rule.jpg`, `bloodhound/screenshots/bloodhound5.jpg`[cite: 1, 9, 10] |
| **Correlation** | Splunk `stats` SPL search | Multi-stage `AttackStage` aggregation with `attack_start`/`attack_end` | `detections/screenshots/D&R1 rule.jpg`[cite: 10] |
| **Privilege & Graph Analysis** | BloodHound CE | `MemberOf`, `WriteOwner`, outbound object control (`264` targets) | `bloodhound/screenshots/bloodhound2.png`–`bloodhound4.png`[cite: 2, 3, 4] |
| **Reference Pathfinding** | BloodHound CE (`PHANTOM.CORP`) | `BOB@PHANTOM.CORP` → `ADMINSERVER01` → abusable cert template | `bloodhound/screenshots/bloodhound1.png`[cite: 5] |

---

## Repository Layout

```text
├── README.md
├── architecture/
│   └── screenshots/
│       └── vm.png
├── attacks/
│   ├── execution-log.md
│   └── screenshots/
│       ├── limacharli_extension.png
│       └── attack_id.png
├── bloodhound/
│   ├── attack-paths.md
│   ├── queries.cypher
│   └── screenshots/
│       ├── bloodhound1.png
│       ├── bloodhound2.png
│       ├── bloodhound3.jpg
│       ├── bloodhound4.png
│       └── bloodhound5.jpg
├── detections/
│   ├── splunk/
│   │   └── multistage_ad_attack.spl
│   └── screenshots/
│       ├── alerts.jpg
│       ├── D&R1 rule.jpg
|       └── D&R rule.jpg  
└── remediation/
    └── Actions
