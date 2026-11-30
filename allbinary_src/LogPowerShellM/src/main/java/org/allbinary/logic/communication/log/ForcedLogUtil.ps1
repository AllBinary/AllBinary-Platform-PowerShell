# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class ForcedLogUtil : JObject {

    [void] initFields_ForcedLogUtil() {
    }

    [object] jinit_ForcedLogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ForcedLogUtil()
        return $this
    }
    static [void] log_2($message, $anyType) {
        try {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($message))
        } catch {
            $jcaughtN65996 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN65996, [Exception])) {
                $e = $jcaughtN65996
            [PreLogUtil]::putOE_4([CommonStrings]::getInstance_0().EXCEPTION, $anyType, 'log', $e)
            } else {
                throw $jcaughtN65996
            }
        }
    }
}


