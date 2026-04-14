//namespace Testxsuaa.db;

using {
    cuid,
    managed
} from '@sap/cds/common';

extend managed with {
    isdel : Boolean default false
};

context Testxsuaa.db{
entity SalesOrder : cuid, managed {
    key ID        : UUID;
        orderNo   : String(100);
        salesDate : Date;
        location  : String(100);
        items     : Composition of many SalesOrderItem
                        on items.so = $self;

}

entity SalesOrderItem : cuid, managed {
    key ID          : UUID;
        orderNoItem : String(100);
        itemName    : String(100);
        so          : Association to SalesOrder;
}

}

@cds.persistence.exists 
@cds.persistence.calcview 
Entity CV_SALESORDER {
key     ID: String(36)  @title: 'ID: ID' ; 
        CREATEDAT: Timestamp  @title: 'CREATEDAT: CREATEDAT' ; 
key     CREATEDBY: String(255)  @title: 'CREATEDBY: CREATEDBY' ; 
key     ORDERNO: String(100)  @title: 'ORDERNO: ORDERNO' ; 
key     SALESDATE: Date  @title: 'SALESDATE: SALESDATE' ; 
key     LOCATION: String(100)  @title: 'LOCATION: LOCATION' ; 
key     ORDERNOITEM: String(100)  @title: 'ORDERNOITEM: ORDERNOITEM' ; 
key     ITEMNAME: String(100)  @title: 'ITEMNAME: ITEMNAME' ; 
        CC_1: Integer  @title: 'CC_1: CC_1' ; 
}
