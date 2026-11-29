# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class WorkFlowWrapper : JObject {
    static [string] $jinterfaces = ' WorkFlowInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $anyType = $null

    [void] initFields_WorkFlowWrapper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_WorkFlowWrapper_1($anyType_l) {
        $this.jinit_JObject_0()
        $this.initFields_WorkFlowWrapper()
        $this.anyType = $anyType_l
        return $this
    }
    [object] getWorkFlowObject_0() {
        return $this.anyType
        return $null
    }
    [object] getName_0() {
        try {
            $helperClass = [JR]::getClass($this.anyType)
            $method = $helperClass.getMethod_2('getName', $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result
        } catch {
            $jcaughtN69474 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69474, [Exception])) {
                $e = $jcaughtN69474
            $error_ = 'Reflection Exception'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getName()', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
            } else {
                throw $jcaughtN69474
            }
        }
        return $null
    }
    [object] getStoreName_0() {
        try {
            $helperClass = [JR]::getClass($this.anyType)
            $method = $helperClass.getMethod_2('getStoreName', $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result
        } catch {
            $jcaughtN69920 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69920, [Exception])) {
                $e = $jcaughtN69920
            $error_ = 'Reflection Exception'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getStoreName()', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
            } else {
                throw $jcaughtN69920
            }
        }
        return $null
    }
    [object] process_0() {
        try {
            $helperClass = [JR]::getClass($this.anyType)
            $method = $helperClass.getMethod_2($this.commonStrings.PROCESS, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result
        } catch {
            $jcaughtN70366 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70366, [Exception])) {
                $e = $jcaughtN70366
            $error_ = 'Reflection Exception'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
            } else {
                throw $jcaughtN70366
            }
        }
        return $null
    }
}


