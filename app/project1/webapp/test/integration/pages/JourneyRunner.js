sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/GoodsMovementsList",
	"project1/test/integration/pages/GoodsMovementsObjectPage"
], function (JourneyRunner, GoodsMovementsList, GoodsMovementsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheGoodsMovementsList: GoodsMovementsList,
			onTheGoodsMovementsObjectPage: GoodsMovementsObjectPage
        },
        async: true
    });

    return runner;
});

