codeunit 50071 "ECommerce Functions Sales head"
{

    trigger OnRun()
    begin
    end;

    procedure InsertSalesLine(p_SalesHeader: Record "Sales Header"; p_CodeArticle: Code[20]; p_QteCommandee: Decimal; p_PrixNet: Decimal)
    var
        rec_SalesLine: Record "Sales Line";
        NextLineNo: Integer;
        SalesCommentLine: Record "Sales Comment Line";
        SalesLine: Record "Sales Line";
    begin
        //** Cette fonction permet de créer une ligne de commande pour une commande passé en en-tête ** //

        // Récupère le numéro de ligne si il existe déjà.
        SalesLine.RESET();
        SalesLine.SETRANGE("Document Type", p_SalesHeader."Document Type");
        SalesLine.SETRANGE("Document No.", p_SalesHeader."No.");

        IF SalesLine.FIND('+') THEN
            NextLineNo := SalesLine."Line No." + 10000
        ELSE
            NextLineNo := 10000;

        //Initialisation de la ligne de la commande vente.
        rec_SalesLine.INIT();
        rec_SalesLine.VALIDATE("Document Type", p_SalesHeader."Document Type");
        rec_SalesLine.VALIDATE("Document No.", p_SalesHeader."No.");
        rec_SalesLine.VALIDATE(Type, rec_SalesLine.Type::Item);
        rec_SalesLine.VALIDATE("Line No.", NextLineNo);
        rec_SalesLine.VALIDATE("No.", p_CodeArticle);
        rec_SalesLine.VALIDATE(Quantity, p_QteCommandee);
        // MCO Le 04-03-2015 => Sur Unit Price car sur Net Unit Price cela ne fait rien
        // rec_SalesLine.VALIDATE("Net Unit Price", p_PrixNet);
        IF p_CodeArticle = 'PORT' THEN   //GB le 27/10/2015. On ne passe que les prix des ports
            rec_SalesLine.VALIDATE("Unit Price", p_PrixNet);
        // MCO Le 04-03-2015 => Sur Unit Price car sur Net Unit Price cela ne fait rien

        rec_SalesLine.INSERT(TRUE);
    end;
}

