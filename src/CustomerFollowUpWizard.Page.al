page 70700 "Cust Follow-up Wizard"
{
    PageType = NavigatePage;
    SourceTable = "Cust Follow-up Setup";
    SourceTableTemporary = true;
    Caption = 'Set up customer follow-up';

    layout
    {
        area(Content)
        {
            group(WelcomeStep)
            {
                Caption = 'Welcome';
                InstructionalText = 'Use this guide to choose defaults for customer follow-up work.';
                Visible = WelcomeStepVisible;
            }
            group(SettingsStep)
            {
                Caption = 'Follow-up defaults';
                InstructionalText = 'Choose when reminders are due and which customers the role focuses on.';
                Visible = SettingsStepVisible;

                field(ReminderDays; Rec."Reminder Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days before a customer follow-up reminder is due.';
                }
                field(ShowOnlyActive; Rec."Show Only Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether follow-up work focuses on customers that aren''t blocked.';
                }
            }
            group(FinishStep)
            {
                Caption = 'Ready to finish';
                InstructionalText = 'Select Finish to save the settings and complete the guide.';
                Visible = FinishStepVisible;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Back)
            {
                ApplicationArea = All;
                Caption = '&Back';
                Enabled = BackEnabled;
                InFooterBar = true;
                Image = PreviousRecord;
                ToolTip = 'Return to the previous step.';

                trigger OnAction()
                begin
                    MoveStep(true);
                end;
            }
            action(Next)
            {
                ApplicationArea = All;
                Caption = '&Next';
                Enabled = NextEnabled;
                InFooterBar = true;
                Image = NextRecord;
                ToolTip = 'Continue to the next step.';

                trigger OnAction()
                begin
                    MoveStep(false);
                end;
            }
            action(Finish)
            {
                ApplicationArea = All;
                Caption = '&Finish';
                Enabled = FinishEnabled;
                InFooterBar = true;
                Image = Approve;
                ToolTip = 'Save the follow-up settings and complete the guide.';

                trigger OnAction()
                begin
                    SaveSetup();
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        if FollowUpSetup.Get() then begin
            Rec := FollowUpSetup;
            Rec.Insert();
        end else begin
            Rec.Init();
            Rec."Primary Key" := '';
            Rec."Reminder Days" := 7;
            Rec."Show Only Active" := true;
            Rec.Insert();
        end;

        Step := Step::Welcome;
        SetControls();
    end;

    var
        FollowUpSetup: Record "Cust Follow-up Setup";
        GuidedExperience: Codeunit System.Environment.Configuration."Guided Experience";
        Step: Option Welcome,Settings,Finish;
        WelcomeStepVisible: Boolean;
        SettingsStepVisible: Boolean;
        FinishStepVisible: Boolean;
        BackEnabled: Boolean;
        NextEnabled: Boolean;
        FinishEnabled: Boolean;

    local procedure MoveStep(Backwards: Boolean)
    begin
        if Backwards then
            Step := Step - 1
        else
            Step := Step + 1;
        SetControls();
    end;

    local procedure SetControls()
    begin
        WelcomeStepVisible := Step = Step::Welcome;
        SettingsStepVisible := Step = Step::Settings;
        FinishStepVisible := Step = Step::Finish;
        BackEnabled := Step <> Step::Welcome;
        NextEnabled := Step <> Step::Finish;
        FinishEnabled := Step = Step::Finish;
    end;

    local procedure SaveSetup()
    begin
        if not FollowUpSetup.Get() then begin
            FollowUpSetup.Init();
            FollowUpSetup."Primary Key" := '';
            FollowUpSetup.Insert();
        end;

        FollowUpSetup."Reminder Days" := Rec."Reminder Days";
        FollowUpSetup."Show Only Active" := Rec."Show Only Active";
        FollowUpSetup.Modify();

        GuidedExperience.CompleteAssistedSetup(
            ObjectType::Page,
            Page::"Cust Follow-up Wizard");
    end;
}