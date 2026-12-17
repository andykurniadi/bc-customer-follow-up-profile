pagecustomization "Cust Follow-up Customization" customizes "Customer List"
{
    views
    {
        addfirst
        {
            view(ActiveCustomers)
            {
                Caption = 'Active customers';
                Filters = where(Blocked = const(" "));
                OrderBy = ascending(Name);
            }
        }
    }
}