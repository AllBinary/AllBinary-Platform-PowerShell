# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $request = $null

    [void] initFields_AdminConfigurationRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdminConfigurationRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_AdminConfigurationRequestHelper()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.request = $pageContext.getRequest_0()
        return $this
    }
    [object] insert_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'insert()')
            }
            $success = 'Successfully inserted AdminConfiguration'
            $adminConfigurationInterface = [AdminConfiguration]::new().jinit_AdminConfiguration_1($this.request)
            $adminConfigurationInterface.write_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN68733 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68733, [Exception])) {
                $e = $jcaughtN68733
            $error_ = 'Failed to created AdminConfiguration'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN68733
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Successfully deleted AdminConfiguration'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN69315 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69315, [Exception])) {
                $e = $jcaughtN69315
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69315
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Updated AdminConfiguration Successful'
            $adminConfigurationInterface = [AdminConfiguration]::new().jinit_AdminConfiguration_1($this.request)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN69698 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69698, [Exception])) {
                $e = $jcaughtN69698
            $error_ = 'Failed to update'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69698
            }
        }
        return $null
    }
}


