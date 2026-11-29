# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts

class BasicStoreFrontsEntity : InitSql {
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_BasicStoreFrontsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'storefronts'
    }
    [object] jinit_BasicStoreFrontsEntity_0() {
        $this.jinit_InitSql_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_BasicStoreFrontsEntity()
        $this.setTable_1($this.tableName)
        return $this
    }
    [object] getStoreFrontInterface_1($name) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $name)
        $storeHashMap = ([InitSql]$this).getRow_1($keysAndValues)
        if (([JR]::isNull($storeHashMap))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such Store: ' + $name)))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
            $this.logUtil.putF_3(('StoreFront: ' + $storeHashMap.toString_0()), $this, 'getStore()')
        }
        return [BasicStoreFront]::new().jinit_BasicStoreFront_1($storeHashMap)
        return $null
    }
}


