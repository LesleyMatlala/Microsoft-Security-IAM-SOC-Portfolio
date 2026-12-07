# Project 2: Identity Governance & Automated Joiner Lifecycle Workflows

## 1. Business Problem
Without periodic access recertification and automated provisioning, users accumulate excessive permissions over time ("privilege creep"), while manual onboarding delays productivity or causes inconsistent security group assignments.

**Objective:** Implement Zero-Trust Identity Governance in Microsoft Entra ID by enforcing recurring Access Reviews on privileged security groups and automating Joiner onboarding tasks via Entra ID Lifecycle Workflows.

---

## 2. Governance & Lifecycle Controls Implemented

### Part A: Privileged Group Access Review (`AR01`)
* **Target Resource:** Privileged security group `SG-IT-Privileged-Support` (`Karabo Teffo`, `Fortunate Ledwaba`).
* **Review Policy (`AR01 - Monthly Privileged IT Group Review`):**
  * **Reviewer:** Security Administrator (`Lesley Matlala`)
  * **Auto-Apply & Zero-Trust Default:** Enabled *Auto apply results to resource* and configured *Remove access* if reviewers fail to respond.
  * **Recertification Execution:** Leveraged Entra sign-in recommendations (`Inactive user` signal) to **Approve** `Karabo Teffo` and **Deny** `Fortunate Ledwaba` via the My Access portal.

### Part B: Automated Joiner Lifecycle Workflow (`WF01`)
* **Workflow (`WF01 - Automated IT Onboarding (Joiner)`):**
  * **Tasks Configured:** Enable user account, send automated welcome email to manager, and automatically provision membership into `SG-IT-Privileged-Support`.
  * **Root-Cause Troubleshooting & Execution:** Diagnosed a `manager attribute is missing or invalid` task failure in **Workflow history**, updated the directory `Manager` attribute on `Fortunate Ledwaba`, and re-executed `WF01` on demand to verify 100% task completion.

---

## 3. Implementation & Validation Screenshots

### Step 1: Active Privileged Access Review (`AR01`)
![Access Review Overview](../02-p2-ar01-active-overview.png)

### Step 2: Reviewer Decisions & Sign-In Recommendations (My Access Portal)
![My Access Review Decisions](../02-p2-myaccess-decisions.png)

### Step 3: Automated Joiner Workflow Configuration (`WF01`)
![Lifecycle Workflow Overview](../04-lifecycle-workflow-tasks.png)

### Step 4: Troubleshooting Missing Directory Manager Attribute
![Workflow Troubleshooting Error](../04-lifecycle-workflow-tasks.png)

### Step 5: On-Demand Execution & All Tasks Completed (`Workflow History`)
![Lifecycle Workflow Execution History](../05-lifecycle-workflow-history.png)

