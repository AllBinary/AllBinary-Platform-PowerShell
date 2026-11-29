# Generated Code Do Not Modify
# package org.allbinary.data.tables

class TableDataFactory : JObject {
    [object] $INTEGER_MAX_VALUE_STRING = $null
    [object] $ZERO_STRING = $null
    static [object] $instance = $null

    static TableDataFactory() {
        [TableDataFactory]::instance = [TableDataFactory]::new().jinit_TableDataFactory_0()
    }

    [void] initFields_TableDataFactory() {
        $this.INTEGER_MAX_VALUE_STRING = [JInteger]::toString_1([JInteger]::MAX_VALUE)
        $this.ZERO_STRING = [CommonPhoneStrings]::getInstance_0().ZERO
    }

    [object] jinit_TableDataFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TableDataFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TableDataFactory]::instance
        return $null
    }
}


