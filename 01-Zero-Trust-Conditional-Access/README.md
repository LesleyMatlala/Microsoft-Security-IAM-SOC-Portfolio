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
![Active Users and Licenses]

### Step 2: Active Conditional Access Policies Overview
![Conditional Access Policies Overview]

### Step 3: Legacy Authentication Block Configuration (`CA01`)
![CA01 Policy Details]

### Step 4: Tenant-Wide MFA Policy Configuration (`CA02`)
![CA02 Policy Configuration]

### Step 5: End-User MFA Registration (Entra ID Audit Logs)
![Audit Logs MFA Registration]

### Step 6: Authentication Details Verification (`MFA Satisfied`)
![Sign-In Authentication Details]

### Step 7: Conditional Access Evaluation Proof (`CA02: Success`)
![Sign-In Conditional Access Result]
