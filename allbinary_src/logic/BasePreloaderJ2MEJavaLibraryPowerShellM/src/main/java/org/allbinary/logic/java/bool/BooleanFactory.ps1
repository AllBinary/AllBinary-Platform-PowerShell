# Generated Code Do Not Modify
# package org.allbinary.logic.java.bool

class BooleanFactory : JObject {
    [object] $TRUE = $null
    [object] $FALSE = $null
    [object] $TRUE_STRING = $null
    [object] $FALSE_STRING = $null
    [object] $YES = $null
    [object] $NO = $null
    static [object] $instance = $null

    static BooleanFactory() {
        [BooleanFactory]::instance = [BooleanFactory]::new().jinit_BooleanFactory_0()
    }

    [void] initFields_BooleanFactory() {
        $this.TRUE = $true
        $this.FALSE = $false
        $this.TRUE_STRING = $this.TRUE.toString_0()
        $this.FALSE_STRING = $this.FALSE.toString_0()
        $this.YES = 'yes'
        $this.NO = 'no'
    }

    [object] jinit_BooleanFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BooleanFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BooleanFactory]::instance
        return $null
    }
    [object] toStringb_1($bool) {
        if ($bool) {
            return $this.TRUE_STRING
        } else {
            return $this.FALSE_STRING
        }
        return $null
    }
}


