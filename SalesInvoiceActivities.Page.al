page 50130 "Sales Invoice Activities"
{
    PageType = CardPart;
    SourceTable = "Sales Invoice Cue";
    Caption = 'Actividades de facturas de venta';

    layout
    {
        area(Content)
        {
            cuegroup("Sales Invoice")
            {
                Caption = 'Factura de venta';

                field("Sales Invoice - Open"; Rec."Sales Invoice - Open")
                {
                    ApplicationArea = All;
                    ToolTip = 'Número de facturas de venta pendientes';
                }
                field("Sales Invoice - Released"; Rec."Sales Invoice - Released")
                {
                    ApplicationArea = All;
                    ToolTip = 'Número de facturas de venta emitidas';
                }
                field("Sales this Month"; Rec."Sales this Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Ventas de este mes';
                    DrillDownPageId = "Customer Ledger Entries";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        Rec."Sales this Month" := Rec.CalcSalesThisMonthAmount();
    end;
}