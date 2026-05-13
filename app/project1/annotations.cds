using MyService as service from '../../srv/service';

annotate service.person with @(


        odata.draft.enabled,

  
        UI.FieldGroup #GeneratedGroup   : {
                $Type: 'UI.FieldGroupType',
                Data : [
                        {
                                $Type: 'UI.DataField',
                                Label: 'Id',
                                Value: Id,
                        },
                        {
                                $Type: 'UI.DataField',
                                Value: personName,
                        },
                        {
                                $Type: 'UI.DataField',
                                Value: age,
                        },
                        {
                                $Type: 'UI.DataField',
                                Label: 'Salary',
                                Value: salary

                        },
                        {
                           $Type:'UI.DataField',
                           Label:'completion',
                           Value:projectCompletion     
                        }
                        ,        {
            $Type : 'UI.DataField',
            Value : attachment,
            Label : 'Profile Image'
        }



                ],
        },

        UI.DataPoint #ProjectProgress   : {
                Value      : projectCompletion,
                Title      : 'Project Progress',
                TargetValue: 10
                ,
                Criticality:progressCritcality,
                 Visualization : #Progress
        },

        UI.FieldGroup #departmentDetails: {
                $Type: 'UI.FieldGroupType',
                Data : [
                        {
                                $Type: 'UI.DataField',
                                Label: 'Employee Name',
                                Value: personName
                        },
                        {
                                $Type: 'UI.DataField',
                                Label: 'department',
                                Value: department_depId,

                        },
                        {
                                $Type: 'UI.DataField',
                                Label: 'Salary',
                                Value: salary,
                        }

                ]


        },

        UI.FieldGroup #personalInfo     : {





                $Type: 'UI.FieldGroupType',
                Data : [
                        {
                                $Type: 'UI.DataField',
                                Label: 'Employee Name',
                                Value: personName
                        },
                        {
                                $Type: 'UI.DataField',
                                Label: 'Age',
                                Value: age

                        },
                ]

        },

        UI.HeaderInfo                   : {
                TypeName      : 'person',
                TypeNamePlural: 'people',
                Title         : {Value: 'personName'},
                Description   : {Value: 'age'}

        },
        UI.FieldGroup #headerdata       : {Data: [
                {
                        $Type: 'UI.DataField',
                        Value: personName,
                        Label: 'Name',
                },
                {
                        $Type: 'UI.DataField',
                        Value: age,
                        Label: 'Age'
                },
                {
                        $Type: 'UI.DataField',
                        Value: salary,
                        Label: 'Salary'
                },
                {
                        $Type: 'UI.DataField',
                        Value: Date_of_joining,
                        Label: 'Date_of_joining'
                }
        ]},

        UI.HeaderFacets                 : [
                {
                        $Type : 'UI.ReferenceFacet',
                        Label : 'Basic Info',
                        Target: '@UI.FieldGroup#headerdata',
                },
                {
                        $Type : 'UI.ReferenceFacet',
                        Label : 'Progress',
                        Target: '@UI.DataPoint#ProjectProgress'
                }
        ],

        UI.SelectionFields              : [
                age,
                personName,
                department_depId
        ],

        UI.Facets                       : [

                {
                        $Type : 'UI.ReferenceFacet',
                        ID    : 'GeneratedFacet1',
                        Label : 'General Information',
                        Target: '@UI.FieldGroup#GeneratedGroup',
                },
                {
                        $Type : 'UI.ReferenceFacet',
                        Label : 'departmentInfo',
                        Target: '@UI.FieldGroup#departmentDetails'
                },


                {
                        $Type : 'UI.ReferenceFacet',
                        Label : 'personInfo',
                        Target: '@UI.FieldGroup#personalInfo'
                },
                {
                        $Type : 'UI.ReferenceFacet',
                        Label : 'deptInfo',
                        Target: 'projects/@UI.LineItem'

                }
              
        ],

        UI.LineItem                     : [
                {
                        $Type             : 'UI.DataField',
                        Label             : 'Id',
                        Value             : Id,
                        @HTML5.CssDefaults: {width: '150px'},
                        ![@UI.Importance] :#Low ,
                },
                {
                        $Type             : 'UI.DataFieldWithUrl',
                        Value             : personName,
                        Url               : 'https://www.google.co.in/',
                        @HTML5.CssDefaults: {width: '150px'},
                         ![@UI.Importance] :#Low
                },
                {
                        $Type             : 'UI.DataField',
                        Label             : 'department',
                        Value             : department.departmentName,
                        @HTML5.CssDefaults: {width: '150px'},
                         ![@UI.Importance] :#High
                },
                {
                        $Type: 'UI.DataField',
                        Label: 'Completion',
                        Value: projectCompletion,
                         ![@UI.Importance] :#High
                },

                {
                        $Type             : 'UI.DataField',
                        Value             : age,
                        Criticality       : criticality,
                        @HTML5.CssDefaults: {width: '150px'}
                },
                {
                        $Type             : 'UI.DataField',
                        Label             : 'Salary',
                        Value             : salary,
                        @HTML5.CssDefaults: {width: '150px'}

                },
                {
                        $Type             : 'UI.DataFieldForAction',
                        Label             : 'Increase Salary',
                        Action            : 'MyService.increaseSalary',
                        @HTML5.CssDefaults: {width: '150px'}
                },

                {
                        $Type             : 'UI.DataFieldForAction',
                        Label             : 'GET TOTAL',
                        Action            : 'MyService.EntityContainer/getTotalSalary',
                        @HTML5.CssDefaults: {width: '150px'}
                }


        ],
        UI.PresentationVariant          : {
                MaxItems      : 2,


                Visualizations: ['@UI.LineItem']
        },


);

