sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"sap/capire/adopter/test/integration/pages/AnimalsList",
	"sap/capire/adopter/test/integration/pages/AnimalsObjectPage"
], function (JourneyRunner, AnimalsList, AnimalsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('sap/capire/adopter') + '/test/flp.html#app-preview',
        pages: {
			onTheAnimalsList: AnimalsList,
			onTheAnimalsObjectPage: AnimalsObjectPage
        },
        async: true
    });

    return runner;
});

