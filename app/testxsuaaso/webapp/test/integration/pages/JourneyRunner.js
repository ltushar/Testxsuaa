sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"testxsuaaso/test/integration/pages/SalesOrderList",
	"testxsuaaso/test/integration/pages/SalesOrderObjectPage",
	"testxsuaaso/test/integration/pages/SalesOrderItemObjectPage"
], function (JourneyRunner, SalesOrderList, SalesOrderObjectPage, SalesOrderItemObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('testxsuaaso') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderList: SalesOrderList,
			onTheSalesOrderObjectPage: SalesOrderObjectPage,
			onTheSalesOrderItemObjectPage: SalesOrderItemObjectPage
        },
        async: true
    });

    return runner;
});

