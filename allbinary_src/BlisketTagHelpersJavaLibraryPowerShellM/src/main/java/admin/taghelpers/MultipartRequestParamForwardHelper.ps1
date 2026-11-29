# Generated Code Do Not Modify
# package admin.taghelpers

class MultipartRequestParamForwardHelper : JObject {
    [object] $logUtil = $null
    [object] $pageContext = $null
    [object] $requestMapInterface = $null
    [object] $page = $null
    [object] $command = $null
    [object] $paramVector = $null

    [void] initFields_MultipartRequestParamForwardHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MultipartRequestParamForwardHelper_5($parentHelperTag, $page_l, $command_l, $paramVector_l, $pageContext_l) {
        $this.jinit_JObject_0()
        $this.initFields_MultipartRequestParamForwardHelper()
        $this.pageContext = $pageContext_l
        $this.page = $page_l
        $this.command = $command_l
        $this.paramVector = $paramVector_l
        $this.requestMapInterface = [InventoryItemViewParentTagHelper]::getInstance_0().getRequestMapInterface_1($parentHelperTag)
        return $this
    }
    [void] forward_0() {
        try {
            if ($this.shouldForward_0()) {
                $params = $this.getParams_0()
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1($this.page)
                $stringBuffer.append_1($params)
                $this.pageContext.forward_1($stringBuffer.toString_0())
            }
        } catch {
            $jcaughtN70356 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70356, [Exception])) {
                $e = $jcaughtN70356
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'forward()', $e)
            }
            } else {
                throw $jcaughtN70356
            }
        }
    }
    [object] getParams_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $AMP = $commonSeps.AMPERSAND
        $QUESTION = $commonSeps.QUESTION
        $EQUALS = $commonSeps.EQUALS
        $hashMap = $this.requestMapInterface.getRequestHashMap_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.paramVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $this.paramVector.get_1($index)
            $value = $hashMap.get_1($key)
            if (($index -ne 0)) {
                $stringBuffer.append_1($AMP)
            } else {
                $stringBuffer.append_1($QUESTION)
            }
            $stringBuffer.append_1($key)
            $stringBuffer.append_1($EQUALS)
            $stringBuffer.append_1($value)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] shouldForward_0() {
        $hashMap = $this.requestMapInterface.getRequestHashMap_0()
        $requestCommand = $hashMap.get_1([GLOBALS2]::ADMINCOMMAND)
        if (([StringValidationUtil]::getInstance_0().isEmpty_1($this.command) -or (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($requestCommand)) -and ($this.command.compareTo_1($requestCommand) -eq 0))))) {
            return $true
        }
        return $false
        return $null
    }
}


