# Essential Learning: Business Central Profiles and Guided Setup

## Profile object

A profile defines a role that can be assigned to a Role Center. Set the profile's `RoleCenter` property to the Role Center users should see.

The `Promoted` property determines whether the profile is recommended in the **Profiles (Roles)** page.

## PageCustomization object

A `PageCustomization` object defines a shared page layout for users assigned to a profile. Associate it with the profile through the profile's `Customizations` property. The value of `Customizations` must match the name of the `PageCustomization` object.

## Contextual teaching tips

Use the `AboutTitle` and `AboutText` properties to provide contextual teaching tips on pages, actions, and fields. For example, on a list page they can explain the purpose of the page or help users understand a column.

Examples from this project:

- Page title: [AboutTitle_TextPage.png](./img/AboutTitle_TextPage.png)
- Page action: [AboutTitle_TextPage2.png](./img/AboutTitle_TextPage2.png)
- Repeater column: [AboutTitle_TextPage3.png](./img/AboutTitle_TextPage3.png)

## Assisted setup wizard

Subscribe to the Guided Experience codeunit's `OnRegisterAssistedSetup` event to register the wizard in Assisted Setup:

```al
[EventSubscriber(
    ObjectType::Codeunit,
    Codeunit::System.Environment.Configuration."Guided Experience",
    OnRegisterAssistedSetup,
    '',
    true,
    true)]
local procedure InsertAssistedSetup()
begin
    // Register the assisted setup page with Guided Experience here.
end;
```

After the user saves and completes the setup, call `GuidedExperience.CompleteAssistedSetup` for the wizard page. This marks the assisted setup as complete.
