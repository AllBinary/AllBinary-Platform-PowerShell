# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class BasicUserRoles : JObject {
    [object] $roleVector = $null
    static [object] $instance = $null

    static BasicUserRoles() {
        [BasicUserRoles]::instance = [BasicUserRoles]::new().jinit_BasicUserRoles_0()
    }

    [void] initFields_BasicUserRoles() {
        $this.roleVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_BasicUserRoles_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicUserRoles()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicUserRoles]::instance
        return $null
    }
    [object] getRole_1($role) {
        $roleVector_l = $this.getAll_0()
        $size = $roleVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userRole = $roleVector_l.get_1($index)
            if (([JR]::eq($role.compareTo_1($userRole.toString_0()), 0))) {
                return $userRole
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to get role - Unknown Role'))
        return $null
    }
    [object] getAll_0() {
        return $this.roleVector
        return $null
    }
}


