# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogUtil : JObject {
    [object] $MESSAGE = $null
    [object] $isFirstException = $false
    [object] $timeDelayHelper = $null
    [object] $abeClientInformation = $null
    [object] $stringBuffer = $null
    static [object] $instance = $null

    static LogUtil() {
        [LogUtil]::instance = [LogUtil]::new().jinit_LogUtil_0()
    }

    [void] initFields_LogUtil() {
        $this.MESSAGE = 'message'
        $this.isFirstException = $true
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(200000)
        $this.stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
    }
    static [object] getInstance_0() {
        return [LogUtil]::instance
        return $null
    }
    [object] jinit_LogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogUtil()
        return $this
    }
    [void] putL_1($log) {
        if (([JR]::isNull($log))) {
            return
        }
        $specialMessage = $log.getSpecialMessage_0()
        $anyType = $log.getObject_0()
        $functionName = $log.getFunctionName_0()
        $exception = $log.getThrowable_0()
        $this.put_4($specialMessage, $anyType, $functionName, $exception)
    }
    [void] putF_3($specialMessage, $anyType, $functionName) {
    }
    [void] putFS_3($specialMessage, $className, $functionName) {
    }
    [void] put_4($specialMessage, $anyType, $functionName, $exception) {
        if ((-not [JR]::isNull($exception))) {
            if (([JR]::getClass($exception).getName_0().compareTo_1([XmlRpcException].getName_0()) -eq 0)) {
                return
            }
            if (([JR]::getClass($exception).getName_0().compareTo_1([IOException].getName_0()) -eq 0)) {
                return
            }
            if (($this.isFirstException -or $this.timeDelayHelper.isTimeTNT_0())) {
                $className = [CommonStrings]::getInstance_0().EMPTY
                $this.isFirstException = $false
                if (((-not [JR]::isNull($anyType)) -and (-not [JR]::isNull([JR]::getClass($anyType).getName_0())))) {
                    $className = [JString]::newString_1([JR]::getClass($anyType).getName_0())
                }
                $message_l = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
                try {
                    [JSystem]::out.println_1('Eeeek')
                    if (([JR]::isNull($this.abeClientInformation))) {
                        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
                    }
                    $hashtable = $this.abeClientInformation.toHashtable_0()
                    $this.stringBuffer.delete_2(0, $this.stringBuffer.length_0())
                    $this.stringBuffer.append_1($message_l)
                    $this.stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
                    $this.stringBuffer.append_1([SpecialMessageUtil]::getInstance_0().get_0())
                    $hashtable.put_2($this.MESSAGE, $this.stringBuffer.toString_0())
                    [XmlRpcRemoteLogClient]::new().jinit_XmlRpcRemoteLogClient_1($this.abeClientInformation).get_1($hashtable)
                } catch {
                    $jcaughtN70947 = [JR]::caught($_)
                    if ($true) {
                        $e = $jcaughtN70947
                    [JSystem]::out.println_1('Exception')
                    $e.printStackTrace_0()
                    } else {
                        throw $jcaughtN70947
                    }
                }
            }
        }
    }
}


