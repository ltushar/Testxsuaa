using DocumentService as service from '../../srv/service';
annotate service.SalesOrder with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'isdel',
                Value : isdel,
            },
            {
                $Type : 'UI.DataField',
                Label : 'orderNo',
                Value : orderNo,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesDate',
                Value : salesDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'location',
                Value : location,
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
            Label : 'isdel',
            Value : isdel,
        },
        {
            $Type : 'UI.DataField',
            Label : 'orderNo',
            Value : orderNo,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesDate',
            Value : salesDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'location',
            Value : location,
        },
    ],
);

