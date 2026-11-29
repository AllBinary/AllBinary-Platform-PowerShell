# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class StoreWorkFlowWrapper : WorkFlowWrapper {
    [object] $logUtil = $null

    [void] initFields_StoreWorkFlowWrapper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreWorkFlowWrapper_1($anyType) {
        $this.jinit_WorkFlowWrapper_1($anyType)
        $this.initFields_StoreWorkFlowWrapper()
        return $this
    }
    [object] getStoreName_0() {
        try {
            $helperClass = [JR]::getClass($this.getWorkFlowObject_0())
            $method = $helperClass.getMethod_2('getStoreName', $null)
            $result = $method.invoke_2($this.getWorkFlowObject_0(), $null)
            return $result
        } catch {
            $jcaughtN69359 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69359, [Exception])) {
                $e = $jcaughtN69359
            $error_ = 'Reflection Exception'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $commonStrings_l = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings_l.EXCEPTION, $this, 'getStoreName()', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
            } else {
                throw $jcaughtN69359
            }
        }
        return $null
    }
}


