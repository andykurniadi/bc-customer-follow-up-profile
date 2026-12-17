# Customer Follow-up Profile

A Microsoft Dynamics 365 Business Central AL extension that adds a customer follow-up role, an assisted setup guide, and contextual guidance to the Customer List.

Based on the [Microsoft Learn: Customize the interface and implement onboarding exercise](https://learn.microsoft.com/en-gb/training/modules/customize-interface-implement-onboarding/exercise).

## Features

- Adds the **Customer Follow-up** profile, based on the Business Manager Role Center.
- Adds an **Active customers** view to the Customer List. It excludes blocked customers and sorts by name.
- Adds a **Set up customer follow-up** action and registers the guide under Assisted Setup.
- Provides a three-step setup wizard for configuring:
  - Reminder days (defaults to 7; minimum is 1).
  - Whether follow-up should focus on active customers (defaults to enabled).
- Saves the setup values in the Customer Follow-up Setup table.
- Adds page-level and field-level teaching tips to the Customer List.

## Project structure

```text
.
├── app.json
├── artifacts/
│   └── Andy Kurniadi Pub_Customer FollowUp Profile_1.0.0.0.app
├── img/
│   └── AboutTitle_TextPage*.png
└── src/
    ├── CustomerFollowUpCustomization.PageCustomization.al
    ├── CustomerFollowUpList.PageExt.al
    ├── CustomerFollowUpProfile.Profile.al
    ├── CustomerFollowUpRegistration.Codeunit.al
    ├── CustomerFollowUpSetup.Table.al
    └── CustomerFollowUpWizard.Page.al
```

## Requirements

- Visual Studio Code with the AL Language extension to build or publish the project.
- A Business Central environment compatible with the versions specified in `app.json`.

The app manifest specifies runtime `18.0`, platform `29.0.59471.0`, and application `29.2.59433.59544`.

## Build and publish

1. Open the project folder in Visual Studio Code.
2. Configure a Business Central target environment using the AL extension.
3. Download symbols for the target environment.
4. Run **AL: Package** to build the extension.
5. Run **AL: Publish** to publish it to the configured environment.

A prebuilt extension package is available in `artifacts/`.

## Setup

After installing the extension:

1. Open the Customer List and select **Set up customer follow-up**, or open the guide from Assisted Setup.
2. Choose the reminder interval and active-customer preference.
3. Finish the guide to save the settings.

## Current behavior

The setup wizard stores the reminder interval and active-customer preference. The **Active customers** view currently has a fixed filter that excludes blocked customers; it does not read the saved preference or apply the reminder interval to customer records.

## License

This project is licensed under the MIT License. See [LICENSE](./LICENSE) for details.
