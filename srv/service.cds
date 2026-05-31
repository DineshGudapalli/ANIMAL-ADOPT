using {sap.capire.animal as my} from '../db/Schema';

service AdopterService {
    // adopter Input is used to capture the input data for creating or updating an adopter. It includes validation rules for email and phone number formats, as well as mandatory fields.
    type adopterInput : {
        name               : String @Core.Immutable;
        email              : String @assert.format: '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
        phone              : String @assert.format: '^\d{10}$';
        address            : String @mandatory;
        applicationSummary : String(50);
        update             : Boolean;
    };

    entity Animals @(restrict: [
        {
            grant: ['READ'],
            to   : 'Adopter'
        },
        {
            grant: ['*'],
            to   : 'Admin'
        }
    ])                          as projection on my.Animals
        actions {
            @Common.DefaultValuesFunction: 'AdopterService.getDefaults'
            @Common.sideEffects          : {TargetEntities: ['currentRow']}
            action   Adopt @(
                restrict: ['CREATE'],
                to      : 'Adopter'
            )(currentRow: $self,
              name: adopterInput:name @UI.ParameterDefaultValue: currentRow.displayName,
              phone: adopterInput:phone,
              email: adopterInput:email,
              address: adopterInput:address,
              update: adopterInput:update,
              applicationSummary: adopterInput:applicationSummary, );
            function getDefaults @(
                restrict: ['READ'],
                to      : 'Adopter'
            )() returns adopterInput;
        };

    entity Adopters             as projection on my.Adopters;

    entity AdoptionApplications as
        select from my.AdoptionApplications
        where
            createdBy = $user.id;
}

annotate AdopterService with @(requires: 'Adopter');

service AdminService {

    entity AdoptionApplications as projection on my.AdoptionApplications;
    entity Animals              as projection on my.Animals;
}

annotate AdminService.AdoptionApplications with @odata.draft.enabled;
annotate AdminService with @(requires: 'Admin');
