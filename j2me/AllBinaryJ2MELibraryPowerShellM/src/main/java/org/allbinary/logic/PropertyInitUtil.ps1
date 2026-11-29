# Generated Code Do Not Modify
# package org.allbinary.logic

class PropertyInitUtil : JObject {
    static [object] $instance = $null

    static PropertyInitUtil() {
        [PropertyInitUtil]::instance = [PropertyInitUtil]::new().jinit_PropertyInitUtil_0()
    }

    [void] initFields_PropertyInitUtil() {
    }

    [object] jinit_PropertyInitUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PropertyInitUtil()
        return $this
    }
    static [object] getInstance_1($value) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil = [LogUtil]::getInstance_0()
        $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('PropertyInitUtil: ').appendint_1($value).toString_0(), $logUtil, $commonStrings.CONSTRUCTOR)
        return [PropertyInitUtil]::instance
        return $null
    }
}


