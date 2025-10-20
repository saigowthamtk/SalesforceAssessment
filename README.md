# Salesforce Assessment

A comprehensive Salesforce development assessment project showcasing best practices in Apex, Lightning Web Components (LWC), Visualforce, and Salesforce DX.

## 📋 Table of Contents

- [Overview](#overview)
- [Project Structure](#project-structure)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Setup Instructions](#setup-instructions)
- [Components](#components)
- [Testing](#testing)
- [Deployment](#deployment)
- [Best Practices](#best-practices)
- [Contributing](#contributing)

## 🎯 Overview

This project demonstrates various Salesforce development concepts including:

- **Apex Classes**: Handler classes, utility classes, and controllers
- **Apex Triggers**: Event-driven automation for Account and Contact objects
- **Lightning Web Components**: Modern UI components for Salesforce Lightning Experience
- **Visualforce Pages**: Classic UI pages with custom controllers
- **Test Classes**: Comprehensive unit tests with proper coverage

## 📁 Project Structure

```
SalesforceAssessment/
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/           # Apex classes
│           ├── triggers/          # Apex triggers
│           ├── lwc/              # Lightning Web Components
│           └── pages/            # Visualforce pages
├── sfdx-project.json             # Salesforce DX project configuration
├── .gitignore                    # Git ignore rules
└── README.md                     # This file
```

## ✨ Features

### Apex Classes

1. **AccountHandler** - Business logic for Account operations
   - Updates related Contacts when Account rating changes
   - Calculates Contact counts for Accounts
   - Validates Account records

2. **ContactHandler** - Business logic for Contact operations
   - Prevents deletion of Contacts with active Cases
   - Creates default Tasks for new Contacts
   - Syncs Contact mailing address from Account billing address

3. **StringUtils** - Utility class for string operations
   - String validation methods
   - String manipulation utilities
   - Random string generation

4. **AccountController** - Controller for Lightning Web Components
   - Retrieves Account list
   - Creates new Accounts
   - Deletes Accounts

5. **ContactExtension** - Controller extension for Visualforce
   - Loads related Cases for Contacts
   - Extends standard Contact controller functionality

### Triggers

1. **AccountTrigger** - Automation for Account object
   - Before Insert/Update: Validates Account records
   - After Update: Updates related Contacts when rating changes

2. **ContactTrigger** - Automation for Contact object
   - Before Insert/Update: Syncs address from Account
   - Before Delete: Prevents deletion with active Cases
   - After Insert: Creates default follow-up Task

### Lightning Web Components

1. **accountList** - Displays list of Accounts in a data table
   - Wire service for data retrieval
   - Refresh functionality
   - Error handling

### Visualforce Pages

1. **AccountList** - Paginated list view of Accounts
   - Standard set controller
   - Pagination controls
   - Multiple field display

2. **ContactDetails** - Contact edit page with related Cases
   - Custom controller extension
   - Related records display
   - Standard CRUD operations

## 🔧 Prerequisites

- Salesforce CLI (sfdx)
- Salesforce Developer Edition or Sandbox org
- Git
- VS Code with Salesforce Extensions (recommended)

## 🚀 Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/saigowthamtk/SalesforceAssessment.git
   cd SalesforceAssessment
   ```

2. **Authorize your Salesforce org**
   ```bash
   sfdx auth:web:login -a MyDevOrg
   ```

3. **Deploy the source to your org**
   ```bash
   sfdx force:source:deploy -p force-app -u MyDevOrg
   ```

4. **Assign permission sets (if applicable)**
   ```bash
   sfdx force:user:permset:assign -n YourPermissionSet -u MyDevOrg
   ```

5. **Open your org**
   ```bash
   sfdx force:org:open -u MyDevOrg
   ```

## 🔍 Components

### Apex Classes (10 files)
- `AccountHandler.cls` & `AccountHandlerTest.cls`
- `ContactHandler.cls` & `ContactHandlerTest.cls`
- `StringUtils.cls` & `StringUtilsTest.cls`
- `AccountController.cls` & `AccountControllerTest.cls`
- `ContactExtension.cls` & `ContactExtensionTest.cls`

### Triggers (2 files)
- `AccountTrigger.trigger`
- `ContactTrigger.trigger`

### Lightning Web Components (1 component)
- `accountList` - JavaScript, HTML, and metadata files

### Visualforce Pages (2 files)
- `AccountList.page`
- `ContactDetails.page`

## 🧪 Testing

Run all tests:
```bash
sfdx force:apex:test:run -u MyDevOrg -c -r human
```

Run specific test class:
```bash
sfdx force:apex:test:run -n AccountHandlerTest -u MyDevOrg -r human
```

Check code coverage:
```bash
sfdx force:apex:test:run -u MyDevOrg -c -r human --codecoverage
```

All test classes provide comprehensive coverage:
- AccountHandlerTest
- ContactHandlerTest
- StringUtilsTest
- AccountControllerTest
- ContactExtensionTest

## 📦 Deployment

### Deploy to Production

1. **Create a deployment package**
   ```bash
   sfdx force:source:convert -d mdapi-output
   ```

2. **Deploy to production**
   ```bash
   sfdx force:mdapi:deploy -d mdapi-output -u MyProdOrg -w 10
   ```

3. **Run tests in production**
   ```bash
   sfdx force:apex:test:run -u MyProdOrg -l RunLocalTests -w 10
   ```

## 📚 Best Practices Demonstrated

1. **Bulkification**: All Apex code handles bulk operations
2. **Test Coverage**: All classes have associated test classes
3. **Error Handling**: Proper error handling in all components
4. **Security**: `with sharing` keyword used appropriately
5. **Code Organization**: Separation of concerns (handlers, controllers, utilities)
6. **Documentation**: Comprehensive inline comments and method descriptions
7. **SOQL Best Practices**: Queries in loops avoided, selective queries used
8. **Naming Conventions**: Clear, descriptive names for all components

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/YourFeature`)
3. Commit your changes (`git commit -m 'Add YourFeature'`)
4. Push to the branch (`git push origin feature/YourFeature`)
5. Open a Pull Request

## 📝 License

This project is created for educational and assessment purposes.

## 👤 Author

**Sai Gowtham TK**
- GitHub: [@saigowthamtk](https://github.com/saigowthamtk)

## 🙏 Acknowledgments

- Salesforce Developer Documentation
- Salesforce Trailhead
- Salesforce Community

---

**Note**: This is an assessment project demonstrating Salesforce development skills. The components showcase various Salesforce platform capabilities and best practices.