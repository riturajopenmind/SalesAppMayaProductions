sap.ui.define([
    "sap/ui/core/mvc/Controller",
    'sap/ui/model/json/JSONModel',
], (Controller,JSONModel) => {
    "use strict";

    return Controller.extend("salesapp.controller.View1", {
        onInit() {
            this.oModel = new JSONModel();
            this.oModel.loadData(sap.ui.require.toUrl("salesapp/model/model.json"));
            this.getView().setModel(this.oModel);

        },
        onItemSelect: function (oEvent) {
            var item = oEvent.getParameter('item');
            this.byId("pageContainer").to(this.getView().createId(item.getKey()));
        },

        onMenuButtonPress: function () {
            var toolPage = this.byId("toolPage");

            toolPage.setSideExpanded(!toolPage.getSideExpanded());
        }

    });
});