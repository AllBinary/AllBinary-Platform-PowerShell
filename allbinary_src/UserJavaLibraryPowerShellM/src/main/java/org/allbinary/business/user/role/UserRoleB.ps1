# Generated Code Do Not Modify
# package org.allbinary.business.user.role

class UserRoleB : UserRole {
    static [object] $roleVector = $null

    static UserRoleB() {
        [UserRoleB]::roleVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_UserRoleB() {
    }
    [object] jinit_UserRoleB_2($aBasicUserRole, $aUserFactoryInterface) {
        $this.jinit_UserRole_2($aBasicUserRole, $aUserFactoryInterface)
        $this.initFields_UserRoleB()
        [UserRoleB]::roleVector.add_1($this)
        return $this
    }
    static [object] getRole_1($role) {
        [UserRoleFactory]::getInstance_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($role))) {
            $roleVector_l = [UserRoleB]::getAll_0()
            $size = $roleVector_l.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $userRole = $roleVector_l.get_1($index)
                if (($role.compareTo_1($userRole.toString_0()) -eq 0)) {
                    return $userRole
                }
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unable to get role - Unknown Role = ' + $role)))
        return $null
    }
    static [object] getAll_0() {
        [UserRoleFactory]::getInstance_0()
        return [UserRoleB]::roleVector
        return $null
    }
}


