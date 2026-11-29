# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp

class BasicEmail : JObject {
    static [string] $jinterfaces = ' EmailInterface '
    [object] $email = $null

    [void] initFields_BasicEmail() {
    }
    [object] jinit_BasicEmail_2($emailInfo, $to) {
        $this.jinit_JObject_0()
        $this.initFields_BasicEmail()
        $basicEmailInfo = $emailInfo.getBasicEmailInfo_0()
        $this.email = [AbEmail]::new().jinit_AbEmail_7($basicEmailInfo.getEmailServerConfigurationInterface_0().getSmtpServer_0(), $basicEmailInfo.getEmailServerConfigurationInterface_0().getAccountName_0(), $to, $basicEmailInfo.getSubject_0(), $basicEmailInfo.getTextBody_0(), $emailInfo.getHtmlAttachment_0(), $emailInfo.getContentBase_0())
        return $this
    }
    [object] getEmail_0() {
        return $this.email.getEmail_0()
        return $null
    }
    [object] getMimeMessage_0() {
        return $this.email.getMimeMessage_0()
        return $null
    }
    [object] getDebugInfo_0() {
        return $this.email.getDebugInfo_0()
        return $null
    }
    [object] log_0() {
        return $this.email.log_0()
        return $null
    }
    [object] toHashMap_0() {
        return $this.email.toHashMap_0()
        return $null
    }
    [object] toXmlNode_1($document) {
        return $this.email.toXmlNode_1($document)
        return $null
    }
    [object] toXmlDoc_0() {
        return $this.email.toXmlDoc_0()
        return $null
    }
}


