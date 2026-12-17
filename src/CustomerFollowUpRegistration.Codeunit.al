codeunit 70700 "Cust Follow-up Registration"
{
    [EventSubscriber(ObjectType::Codeunit,
        Codeunit::System.Environment.Configuration."Guided Experience",
        OnRegisterAssistedSetup, '', true, true)]
    local procedure InsertAssistedSetup()
    var
        GuidedExperience: Codeunit System.Environment.Configuration."Guided Experience";
        AssistedSetupGroup: Enum System.Environment.Configuration."Assisted Setup Group";
        VideoCategory: Enum System.Media."Video Category";
    begin
        GuidedExperience.InsertAssistedSetup(
            'Set up customer follow-up',
            'Customer follow-up',
            'Choose defaults for customer follow-up work.',
            5,
            ObjectType::Page,
            Page::"Cust Follow-up Wizard",
            AssistedSetupGroup::ReadyForBusiness,
            '',
            VideoCategory::Uncategorized,
            '',
            true);
    end;
}