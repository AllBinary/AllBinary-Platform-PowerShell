# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate

class ValidatorBase : JObject {
    static [string] $jinterfaces = ' ValidatorBaseInterface '
    static [object] $instance = $null

    static ValidatorBase() {
        [ValidatorBase]::instance = [ValidatorBase]::new().jinit_ValidatorBase_0()
    }

    [void] initFields_ValidatorBase() {
    }
    static [object] getInstance_0() {
        return [ValidatorBase]::instance
        return $null
    }
    [object] jinit_ValidatorBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_ValidatorBase()
        return $this
    }
    [object] isValid_0() {
        return [BooleanFactory]::getInstance_0().TRUE
        return $null
    }
    [object] validationInfo_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] toHashtable_0() {
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
    [object] toList_0() {
        return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        return $null
    }
}


