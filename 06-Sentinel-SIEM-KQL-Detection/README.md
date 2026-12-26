# Project 6: Enterprise Cloud SIEM & KQL Identity Threat Detection

## 1. Business Problem
Without centralized log ingestion and automated correlation rules, credential-stuffing and brute-force attacks against cloud identities go unnoticed until an account is compromised.

**Objective:** Deploy a **Microsoft Sentinel** SIEM workspace in **South Africa North**, ingest **Microsoft Entra ID Sign-in and Audit telemetry**, engineer a custom **KQL scheduled detection rule** mapped to **MITRE ATT&CK (`T1110 - Brute Force`)**, simulate an authentication attack, and execute end-to-end SOC alert triage.

---

## 2. SOC Architecture & Detection Engineering
* **SIEM Infrastructure (`LAW-MatlalaSTEM-SOC-SIEM`):** Deployed a Log Analytics workspace in `South Africa North` and onboarded **Microsoft Sentinel** with the **Microsoft Entra ID** data connector (`SigninLogs` & `AuditLogs`).
* **Proactive Threat Hunting (`Advanced Hunting / KQL`):** Queried `SigninLogs` to isolate bursts of failed authentication attempts (`ResultType == "50126"`) by user, application, and location.
* **Scheduled Analytics Rule ([EntraID-BruteForce-Detection.kql](./rules/EntraID-BruteForce-Detection.kql)):** Configured **`SOC-RULE-01`** (`Severity: High`, `MITRE ATT&CK: T1110`) to trigger whenever `>= 5` failed sign-in events occur within a 15-minute window, mapping `Account` and `IP` entities.
* **SOC Triage & Remediation:** Verified the triggered `High` severity alert, confirmed Conditional Access MFA (`CA02`) blocked unauthorized entry, and documented closure as `Benign Positive - Expected Simulation`.

---

## 3. Implementation & Validation Screenshots

### Step 1: Microsoft Sentinel SIEM Workspace (`South Africa North`)
![Sentinel SIEM Workspace](./screenshots/06-p6-01-sentinel-siem-workspace.png)

### Step 2: Microsoft Entra ID Data Connector (`SignInLogs` & `AuditLogs`)
![Entra Data Connector](./screenshots/06-p6-02-entra-data-connector-connected.png)

### Step 3: Proactive KQL Threat Hunting (`8 Failed Attempts — Error 50126`)
![KQL Threat Hunting](./screenshots/06-p6-03-kql-threat-hunting-query.png)

### Step 4: Scheduled KQL Analytics Rule (`SOC-RULE-01` — MITRE `T1110`)
![KQL Analytics Rule](./screenshots/06-p6-04-kql-analytics-rule-created.png)

### Step 5: Triggered High-Severity Alert in SOC Queue
![Triggered Alert](./screenshots/06-p6-05-sentinel-alert-triggered.png)

### Step 6: Alert Query Evidence & Entity Mapping
![Alert Query Results](./screenshots/06-p6-06-alert-entities-investigation.png.png)

### Step 7: SOC Analyst Triage, Classification & Resolution
![Alert Resolved Triage](./screenshots/06-p6-07-soc-alert-resolved-triage.png)

