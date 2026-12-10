# Prerequisites

**Microsoft Fabric Workshop: Build AI-Ready Data on Fabric: From Medallion to Ontology in One Morning**
To follow along hands-on, complete the steps below before the session. They take about 30 to 45 minutes.

> [!TIP]
> **Can't use your own Fabric tenant?** For example, you are on a US government (GCC or GCC High) tenant, or your admin can't turn the settings on in time. Skip to [If you can't use your own tenant](#if-you-cant-use-your-own-tenant). We will host you in our workshop environment.

## What you need

- A Microsoft Fabric account that can create a workspace on a Fabric capacity. A free trial works for the first four labs: [Fabric trial](https://learn.microsoft.com/fabric/get-started/fabric-trial).
- To create and test a Fabric data agent in the final labs, you need a paid Fabric capacity (**F2 or higher**). The trial does not support data agents. If you have an F2, make sure it is running (not paused) during the session.
- Permission to register an app in Microsoft Entra ID and add a client secret to it (or an admin who can do it for you), and a work account that can sign in with MFA.

## Step 1: Ask your Fabric admin to confirm these tenant settings

They are in the Fabric Admin portal under **Tenant settings**. They need to be on for you (or your security group):

- Users can create Fabric items
- Users can create Ontology (preview) items
- User can create Graph (preview)
- Users can create and share Data agent item types (preview)
- Users can use Copilot and other features powered by Azure OpenAI (if your tenant is outside the US or EU, also allow cross-geo processing and storing for AI)
- Service principals can call Fabric public APIs (older tenants: *Service principals can use Fabric APIs*). Kenseme needs this to connect to your workspace.

> [!NOTE]
> Settings can take up to an hour to take effect, so do this first.

## Step 2: Create a workspace

1. Go to [app.fabric.microsoft.com](https://app.fabric.microsoft.com) and select **Workspaces**, then **New workspace**.
2. Name it `Macula-FabricDemo-Workshop`.
3. Under **Advanced**, set the license mode to **Trial**, **Premium** or **Fabric**, then **Apply**. Leave the workspace empty.

## Step 3: Create a lakehouse

1. In the workspace, select **New item**, then **Lakehouse**.
2. Name it `FabricWorkshopDemo` and turn on **Lakehouse schemas**.
3. Confirm you see the **Tables** and **Files** folders.

## Step 4: Create your service principal

This is how Kenseme connects to your Fabric.

1. Go to [portal.azure.com](https://portal.azure.com) and sign in with the account you use for Fabric.
2. Open **Microsoft Entra ID**, then **App registrations**, then **New registration**.
3. Name it `kenseme-workshop-<your initials>`. Keep **Supported account types** on single tenant. Select **Register**.
4. On the **Overview** page, copy the **Application (client) ID** and the **Directory (tenant) ID** into a private text file.
5. Go to **Certificates & secrets**, then **Client secrets**, then **New client secret**. Name it `Workshop` and select **Add**. Copy the secret **Value** (not the Secret ID) into the same file right away. The portal shows it only once.
6. Back in Fabric, open your workspace, select **Manage access**, then **Add people or groups**. Search for `kenseme-workshop-<your initials>`, choose the role **Member**, and select **Add**.

Bring the file with the three values (tenant ID, client ID, secret) to the workshop, and keep it private. If your admin does not let you register apps, ask them to create the app and send you the three values, then do step 6 yourself.

## Kenseme

We will create a Kenseme organization for each of you, named `Workshop - <your initials>`. On the day, you will sign in at <https://demo509.maculablaze.com> with the email you send us. Please use the option "Continue with Microsoft" while signing in to Kenseme - 
<img width="372" height="614" alt="image" src="https://github.com/user-attachments/assets/407dc3f1-7676-460d-8ca2-c229a31c5127" />


## If you can't use your own tenant

Tell your Macula contact. We will give you a Fabric workspace in Macula's workshop environment, plus Kenseme access, for the workshop. You can skip Steps 1 to 4. This access is for the workshop only. We will remove the accounts, workspaces and Kenseme access when the workshop is completed.

Please sign in once before the workshop to confirm you can see your workspace. If something doesn't work, let us know and we will fix it.

> [!IMPORTANT]
> Use only the workshop sample data. Don't upload any of your organization's data into our environment.
