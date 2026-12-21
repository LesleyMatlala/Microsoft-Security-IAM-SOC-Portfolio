# Project 5: Microsoft Graph PowerShell IAM & SharePoint Governance Automation

## 1. Business Problem
Granular Microsoft Graph permissions (`Sites.Selected`) cannot be scoped to individual SharePoint sites via the Entra ID portal GUI alone, and manual user access audits do not scale across growing enterprise tenants.

**Objective:** Automate least-privilege SharePoint site permission scoping (`Sites.Selected`) and user sign-in compliance reporting using the **Microsoft Graph PowerShell SDK**.

---

## 2. Scripts & Automation Controls Implemented
* **[Grant-SharePointSiteSelected.ps1](./scripts/Grant-SharePointSiteSelected.ps1):** Connects to Microsoft Graph (`Sites.FullControl.All`), binds `read` access for `AI-SharePoint-Connector-Claude` exclusively to `Company-Policies`, and verifies zero permissions exist on `HR-Payroll-Confidential`.
* **[Export-EntraUserAudit.ps1](./scripts/Export-EntraUserAudit.ps1):** Queries Entra ID user accounts and `SignInActivity` timestamps (`User.Read.All`, `AuditLog.Read.All`) to flag inactive accounts and export an audit-ready CSV compliance report.

---

## 3. Execution & Validation Screenshots

### Step 1: Microsoft Graph PowerShell Authentication (`Connect-MgGraph`)
![MgGraph Connected](./screenshots/05-p5-01-mggraph-connected.png)

### Step 2: Binding `Sites.Selected` Read Permission to `Company-Policies`
![Sites Selected Grant](./screenshots/05-p5-02-sites-selected-grant.png)

### Step 3: Least-Privilege Verification (`Company-Policies` vs. `HR-Payroll-Confidential`)
![Least Privilege Verification](./screenshots/05-p5-03-least-privilege-verification.png)

### Step 4: Automated Entra ID User Sign-In Audit (`Get-MgUser`)
![PowerShell User Audit](./screenshots/05-p5-04-powershell-user-audit.png)

### Step 5: Exported Compliance CSV Report (`EntraID-User-Audit.csv`)
![Exported CSV Report](./screenshots/05-p5-05-exported-csv-report.png)

