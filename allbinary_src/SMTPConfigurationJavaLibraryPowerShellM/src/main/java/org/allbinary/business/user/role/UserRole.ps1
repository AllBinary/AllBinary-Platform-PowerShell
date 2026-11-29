# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class UserRole : JObject {
    static [string] $jinterfaces = ' Serializable '
    [object] $basicUserRole = $null
    [object] $userFactoryInterface = $null

    [void] initFields_UserRole() {
    }
    [object] jinit_UserRole_2($aBasicUserRole, $aUserFactoryInterface) {
        $this.jinit_JObject_0()
        $this.initFields_UserRole()
        $this.basicUserRole = $aBasicUserRole
        $this.userFactoryInterface = $aUserFactoryInterface
        return $this
    }
    [object] toString_0() {
        return $this.basicUserRole.toString_0()
        return $null
    }
    [object] getBasicUserRole_0() {
        return $this.basicUserRole
        return $null
    }
    [object] getUserFactory_0() {
        return $this.userFactoryInterface
        return $null
    }
    [object] getSessionTimeout_0() {
        return $this.basicUserRole.getSessionTimeout_0()
        return $null
    }
    [object] getSessionInactivityTimeout_0() {
        return $this.basicUserRole.getSessionInactivityTimeout_0()
        return $null
    }
}


