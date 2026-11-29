# Generated Code Do Not Modify
# package tags.generic.advertisement

class AdvertisementTag : StoreValidationTransformTag {

    [void] initFields_AdvertisementTag() {
    }
    [object] jinit_AdvertisementTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_AdvertisementTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Basic Ad View')
            $this.setObjectFile_1('views.generic.advertisement.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67377 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67377, [Exception])) {
                $e = $jcaughtN67377
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([AdvertisementTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67377
            }
        }
        return $null
    }
}


