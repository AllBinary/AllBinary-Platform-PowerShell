# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class StoreRoleFactory : JObject {
    [object] $roles = $null
    [object] $subscriberRoles = $null
    [object] $wholesaleRoles = $null
    static [object] $instance = $null

    static StoreRoleFactory() {
        [StoreRoleFactory]::instance = [StoreRoleFactory]::new().jinit_StoreRoleFactory_0()
    }

    [void] initFields_StoreRoleFactory() {
        $this.roles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.subscriberRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.wholesaleRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [StoreRoleFactory]::instance
        return $null
    }
    [object] jinit_StoreRoleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreRoleFactory()
        $basicUserRoleFactory = [BasicUserRoleFactory]::getInstance_0()
        $this.roles.add_1($basicUserRoleFactory.CUSTOMER)
        $this.roles.add_1($basicUserRoleFactory.SUBSCRIBERCUSTOMER)
        $this.roles.add_1($basicUserRoleFactory.WHOLESALECUSTOMER)
        $this.subscriberRoles.add_1($basicUserRoleFactory.SUBSCRIBERCUSTOMER)
        $this.wholesaleRoles.add_1($basicUserRoleFactory.WHOLESALECUSTOMER)
        return $this
    }
    [object] getRoles_0() {
        return $this.roles
        return $null
    }
    [object] getSubscriberRoles_0() {
        return $this.subscriberRoles
        return $null
    }
    [object] getWholesaleRoles_0() {
        return $this.wholesaleRoles
        return $null
    }
}


