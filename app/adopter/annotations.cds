using AdopterService as service from '../../srv/service';
using from '../../db/Schema';

annotate service.adopterInput with {
    name                @Common.Label: 'You are adopting';
    address             @Common.Label: 'Address'  @UI.MultiLineText: true;
    phone               @Common.Label: 'Phone';
    update              @Common.Label: 'Update';
    email               @Common.Label: 'Email';
    applicationSummary  @Common.Label: 'Summary'  @UI.MultiLineText: true;
};

annotate service.Animals with @(
    UI.SelectionPresentationVariant #SelPreVarAVL:{
        $Type: 'UI.SelectionPresentationVariantType',
        Text: 'All Animals',
        SelectionVariant: {
            $Type: 'UI.SelectionVariantType',
            Text: 'All Animals',
            SelectOptions: [
                {
                    $Type: 'UI.SelectOptionType',
                    PropertyName: adoptionStatus_code,
                    Ranges: [
                        {
                            $Type: 'UI.SelectOptionRangeType',
                            Sign: #I,
                            Option: #EQ,
                            Low: 'A',
                        },
                    ],
                },
            ],
        },
        PresentationVariant: {
            $Type: 'UI.PresentationVariantType',
            Visualizations: [@UI.LineItem#AnimalsAvl],
            SortOrder: [
                {
                    $Type: 'UI.SortOrderType',
                    Property: ID,
                    Descending: false,
                },
            ],
        },
    },

    UI.SelectionPresentationVariant #SelPreVarPEN:{
        $Type: 'UI.SelectionPresentationVariantType',
        Text: 'Pending',
        SelectionVariant: {
            $Type: 'UI.SelectionVariantType',
            Text: 'Pending',
            SelectOptions: [
                {
                    $Type: 'UI.SelectOptionType',
                    PropertyName: adoptionStatus_code,
                    Ranges: [
                        {
                            $Type: 'UI.SelectOptionRangeType',
                            Sign: #I,
                            Option: #EQ,
                            Low: 'P',
                        },
                    ],
                },
            ],
        },
        PresentationVariant: {
            $Type: 'UI.PresentationVariantType',
            Visualizations: [@UI.LineItem#Pending],
            SortOrder: [
                {
                    $Type: 'Common.SortOrderType',
                    Property: ID,
                    Descending: false,
                }
            ],
            GroupBy: [displayName],
        },
    },

    UI.FieldGroup #GeneratedGroup    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: '{i18n>Name}',
                Value: name,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>Species}',
                Value: species_code,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>Breed}',
                Value: breed,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>Age}',
                Value: age,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>HealthStatus}',
                Value: healthStatus_code,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>AdoptionStatus}',
                Value: adoptionStatus_code,
            },
            {
                $Type: 'UI.DataField',
                Label: '{i18n>DisplayName}',
                Value: displayName,
            },
        ],
    },
    UI.Facets                        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Details}',
            ID    : 'i18nDetails',
            Target: '@UI.FieldGroup#i18nDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>AdopterDetails}',
            ID    : 'i18nAdopterDetails',
            Target: '@UI.FieldGroup#i18nAdopterDetails',
        },
    ],
    UI.LineItem #AnimalsAvl          : [
        {
            $Type: 'UI.DataField',
            Value: displayName,
            Label: '{i18n>DisplayName}',
        },
        {
            $Type                    : 'UI.DataField',
            Value                    : healthStatus_code,
            Criticality              : healthStatus.criticality,
            CriticalityRepresentation: #WithIcon,
        },
        {
            $Type: 'UI.DataField',
            Value: breed,
            Label: '{i18n>Breed}',
        },
        {
            $Type: 'UI.DataField',
            Value: age,
            Label: '{i18n>Age}',
        },
        {
            $Type: 'UI.DataField',
            Value: adoptionStatus_code,
        },
        {
            $Type      : 'UI.DataFieldForAction',
            Action     : 'AdopterService.Adopt',
            Label      : 'Adopt',
            Inline     : true,
            Criticality: #Positive,
            @UI.Hidden : {$edmJson: {$Ne: [
                {$Path: 'adoptionStatus_code'},
                'A'
            ]}}
        },
    ],
    UI.LineItem #Pending          : [
        {
            $Type: 'UI.DataField',
            Value: displayName,
            Label: '{i18n>DisplayName}',
        },
        {
            $Type                    : 'UI.DataField',
            Value                    : healthStatus_code,
            Criticality              : healthStatus.criticality,
            CriticalityRepresentation: #WithIcon,
        },
        {
            $Type: 'UI.DataField',
            Value: breed,
            Label: '{i18n>Breed}',
        },
        {
            $Type: 'UI.DataField',
            Value: age,
            Label: '{i18n>Age}',
        },
        {
            $Type: 'UI.DataField',
            Value: adoptionStatus_code,
        },
        {
            $Type      : 'UI.DataFieldForAction',
            Action     : 'AdopterService.Adopt',
            Label      : 'Adopt',
            Inline     : true,
            Criticality: #Positive,
            @UI.Hidden : {$edmJson: {$Ne: [
                {$Path: 'adoptionStatus_code'},
                'A'
            ]}}
        },
    ],
    
    UI.SelectionFields               : [
        adoptionStatus_code,
        healthStatus_code,
        species_code,
    ],
    UI.HeaderInfo                    : {
        Title         : {
            $Type: 'UI.DataField',
            Value: displayName,
        },
        TypeName      : '',
        TypeNamePlural: '',
        Description   : {
            $Type: 'UI.DataField',
            Value: breed,
        },
    },
    UI.FieldGroup #i18nDetails       : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type                    : 'UI.DataField',
                Value                    : healthStatus_code,
                Criticality              : healthStatus.criticality,
                CriticalityRepresentation: #WithIcon,
            },
            {
                $Type: 'UI.DataField',
                Value: age,
                Label: '{i18n>Age}',
            },
            {
                $Type: 'UI.DataField',
                Value: adoptionStatus_code,
            },
            {
                $Type: 'UI.DataField',
                Value: species_code,
            },
        ],
    },
    UI.FieldGroup #i18nAdopterDetails: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: adopter.name,
                Label: '{i18n>Name}',
            },
            {
                $Type: 'UI.DataField',
                Value: adopter.address,
                Label: 'Address',
            },
            {
                $Type: 'UI.DataField',
                Value: adopter.email,
                Label: '{i18n>Email}',
            },
            {
                $Type: 'UI.DataField',
                Value: adopter.phone,
                Label: '{i18n>Phone}',
            },
        ],
    },
    UI.LineItem : [
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
);

