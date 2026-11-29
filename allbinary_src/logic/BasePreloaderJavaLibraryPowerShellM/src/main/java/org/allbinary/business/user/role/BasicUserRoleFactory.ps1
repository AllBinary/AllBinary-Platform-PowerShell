# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class BasicUserRoleFactory : JObject {
    [object] $INACTIVITYTIMEOUT = 0L
    [object] $CUSTOMERTIMEOUT = 0L
    [object] $CUSTOMERMAXSESSIONTIME = 0L
    [object] $MAXSESSIONTIME = 0L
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

    static BasicUserRoleFactory() {
        [BasicUserRoleFactory]::instance = [BasicUserRoleFactory]::new().jinit_BasicUserRoleFactory_0()
    }

    [void] initFields_BasicUserRoleFactory() {
        $this.INACTIVITYTIMEOUT = 360000000L
        $this.CUSTOMERTIMEOUT = 360000000L
        $this.CUSTOMERMAXSESSIONTIME = 360000000L
        $this.MAXSESSIONTIME = 360000000L
        $this.INSTALLER = [BasicUserRole]::new().jinit_BasicUserRole_4('Installer', 16, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.ADMINISTRATOR = [BasicUserRole]::new().jinit_BasicUserRole_4('Administrator', 0, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.CUSTOMER = [BasicUserRole]::new().jinit_BasicUserRole_5('CustomerUser', 'Customer User', 1, $this.CUSTOMERTIMEOUT, $this.CUSTOMERMAXSESSIONTIME)
        $this.SUBSCRIBERCUSTOMER = [BasicUserRole]::new().jinit_BasicUserRole_5('SubscriberUser', 'Subscriber User', 2, $this.CUSTOMERTIMEOUT, $this.CUSTOMERMAXSESSIONTIME)
        $this.WHOLESALECUSTOMER = [BasicUserRole]::new().jinit_BasicUserRole_5('WholesaleUser', 'Wholesale User', 3, $this.CUSTOMERTIMEOUT, $this.CUSTOMERMAXSESSIONTIME)
        $this.STOREMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('StoreManager', 'Store Manager', 4, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.PRODUCTMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('ProductManager', 'Product Manager', 5, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.CUSTOMERMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('UserManager', 'User Manager', 6, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.PAYMENTMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('PaymentManager', 'Payment Manager', 7, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.ORDERMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('OrderManager', 'Order Manager', 8, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.WEBMANAGER = [BasicUserRole]::new().jinit_BasicUserRole_5('WebManager', 'Web Manager', 9, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.REVIEWER = [BasicUserRole]::new().jinit_BasicUserRole_4('Reviewer', 10, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.SHIPPING = [BasicUserRole]::new().jinit_BasicUserRole_4('Shipping', 11, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.ADJUSTER = [BasicUserRole]::new().jinit_BasicUserRole_4('Adjuster', 12, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.WORKFLOWEDITOR = [BasicUserRole]::new().jinit_BasicUserRole_5('WorkFlowEditor', 'WorkFlow Editor', 13, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.WIZARD = [BasicUserRole]::new().jinit_BasicUserRole_5('WizardUser', 'Wizard User', 14, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
        $this.VIEWEDITOR = [BasicUserRole]::new().jinit_BasicUserRole_5('ViewEditor', 'View Editor', 15, $this.MAXSESSIONTIME, $this.INACTIVITYTIMEOUT)
    }

    [object] jinit_BasicUserRoleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicUserRoleFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicUserRoleFactory]::instance
        return $null
    }
}


