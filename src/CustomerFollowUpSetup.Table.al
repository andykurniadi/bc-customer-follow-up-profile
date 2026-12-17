table 70700 "Cust Follow-up Setup"
{
    Caption = 'Customer Follow-up Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(2; "Reminder Days"; Integer)
        {
            Caption = 'Reminder Days';
            MinValue = 1;
            DataClassification = CustomerContent;
        }
        field(3; "Show Only Active"; Boolean)
        {
            Caption = 'Show Only Active Customers';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}