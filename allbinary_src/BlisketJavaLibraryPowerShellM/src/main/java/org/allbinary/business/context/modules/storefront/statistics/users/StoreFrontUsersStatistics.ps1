# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatistics : JObject {
    static [string] $jinterfaces = ' StoreFrontUsersStatisticsInterface '
    [object] $totalNumberOfUsers = $null
    [object] $totalUsersByRoleHashMap = $null

    [void] initFields_StoreFrontUsersStatistics() {
    }
    [object] jinit_StoreFrontUsersStatistics_1($storeFrontInterface) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontUsersStatistics()
        $this.totalUsersByRoleHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $userEntityInterface = [UserEntityFactory]::getInstance_0()
        $userVector = $userEntityInterface.getCustomers_0()
        $this.totalNumberOfUsers = $userVector.size_0()
        $size = $userVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userInterface = $userVector.get_1($index)
            $nextUserRole = $userInterface.getRole_0()
            $currentNumberOfUsersForRole = $this.getNewTotal_1($nextUserRole)
            $this.totalUsersByRoleHashMap.put_2($nextUserRole, $currentNumberOfUsersForRole)
        }
        return $this
    }
    [object] getNewTotal_1($userRole) {
        $numberOfUsersForRoleLong = $this.totalUsersByRoleHashMap.get_1($userRole)
        if (([JR]::isNull($numberOfUsersForRoleLong))) {
            $numberOfUsersForRoleLong = 0
        }
        return [JR]::i64($numberOfUsersForRoleLong.longValue_0() + 1L)
        return $null
    }
    [object] getNumberOfUsers_0() {
        return $this.totalNumberOfUsers
        return $null
    }
    [object] getNumberOfUsersByRole_1($role) {
        $totalForRole = $this.totalUsersByRoleHashMap.get_1($role)
        return $totalForRole
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([StoreFrontUsersStatisticsData]::getInstance_0().NUMBEROFUSERS, $this.getNumberOfUsers_0().toString_0())
        $setOfUserRoles = $this.totalUsersByRoleHashMap.keySet_0()
        $nextUserRole = $null
        $userRoleArray = $setOfUserRoles.toArray_0()
        $size = $userRoleArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextUserRole = $userRoleArray[$index]
            $totalForRole = $this.totalUsersByRoleHashMap.get_1($nextUserRole)
            $hashMap.put_2($nextUserRole.toString_0(), $totalForRole.toString_0())
        }
        return $hashMap
        return $null
    }
    [object] toVector_0() {
        return $null
        return $null
    }
    [object] getKey_0() {
        return $null
        return $null
    }
}


