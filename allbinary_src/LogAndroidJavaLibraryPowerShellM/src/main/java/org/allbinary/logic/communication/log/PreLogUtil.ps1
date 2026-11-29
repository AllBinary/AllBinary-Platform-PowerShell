# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class PreLogUtil : JObject {
    static [object] $LABEL = 'org.allbinary'

    [void] initFields_PreLogUtil() {
    }
    [object] jinit_PreLogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PreLogUtil()
        return $this
    }
    static [void] put_3($specialMessage, $anyType, $functionName) {
        [PreLogUtil]::putOE_4($specialMessage, $anyType, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    static [void] putOE_4($specialMessage, $anyType, $functionName, $exception) {
        $className = [PreLogUtil]::LABEL
        $actualClassName = [JR]::getClass($anyType).getName_0()
        if ((-not [JR]::isNull($actualClassName))) {
            $className = $actualClassName
        }
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [android]::util.Log.i_2([PreLogUtil]::LABEL, $message)
    }
    static [void] putS_3($specialMessage, $className, $functionName) {
        [PreLogUtil]::putSE_4($specialMessage, $className, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    static [void] putSE_4($specialMessage, $className, $functionName, $exception) {
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [android]::util.Log.i_2($className, $message)
    }
}


