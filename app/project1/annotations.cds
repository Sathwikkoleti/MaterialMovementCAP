using MyService as service from '../../srv/mgmservice';
annotate service.GoodsMovements with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'MovementID',
                Value : MovementID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'MaterialID',
                Value : MaterialID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'MovementType',
                Value : MovementType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Plant',
                Value : Plant,
            },
            {
                $Type : 'UI.DataField',
                Label : 'RefDocType',
                Value : RefDocType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'UserID',
                Value : UserID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Remarks',
                Value : Remarks,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'MovementID',
            Value : MovementID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'MaterialID',
            Value : MaterialID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'MovementType',
            Value : MovementType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Plant',
            Value : Plant,
        },
        {
            $Type : 'UI.DataField',
            Label : 'RefDocType',
            Value : RefDocType,
        },
    ],
);

