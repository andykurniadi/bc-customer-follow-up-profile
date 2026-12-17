pageextension 70700 "Cust Follow-up List Ext" extends "Customer List"
{
    AboutTitle = 'About customer follow-up';
    AboutText = 'Review active customer accounts and start the setup guide for consistent follow-up.';

    layout
    {
        modify(Name)
        {
            ToolTip = 'Specifies the customer name used in follow-up activities.';
            AboutTitle = 'Identify the account';
            AboutText = 'Use the customer name to confirm that follow-up is applied to the intended account.';
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(SetUpCustomerFollowUp)
            {
                ApplicationArea = All;
                Caption = 'Set up customer follow-up';
                Image = Setup;
                RunObject = page "Cust Follow-up Wizard";
                ToolTip = 'Open the guide that configures default customer follow-up settings.';
                AboutTitle = 'Choose follow-up defaults';
                AboutText = 'Use the guide to set a reminder interval and decide whether follow-up focuses on active customers.';
            }
        }
    }
}