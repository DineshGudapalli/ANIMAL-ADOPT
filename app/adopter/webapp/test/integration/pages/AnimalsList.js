sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'sap.capire.adopter',
            componentId: 'AnimalsList',
            contextPath: '/Animals'
        },
        CustomPageDefinitions
    );
});