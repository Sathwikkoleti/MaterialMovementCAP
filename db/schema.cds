namespace sat;

entity Material {
    key MaterialID: Integer;
        MaterialCode: String;
        MaterialDesc: String;
        UOM: String;
        MaterialType: String;
        StorageLocation: String;
        Status: String;

        to_gm: Association to many GoodsMovements on to_gm.MaterialID = MaterialID
}

entity GoodsMovements {
    key MovementID: Integer;
    MaterialID: Integer;
    MovementType: String;
    Plant: String;
    RefDocType: String;
    UserID: String;
    Remarks: String
}