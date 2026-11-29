# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class BasicUserRole : JObject {
    static [string] $jinterfaces = ' Serializable '
    [object] $m_int_RoleId = 0
    [object] $role = $null
    [object] $displayValue = $null
    [object] $sessionTimeout = 0L
    [object] $sessionInactivityTimeout = 0L

    [void] initFields_BasicUserRole() {
    }
    [object] jinit_BasicUserRole_4($aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout) {
        $this.jinit_BasicUserRole_5($aRole, $aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout)
        return $this
    }
    [object] jinit_BasicUserRole_5($aRole, $aDisplayValue, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout) {
        $this.jinit_JObject_0()
        $this.initFields_BasicUserRole()
        $this.m_int_RoleId = $a_int_RoleId
        $this.role = $aRole
        $this.displayValue = $aDisplayValue
        $this.sessionTimeout = $aSessionTimeout
        $this.sessionInactivityTimeout = $aSessionInactivityTimeout
        [BasicUserRoles]::getInstance_0().roleVector.add_1($this)
        return $this
    }
    [object] getRoleId_0() {
        return $this.m_int_RoleId
        return $null
    }
    [object] getRole_0() {
        return $this.role
        return $null
    }
    [object] getSessionTimeout_0() {
        return $this.sessionTimeout
        return $null
    }
    [object] getSessionInactivityTimeout_0() {
        return $this.sessionInactivityTimeout
        return $null
    }
    [object] equals_1($basicUserRole) {
        if (($this.getRoleId_0() -eq $basicUserRole.getRoleId_0())) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        return $this.getRole_0()
        return $null
    }
}


