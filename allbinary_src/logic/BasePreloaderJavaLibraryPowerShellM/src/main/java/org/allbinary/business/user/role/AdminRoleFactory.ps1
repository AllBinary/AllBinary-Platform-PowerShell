# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class AdminRoleFactory : JObject {
    [object] $adminRoles = $null
    [object] $storeAdminRoles = $null
    [object] $storeManagementRoles = $null
    [object] $productManagementRoles = $null
    [object] $reviewManagementRoles = $null
    [object] $customerManagementRoles = $null
    [object] $workflowManagementRoles = $null
    [object] $orderManagementRoles = $null
    [object] $adjusterManagementRoles = $null
    [object] $shippingManagementRoles = $null
    [object] $webManagementRoles = $null
    static [object] $instance = $null

    static AdminRoleFactory() {
        [AdminRoleFactory]::instance = [AdminRoleFactory]::new().jinit_AdminRoleFactory_0()
    }

    [void] initFields_AdminRoleFactory() {
        $this.adminRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.storeAdminRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.storeManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.productManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.reviewManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.customerManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.workflowManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.orderManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.adjusterManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.shippingManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.webManagementRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [AdminRoleFactory]::instance
        return $null
    }
    [object] jinit_AdminRoleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdminRoleFactory()
        $basicUserRoleFactory = [BasicUserRoleFactory]::getInstance_0()
        $this.adminRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.storeAdminRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.storeAdminRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.CUSTOMERMANAGER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.ADJUSTER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.PRODUCTMANAGER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.REVIEWER)
        $this.storeManagementRoles.add_1($basicUserRoleFactory.SHIPPING)
        $this.productManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.productManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.productManagementRoles.add_1($basicUserRoleFactory.PRODUCTMANAGER)
        $this.reviewManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.reviewManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.reviewManagementRoles.add_1($basicUserRoleFactory.REVIEWER)
        $this.customerManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.customerManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.customerManagementRoles.add_1($basicUserRoleFactory.CUSTOMERMANAGER)
        $this.workflowManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.workflowManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.workflowManagementRoles.add_1($basicUserRoleFactory.WORKFLOWEDITOR)
        $this.orderManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.orderManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.adjusterManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.adjusterManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.adjusterManagementRoles.add_1($basicUserRoleFactory.ADJUSTER)
        $this.shippingManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.shippingManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.shippingManagementRoles.add_1($basicUserRoleFactory.SHIPPING)
        $this.webManagementRoles.add_1($basicUserRoleFactory.ADMINISTRATOR)
        $this.webManagementRoles.add_1($basicUserRoleFactory.STOREMANAGER)
        $this.webManagementRoles.add_1($basicUserRoleFactory.WEBMANAGER)
        $this.webManagementRoles.add_1($basicUserRoleFactory.WORKFLOWEDITOR)
        $this.webManagementRoles.add_1($basicUserRoleFactory.VIEWEDITOR)
        return $this
    }
    [object] getProductManagementRoles_0() {
        return $this.productManagementRoles
        return $null
    }
    [object] getAdminRoles_0() {
        return $this.adminRoles
        return $null
    }
    [object] getStoreAdminRoles_0() {
        return $this.storeAdminRoles
        return $null
    }
    [object] getStoreManagementRoles_0() {
        return $this.storeManagementRoles
        return $null
    }
    [object] getReviewManagementRoles_0() {
        return $this.reviewManagementRoles
        return $null
    }
    [object] getCustomerManagementRoles_0() {
        return $this.customerManagementRoles
        return $null
    }
    [object] getWorkflowManagementRoles_0() {
        return $this.workflowManagementRoles
        return $null
    }
    [object] getWebManagementRoles_0() {
        return $this.webManagementRoles
        return $null
    }
    [object] getShippingManagementRoles_0() {
        return $this.shippingManagementRoles
        return $null
    }
    [object] getAdjusterManagementRoles_0() {
        return $this.adjusterManagementRoles
        return $null
    }
    [object] getOrderManagementRoles_0() {
        return $this.orderManagementRoles
        return $null
    }
}


