# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info

class EmailInfo : JObject {
    [object] $logUtil = $null
    [object] $basicEmailInfo = $null
    [object] $htmlAttachment = $null
    [object] $contentBase = $null

    [void] initFields_EmailInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EmailInfo_1($basicEmailInfo_l) {
        $this.jinit_JObject_0()
        $this.initFields_EmailInfo()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.init_3($basicEmailInfo_l, $null, $null)
        return $this
    }
    [object] jinit_EmailInfo_3($basicEmailInfo_l, $htmlAttachment_l, $contentBase_l) {
        $this.jinit_JObject_0()
        $this.initFields_EmailInfo()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.init_3($basicEmailInfo_l, $null, $null)
        return $this
    }
    [void] init_3($basicEmailInfo_l, $htmlAttachment_l, $contentBase_l) {
        $this.basicEmailInfo = $basicEmailInfo_l
        $this.htmlAttachment = $htmlAttachment_l
        $this.contentBase = $contentBase_l
    }
    [object] getBasicEmailInfo_0() {
        return $this.basicEmailInfo
        return $null
    }
    [object] getHtmlAttachment_0() {
        return $this.htmlAttachment
        return $null
    }
    [object] getContentBase_0() {
        return $this.contentBase
        return $null
    }
    [object] toString_0() {
        return ("Email Info: `n " + $this.getBasicEmailInfo_0().toString_0())
        return $null
    }
}


