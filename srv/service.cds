using {Testxsuaa.db as my} from '../db/schema.cds';
using CV_SALESORDER from '../db/schema.cds';

service DocumentService {
    action getWorkSpaceInfo() returns String;

    @requires: 'SalesOrderView'
    @restrict: [{
        grant: ['READ','DELETE'],
        to   : 'SalesOrderView'
    }]
    entity SalesOrder     as projection on my.SalesOrder;

    entity SalesOrderItem as projection on my.SalesOrderItem;

    @readonly entity GetSalesOrder as projection on CV_SALESORDER;
}
