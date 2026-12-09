# Project 3: Enterprise Application Registration & OIDC Single Sign-On (SSO)

## 1. Business Problem
Decentralized local application logins create password fatigue, weak authentication enforcement, and orphaned accounts when employees change roles or leave the organization.

**Objective:** Centralize authentication in Microsoft Entra ID by registering a custom enterprise web application, configuring OpenID Connect (OIDC) Single Sign-On with custom Role-Based Access Control (RBAC) claims, enforcing strict user assignment, and validating live token issuance.

---

## 2. SSO & RBAC Architecture Implemented
* **Custom App Registration (`Matlala STEM Academy-Learning-Portal-SSO`):** Configured single-tenant OIDC authentication with ID token issuance enabled.
* **Custom Application Role (`Portal.Admin`):** Created the `Portal Administrator` app role (`Portal.Admin`) to pass role claims inside the Entra ID token for downstream authorization.
* **Strict Access Enforcement:** Enabled `Assignment required = Yes` on the Enterprise Application service principal so only explicitly authorized identities can authenticate.
* **End-to-End Token & Log Verification:** Assigned `Karabo Teffo` to `Portal Administrator`, executed a live OIDC authorization flow (enforcing Conditional Access MFA), decoded the issued JWT on `jwt.io` to confirm `"roles": ["Portal.Admin"]`, and verified the event in Enterprise Application Sign-in logs.

---

## 3. Implementation & Validation Screenshots

### Step 1: Custom App Registration Overview
![App Registration Overview](./screenshots/03-p3-01-app-registration-overview.png)

### Step 2: OIDC Authentication & ID Token Configuration
![Authentication ID Tokens](./screenshots/03-p3-02-authentication-id-tokens.png)

### Step 3: Custom RBAC App Role (`Portal.Admin`)
![Custom App Role](./screenshots/03-p3-03-custom-app-role.png)

### Step 4: Enforcing User Assignment (`Assignment Required: Yes`)
![Assignment Required](./screenshots/03-p3-04-assignment-required.png)

### Step 5: Role-Based User Assignment (`Karabo Teffo → Portal Administrator`)
![User Role Assignment](./screenshots/03-p3-05-user-role-assigned.png)

### Step 6: Live Decoded OIDC ID Token (`jwt.io`)
![Decoded OIDC ID Token](./screenshots/03-p3-06-sso-decoded-id-token.png)

### Step 7: Enterprise Application Sign-In Log Proof (`Status: Success`)
![Enterprise App Sign-In Log](./screenshots/03-p3-07-enterprise-app-signin-log.png)

