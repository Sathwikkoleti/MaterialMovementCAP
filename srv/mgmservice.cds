using { sat } from '../db/schema';

service MyService {
    @Capabilities : { Insertable:true,Deletable:true,Updatable:true }
    @odata.draft.enabled

    entity GoodsMovements as projection on sat.GoodsMovements;
    

    @UI.HeaderInfo : {
        TypeName: 'Material',
        TypeNamePlural: 'Materials',
        Title: {value: MaterialID}
    }

    @UI.LineItem : [
        {Value: MaterialID,Label: 'Material ID'},
        {Value: to_gm.MovementType, Label: 'Movement mode'}
    ]
    @UI.Identification: [
        {Value: MaterialID,Label: 'Material Id'},
        {Value: MaterialCode,Label: 'Material Code'},
        {Value: MaterialDesc,Label: 'Material Description'},
        {Value: UOM,Label: 'Uom'},
        {Value: MaterialType,Label: '{i18n>MaterialType}'},
        {Value: MaterialID,Label: 'Material Id'},
        {Value: StorageLocation,Label: 'Location'},
        {Value: Status,Label: '{i18n>Status}'},


        {Value: to_gm.MovementID,Label: 'Movement Id'},
        {Value: to_gm.MovementType,Label: 'Movement Type'},
        {Value: to_gm.Plant,Label: '{i18n>Plant}'},
        {Value: to_gm.RefDocType,Label: 'Reference Document'},
        {Value: to_gm.Remarks,Label: '{i18n>Remarks}'},
        {Value: to_gm.UserID,Label: 'User Id'},
    ]
    @UI.Facets: [
        {$Type: 'UI.ReferenceFacet', Label:'Local',Target: '@UI.Identification'}
    ]
    @UI.SelectionFields  : [
        MaterialID, to_gm.MovementID, to_gm.Plant
    ]

    entity Material as projection on sat.Material;

}
