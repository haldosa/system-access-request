sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"systemaccessrequests/test/integration/pages/AccessRequestsList.gen",
	"systemaccessrequests/test/integration/pages/AccessRequestsObjectPage.gen",
	"systemaccessrequests/test/integration/pages/ApprovalHistoryObjectPage.gen"
], function (JourneyRunner, AccessRequestsListGenerated, AccessRequestsObjectPageGenerated, ApprovalHistoryObjectPageGenerated) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('systemaccessrequests') + '/test/flp.html#app-preview',
        pages: {
			onTheAccessRequestsListGenerated: AccessRequestsListGenerated,
			onTheAccessRequestsObjectPageGenerated: AccessRequestsObjectPageGenerated,
			onTheApprovalHistoryObjectPageGenerated: ApprovalHistoryObjectPageGenerated
        },
        async: true
    });

    return runner;
});

