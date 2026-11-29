# Generated Code Do Not Modify
# package taghelpers

class StoreTagWorkFlowHelper : TagHelper {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $storeWorkFlowInterface = $null

    [void] initFields_StoreTagWorkFlowHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_StoreTagWorkFlowHelper_2($hashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_StoreTagWorkFlowHelper()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
            $this.logUtil.putF_3(('Properties: ' + $hashMap.toString_0()), $this, 'StoreTagWorkFlowHelper()')
        }
        $this.storeWorkFlowInterface = [StoreTagWorkFlowFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $hashMap, $pageContext)
        return $this
    }
    [object] process_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3('Process', $this, $this.commonStrings.PROCESS)
            }
            return $this.storeWorkFlowInterface.process_0()
        } catch {
            $jcaughtN69619 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69619, [Exception])) {
                $e = $jcaughtN69619
            $error_ = 'Failed to process workflow: '
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69619
            }
        }
        return $null
    }
}


