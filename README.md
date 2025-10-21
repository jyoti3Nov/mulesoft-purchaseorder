# 🧾 Purchase Order Integration (MuleSoft)

This project demonstrates an **end-to-end integration built with Mule 4**, simulating a real-world enterprise use case where a **Purchase Order (PO)** request is received via API, validated against a schema (XSD), transformed and enriched, and finally published to **Azure Service Bus** for downstream ERP processing.

---

## 🚀 Project Overview

**Goal:**  
Build a simple but complete MuleSoft flow that connects multiple integration layers:

1. **Receive Input** – A Purchase Order XML payload through an HTTP endpoint (simulating an API call).  
2. **Validate** – Validate the XML structure using an XSD schema to ensure data quality.  
3. **Transform** – Use XSLT and DataWeave to enrich and reshape the message.  
4. **Publish** – Send the processed and enriched order message to an **Azure Service Bus queue** for ERP consumption.  
5. **Test** – Validate logic and data integrity using MUnit test cases.

---

## 🧩 Mule Flow Design

┌──────────────────────┐
│ HTTP Listener │ ← Incoming PO XML
└─────────┬────────────┘
│
▼
┌──────────────────────┐
│ Validate Schema (XSD)│ ← Checks XML format
└─────────┬────────────┘
│
▼
┌──────────────────────┐
│ XSLT Transformation │ ← Normalizes & enriches
└─────────┬────────────┘
│
▼
┌──────────────────────┐
│ DataWeave Mapping │ ← Adds computed fields
└─────────┬────────────┘
│
▼
┌──────────────────────┐
│ Azure Service Bus │ ← Publishes enriched order
└──────────────────────┘

---

## 🧠 Key Features

- **XML Schema Validation** using Mule’s `validation` module  
- **XSLT Transformation** with Mule’s `xml-module`  
- **DataWeave Enrichment** to calculate totals and timestamps  
- **Secure Properties** configuration (no secrets stored in code)  
- **Azure Service Bus Connector** for reliable messaging  
- **MUnit Tests** covering both valid and invalid payloads  

---

## 🧪 MUnit Tests

| Test Name | Description | Expected Result |
|------------|--------------|-----------------|
| `purchaseorder-valid-payload` | Sends a valid PO XML and asserts successful flow execution | ✅ Pass |
| `purchaseorder-invalid-schema` | Sends malformed XML and validates schema error handling | ✅ Pass |

MUnit provides confidence that schema validation and transformations work as expected before deployment.

---

## 🛡️ Secure Configuration

Sensitive configuration (e.g., Azure Service Bus connection keys) are **externalized** using Mule’s property placeholder mechanism:

```xml
<azure-service-bus-messaging:sas-connection
    namespace="${servicebus.namespace}"
    sharedAccessKeyName="${servicebus.keyname}"
    sharedAccessKey="${servicebus.key}" />
Values are stored in src/main/resources/properties/dev.properties, which is excluded from Git using .gitignore.

⚙️ Tech Stack
Component	Version
Mule Runtime	4.x
Java	17
Anypoint Studio	7.x
Azure Service Bus Connector	1.4.x
MUnit	2.x
🧱 Project Structure
purchaseorder/
├── src/
│   ├── main/
│   │   ├── mule/
│   │   │   └── purchaseorder.xml        # Main flow
│   │   ├── resources/
│   │   │   ├── xsd/                     # Schema files
│   │   │   ├── xslt/                    # XSL transformations
│   │   │   └── properties/              # Local property files
│   └── test/munit/
│       └── purchaseorder-test-suite.xml # MUnit test suite
├── pom.xml
└── README.md
💡 Future Enhancements

Use Mule Secure Configuration Properties for AES-encrypted secrets

Add API Manager policies (rate limiting, client ID enforcement)

Deploy via Azure DevOps CI/CD pipeline with automated MUnit execution

Extend flow to persist PO data to Azure SQL or send ERP API call
