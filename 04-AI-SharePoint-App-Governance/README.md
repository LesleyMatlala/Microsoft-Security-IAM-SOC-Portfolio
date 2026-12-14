# Project 4: Third-Party AI & SharePoint Access Governance

## 1. Business Problem
As organizations connect AI assistants (such as Claude or Microsoft Copilot) to SharePoint, overly broad permissions (`Sites.Read.All`) or unrestricted user app consent can expose sensitive HR, payroll, and executive documents to unauthorized indexing and data leakage.

**Objective:** Implement a Zero-Trust governance framework in Microsoft Entra ID and SharePoint Online by blocking unapproved user consent, scoping AI application permissions with `Sites.Selected`, enforcing pilot user assignment, and protecting the integration with Conditional Access MFA.

---

## 2. Governance & Security Architecture Implemented
* **User Consent Lockdown:** Disabled third-party user consent tenant-wide in Entra ID and enabled the **Admin Consent Workflow** so all third-party AI app requests require security review.
* **Data Segmentation (SharePoint Online):** Segregated non-confidential knowledge (`Company-Policies`) from restricted data (`HR-Payroll-Confidential`) to enforce least-privilege access boundaries.
* **Least-Privilege App Registration (`AI-SharePoint-Connector-Claude`):** Registered a single-tenant Entra ID application using **`Sites.Selected`** Microsoft Graph application permissions rather than tenant-wide `Sites.Read.All`.
* **Pilot Scoping & Conditional Access (`CA03`):** Enforced `Assignment required = Yes` (scoping access strictly to pilot user `Karabo Teffo`) and deployed **`CA03 - Require MFA for AI SharePoint Connector`**.

---

## 3. Implementation & Validation Screenshots

### Step 1: Third-Party User Consent Lockdown & Admin Consent Workflow
![User Consent Lockdown](./screenshots/04-p4-01-user-consent-lockdown.png)

### Step 2: SharePoint Site Segmentation (`Company-Policies` vs. `HR-Payroll-Confidential`)
![SharePoint Sites Created](./screenshots/04-p4-02-sharepoint-sites-created.png)

### Step 3: AI Connector App Registration (`AI-SharePoint-Connector-Claude`)
![AI App Registration](./screenshots/04-p4-03-ai-app-registration.png)

### Step 4: Least-Privilege Microsoft Graph Permission (`Sites.Selected`)
![Graph Sites Selected](./screenshots/04-p4-04-graph-sites-selected.png)

### Step 5: Pilot User Assignment (`Assignment Required: Yes`)
![Pilot User Assigned](./screenshots/04-p4-05-ai-pilot-user-assigned.png)

### Step 6: Conditional Access MFA Enforcement (`CA03`)
![Conditional Access AI App](./screenshots/04-p4-06-ca03-ai-app-mfa.png)