annotate service.Animals with {
    adoptionStatus @(
        Common.Label                   : '{i18n>AdoptionStatus}',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'AdoptionStatuses',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: adoptionStatus_code,
                ValueListProperty: 'name',
            }, ],
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate service.Animals with {
    healthStatus @(
        Common.Label                   : '{i18n>HealthStatus}',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'HealthStatus',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: healthStatus_code,
                ValueListProperty: 'name',
            }, ],
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate service.Animals with {
    species @Common.Label: '{i18n>Species}'
};

annotate service.HealthStatus with {
    name @(
        Common.Text                    : code,
        Common.Text.@UI.TextArrangement: #TextLast,
    )
};
annotate service.AdoptionApplications with @(
    UI.LineItem #tableView : [
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View AdoptionApplications',
    },
    UI.LineItem #tableView1 : [
        {
            $Type : 'UI.DataField',
            Value : applicationDate,
            Label : '{i18n>ApplicationDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : animal.displayName,
            Label : '{i18n>Animal}',
        },
        {
            $Type : 'UI.DataField',
            Value : applicationSummary,
            Label : '{i18n>Summary}',
        },
        {
            $Type : 'UI.DataField',
            Value : animal.adoptionStatus_code,
        },
        {
            $Type : 'UI.DataField',
            Value : animal.healthStatus_code,
        },
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView1',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>Applications}',
    },
    UI.LineItem #tableView2 : [
        {
            $Type : 'UI.DataField',
            Value : applicationDate,
            Label : '{i18n>ApplicationDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : animal.displayName,
            Label : '{i18n>Animal}',
        },
        {
            $Type : 'UI.DataField',
            Value : applicationSummary,
            Label : '{i18n>Summary}',
        },
        {
            $Type : 'UI.DataField',
            Value : animal.adoptionStatus_code,
        },
        {
            $Type : 'UI.DataField',
            Value : animal.healthStatus_code,
            Criticality : animal.healthStatus.criticality,
            CriticalityRepresentation : #WithIcon,
        },
    ],
    UI.SelectionPresentationVariant #tableView2 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView2',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>Applications}',
    },
);

