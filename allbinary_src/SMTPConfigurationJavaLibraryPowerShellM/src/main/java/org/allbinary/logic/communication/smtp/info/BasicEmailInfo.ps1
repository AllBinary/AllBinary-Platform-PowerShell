# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info

class BasicEmailInfo : JObject {
    [object] $logUtil = $null
    [object] $subject = $null
    [object] $textBody = $null
    [object] $emailServerConfigurationInterface = $null

    [void] initFields_BasicEmailInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicEmailInfo_2($subject_l, $textBody_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicEmailInfo()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        }
        $this.subject = $subject_l
        $this.textBody = $textBody_l
        return $this
    }
    [object] getSubject_0() {
        return $this.subject
        return $null
    }
    [object] getTextBody_0() {
        return $this.textBody
        return $null
    }
    [object] getEmailServerConfigurationInterface_0() {
        return $this.emailServerConfigurationInterface
        return $null
    }
    [void] setEmailServerConfigurationInterface_1($emailServerConfigurationInterface_l) {
        $this.emailServerConfigurationInterface = $emailServerConfigurationInterface_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.getEmailServerConfigurationInterface_0().toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1("Subject: `n")
        $stringBuffer.append_1($this.getSubject_0())
        $stringBuffer.append_1("`nText Body: `n")
        $stringBuffer.append_1($this.getTextBody_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [void] init_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
}


