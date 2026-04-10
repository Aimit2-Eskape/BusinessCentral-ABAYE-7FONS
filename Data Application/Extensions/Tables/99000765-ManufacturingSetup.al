tableextension 50193 "Manufacturing Setup" extends "Manufacturing Setup" //99000765
{
    fields
    {
        field(50000; "Délai Production -> échéance"; DateFormula)
        {
            Description = 'AD Le 18-12-2014 => Pour calculer la date d''échéance de l''OF';
            Caption = 'Délai Production -> échéance';
        }
        field(50001; Editor; Text[60])
        {
            Caption = 'Rédacteur';
            Description = 'FBO le 11-09-2017 => FE20170905';
        }
        field(50002; Approvator; Text[60])
        {
            Caption = 'Approbateur';
            Description = 'FBO le 11-09-2017 => FE20170905';
        }
    }
}

