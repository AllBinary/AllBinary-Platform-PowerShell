# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class PreLogUtil : JObject {
    static [object] $LOG_SUCCESS = 'org.allbinary: '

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
        $className = [CommonStrings]::getInstance_0().EMPTY
        if ((-not [JR]::isNull([JR]::getClass($anyType).getName_0()))) {
            $className = [JString]::newString_1([JR]::getClass($anyType).getName_0())
        }
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [JSystem]::out.print_1([PreLogUtil]::LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
    static [void] putS_3($specialMessage, $className, $functionName) {
        [PreLogUtil]::putSE_4($specialMessage, $className, $functionName, [NullUtil]::getInstance_0().NULL_OBJECT)
    }
    static [void] putSE_4($specialMessage, $className, $functionName, $exception) {
        $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
        [JSystem]::out.print_1([PreLogUtil]::LOG_SUCCESS)
        [JSystem]::out.println_1($message)
    }
    static [object] getClassName_1($anyType) {
        return [JR]::getClass($anyType).getName_0()
        return $null
    }
}


