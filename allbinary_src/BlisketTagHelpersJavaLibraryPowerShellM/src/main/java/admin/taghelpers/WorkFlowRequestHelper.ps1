# Generated Code Do Not Modify
# package admin.taghelpers

class WorkFlowRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $workFlowInterface = $null

    [void] initFields_WorkFlowRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_WorkFlowRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_WorkFlowRequestHelper()
        $this.workFlowInterface = [NewWorkFlowFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $hashMap, $pageContext)
        return $this
    }
    [object] delete_0() {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            [WorkFlowEntityFactory]::getInstance_0().create2_0().delete_2($this.workFlowInterface.getName_0(), $stringUtil.EMPTY_STRING)
            $success = (((('Successfully Removed the workflow with ' + [WorkFlowData]::getInstance_0().NAME) + '= ') + $this.workFlowInterface.getName_0()) + ' from ')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN70454 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70454, [Exception])) {
                $e = $jcaughtN70454
            try {
                $error_ = (((('Failed to remove workflow with ' + [WorkFlowData]::getInstance_0().NAME) + '= ') + $this.workFlowInterface.getName_0()) + ' from ')
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                    $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
                }
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($e))
            } catch {
                $jcaughtN70823 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70823, [Exception])) {
                    $e2 = $jcaughtN70823
                $error_ = 'Failed to get data from workflowinterface to set error string'
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                    $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e2)
                }
                return $error_
                } else {
                    throw $jcaughtN70823
                }
            }
            } else {
                throw $jcaughtN70454
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $success = 'New User Successfully added to the Users Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'add()')
            }
            return $success
        } catch {
            $jcaughtN71348 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71348, [Exception])) {
                $e = $jcaughtN71348
            $error_ = 'Failed to add User'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'add()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71348
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Updated WorkFlow Successfully'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN71735 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71735, [Exception])) {
                $e = $jcaughtN71735
            $error_ = 'Failed to update WorkFlow'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71735
            }
        }
        return $null
    }
}


