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
            $jcaughtN66467 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66467, [Exception])) {
                $e = $jcaughtN66467
            [PreLogUtil]::putOE_4([CommonStrings]::getInstance_0().EXCEPTION, $anyType, 'log', $e)
            } else {
                throw $jcaughtN66467
            }
        }
    }
}