// annotate service.person with {
//         department @Common.ValueList: {


//                 $Type         : 'Common.ValueListType',
//                 CollectionPath: 'department',
//                 Parameters    : [
//                         {
//                                 $Type            : 'Common.ValueListParameterInOut',
//                                 LocalDataProperty: department_depId,
//                                 ValueListProperty: 'depId'
//                         },
//                         {
//                                 $Type            : 'Common.ValueListParameterDisplayOnly',
//                                 ValueListProperty: 'departmentName'
//                         }
//                 ],

//         }

// };

annotate service.person with {

    department @(
    
        Common.ValueList : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'department',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: department_depId,
                    ValueListProperty: 'depId'
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'departmentName'
                }
            ]
        },

        Common.ValueListWithFixedValues : true
    );

};
annotate service.person with {
        salary @Measures.ISOCurrency: 'INR';
};

annotate service.person with {
        Date_of_joining @UI.DateTimeStyle: #full;
};

annotate service.person with {

        personName @Common.Label: '{@i18n>personName}';
        age        @Common.Label: '{@i18n>age}';
};


annotate service.projects with @(

        UI.LineItem                  : [
                {
                        $Type: 'UI.DataField',
                        Label: 'Project Name',
                        Value: projectName
                },
                {
                        $Type: 'UI.DataField',
                        Label: 'Role',
                        Value: role
                },
                {
                        $Type: 'UI.DataField',
                        Label: 'Start Date',
                        Value: startDate
                },
                {
                        $Type: 'UI.DataField',
                        Label: 'End Date',
                        Value: endDate
                }
        ],

        UI.FieldGroup #ProjectDetails: {Data: [
                {
                        $Type: 'UI.DataField',
                        Value: projectName
                },
                {
                        $Type: 'UI.DataField',
                        Value: role
                },
                {
                        $Type: 'UI.DataField',
                        Value: startDate
                },
                {
                        $Type: 'UI.DataField',
                        Value: endDate
                }
        ]},

        UI.Facets                    : [{
                $Type : 'UI.ReferenceFacet',
                Label : 'Project Details',
                Target: '@UI.FieldGroup#ProjectDetails'
        }]


        

);
annotate service.person with{

    attachment
    @Core.ContentDisposition.Filename:fileName;
    


} ;

// annotate service.person with {
//     age @Common.FieldControl : #ReadOnly;
// };






