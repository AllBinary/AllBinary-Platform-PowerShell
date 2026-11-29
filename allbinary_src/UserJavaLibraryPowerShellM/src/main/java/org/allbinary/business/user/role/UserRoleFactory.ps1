# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class UserRoleFactory : JObject {
    [object] $basicUserRoleFactory = $null
    [object] $INSTALLER = $null
    [object] $ADMINISTRATOR = $null
    [object] $CUSTOMER = $null
    [object] $SUBSCRIBERCUSTOMER = $null
    [object] $WHOLESALECUSTOMER = $null
    [object] $STOREMANAGER = $null
    [object] $PRODUCTMANAGER = $null
    [object] $CUSTOMERMANAGER = $null
    [object] $PAYMENTMANAGER = $null
    [object] $ORDERMANAGER = $null
    [object] $WEBMANAGER = $null
    [object] $REVIEWER = $null
    [object] $SHIPPING = $null
    [object] $ADJUSTER = $null
    [object] $WORKFLOWEDITOR = $null
    [object] $WIZARD = $null
    [object] $VIEWEDITOR = $null
    static [object] $instance = $null

    static UserRoleFactory() {
        [UserRoleFactory]::instance = [UserRoleFactory]::new().jinit_UserRoleFactory_0()
    }

    [void] initFields_UserRoleFactory() {
        $this.basicUserRoleFactory = [BasicUserRoleFactory]::getInstance_0()
        $this.INSTALLER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.INSTALLER, $null)
        $this.ADMINISTRATOR = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.ADMINISTRATOR, [AdminUserFactory]::new().jinit_AdminUserFactory_0())
        $this.CUSTOMER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.CUSTOMER, [UserFactory]::new().jinit_UserFactory_0())
        $this.SUBSCRIBERCUSTOMER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.SUBSCRIBERCUSTOMER, [SubscriberUserFactory]::new().jinit_SubscriberUserFactory_0())
        $this.WHOLESALECUSTOMER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.WHOLESALECUSTOMER, [WholesaleUserFactory]::new().jinit_WholesaleUserFactory_0())
        $this.STOREMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.STOREMANAGER, [StoreAdminUserFactory]::new().jinit_StoreAdminUserFactory_0())
        $this.PRODUCTMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.PRODUCTMANAGER, [ProductStoreAdminUserFactory]::new().jinit_ProductStoreAdminUserFactory_0())
        $this.CUSTOMERMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.CUSTOMERMANAGER, [CustomerStoreAdminUserFactory]::new().jinit_CustomerStoreAdminUserFactory_0())
        $this.PAYMENTMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.PAYMENTMANAGER, [PaymentStoreAdminUserFactory]::new().jinit_PaymentStoreAdminUserFactory_0())
        $this.ORDERMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.ORDERMANAGER, [OrderStoreAdminUserFactory]::new().jinit_OrderStoreAdminUserFactory_0())
        $this.WEBMANAGER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.WEBMANAGER, [WebStoreAdminUserFactory]::new().jinit_WebStoreAdminUserFactory_0())
        $this.REVIEWER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.REVIEWER, [ReviewOrderStoreAdminUserFactory]::new().jinit_ReviewOrderStoreAdminUserFactory_0())
        $this.SHIPPING = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.SHIPPING, [ShipOrderStoreAdminUserFactory]::new().jinit_ShipOrderStoreAdminUserFactory_0())
        $this.ADJUSTER = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.ADJUSTER, [AdjustOrderStoreAdminUserFactory]::new().jinit_AdjustOrderStoreAdminUserFactory_0())
        $this.WORKFLOWEDITOR = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.WORKFLOWEDITOR, [WorkflowEditorWebStoreAdminUserFactory]::new().jinit_WorkflowEditorWebStoreAdminUserFactory_0())
        $this.WIZARD = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.WIZARD, [WizardWebStoreAdminUserFactory]::new().jinit_WizardWebStoreAdminUserFactory_0())
        $this.VIEWEDITOR = [UserRoleB]::new().jinit_UserRoleB_2($this.basicUserRoleFactory.VIEWEDITOR, [ViewEditorWebStoreAdminUserFactory]::new().jinit_ViewEditorWebStoreAdminUserFactory_0())
    }

    [object] jinit_UserRoleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserRoleFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [UserRoleFactory]::instance
        return $null
    }
}


