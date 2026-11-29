# Generated Code Do Not Modify
# package admin.tags

class MultipartRequestParamForwardTag : CustomTagSupport {
    [object] $page = $null
    [object] $command = $null
    [object] $paramVector = $null

    [void] initFields_MultipartRequestParamForwardTag() {
    }

    [object] jinit_MultipartRequestParamForwardTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_MultipartRequestParamForwardTag()
        return $this
    }
    [void] setPage_1($page_l) {
        $this.page = $page_l
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setParamVector_1($paramVector_l) {
        $this.paramVector = $paramVector_l
    }
    [object] doStartTag_0() {
        try {
            $parentTag = $this.getParent_0()
            [ParentInventoryTagHelper]::getInstance_0().isValid_2($this, $parentTag)
            $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $hashMap.put_2([AbTagData]::PARENT, $parentTag)
            $multipartRequestParamForwardHelper = [MultipartRequestParamForwardHelper]::new().jinit_MultipartRequestParamForwardHelper_5($parentTag, $this.page, $this.command, $this.paramVector, $this.pageContext)
            $multipartRequestParamForwardHelper.forward_0()
            return [Tag]::SKIP_BODY
        } catch {
            $jcaughtN69209 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69209, [LicensingException])) {
                $e = $jcaughtN69209
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [Tag]::SKIP_BODY
            } elseif ([JR]::instanceOf($jcaughtN69209, [Exception])) {
                $e = $jcaughtN69209
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [Tag]::SKIP_BODY
            } else {
                throw $jcaughtN69209
            }
        }
        return $null
    }
}


