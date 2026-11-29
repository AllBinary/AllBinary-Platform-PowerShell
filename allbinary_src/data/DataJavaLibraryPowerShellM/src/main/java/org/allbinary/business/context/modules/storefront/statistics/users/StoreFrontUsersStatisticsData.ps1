# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatisticsData : JObject {
    [object] $NAME = $null
    [object] $NUMBEROFUSERS = $null
    static [object] $instance = $null

    static StoreFrontUsersStatisticsData() {
        [StoreFrontUsersStatisticsData]::instance = [StoreFrontUsersStatisticsData]::new().jinit_StoreFrontUsersStatisticsData_0()
    }

    [void] initFields_StoreFrontUsersStatisticsData() {
        $this.NAME = 'STOREFRONT_USERS_STATISTICS_NAME'
        $this.NUMBEROFUSERS = 'STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS'
    }
    [object] jinit_StoreFrontUsersStatisticsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontUsersStatisticsData()
        return $this
    }
    static [object] getInstance_0() {
        return [StoreFrontUsersStatisticsData]::instance
        return $null
    }
}


