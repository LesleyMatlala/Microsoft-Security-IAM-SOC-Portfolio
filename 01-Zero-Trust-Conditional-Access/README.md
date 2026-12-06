# Project 1: Zero-Trust Conditional Access & Legacy Authentication Hardening

## 1. Business Problem
Default tenant configurations and legacy authentication protocols (POP3, IMAP, SMTP, Exchange ActiveSync) bypass Multi-Factor Authentication (MFA) and expose Microsoft 365 environments to credential-stuffing and password-spray attacks.

**Objective:** Build an isolated Microsoft 365 E5 lab tenant, replace baseline Security Defaults with granular Zero-Trust Conditional Access policies that enforce MFA across all users, block legacy authentication protocols, and protect administrative access against accidental lockout.

---

## 2. Environment Setup & Controls Implemented
* **Lab Environment & Test Identities:** Provisioned Microsoft 365 E5 trial licenses across administrative and standard test accounts (`Fortunate Ledwaba`, `Karabo Teffo`, `Lesley Matlala`).
* **Break-Glass Exclusion Group (`SG-CA-BreakGlass-Exclude`):** Created a dedicated security group excluded from Conditional Access evaluation to maintain emergency administrative access.
* **Policy 1 (`CA01 - Block Legacy Authentication`):**
  * **Users:** All users (excluding `SG-CA-BreakGlass-Exclude`)
  * **Target Resources:** All cloud apps
  * **Conditions:** Client apps = `Exchange ActiveSync clients` and `Other clients`
  * **Grant Control:** Block access
* **Policy 2 (`CA02 - Require MFA for All Users`):**
  * **Users:** All users (excluding `SG-CA-BreakGlass-Exclude`)
  * **Target Resources:** All cloud apps
  * **Grant Control:** Require multifactor authentication

---

## 3. Implementation & Validation Screenshots

### Step 1: Licensed Lab Users (`Microsoft 365 E5`)
![Active Users and Licenses](../screenshots/01-active-users-licenses.png)

### Step 2: Active Conditional Access Policies Overview
![Conditional Access Policies Overview](../screenshots/02-ca-policies-overview.png)

### Steps 3–4: Policy Configurations (`CA01` & `CA02`)
![CA01 Policy Details](../screenshots/03-ca01-block-legacy-auth.png)
![CA02 Policy Configuration](../screenshots/04-ca02-require-mfa.png)

### Steps 5–7: Audit & Sign-In Logs (`MFA Registration` & `CA02 Success`)
![Audit Logs MFA Registration](../screenshots/05-audit-log-mfa-registration.png)
![Sign-In Authentication Details](../screenshots/06-signin-log-auth-details.png)
![Sign-In Conditional Access Result](../screenshots/07-signin-log-ca-success.png)

