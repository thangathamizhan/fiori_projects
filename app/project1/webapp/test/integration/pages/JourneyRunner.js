sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/personList",
	"project1/test/integration/pages/personObjectPage"
], function (JourneyRunner, personList, personObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onThepersonList: personList,
			onThepersonObjectPage: personObjectPage
        },
        async: true
    });

    return runner;
});

