reportextension 50000 "Create Reminders" extends "Create Reminders" //188
{
    dataset
    {
        modify(Customer)
        {
            RequestFilterFields = "No.", "Reminder Terms Code";
        }
    }
}