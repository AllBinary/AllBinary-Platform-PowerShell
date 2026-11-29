# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp

class AbEmail : JObject {
    static [string] $jinterfaces = ' EmailInterface '
    [object] $email = $null

    [void] initFields_AbEmail() {
    }
    [object] jinit_AbEmail_7($server, $from, $to, $subject, $textBody, $htmlAttachment, $contentBase) {
        $this.jinit_JObject_0()
        $this.initFields_AbEmail()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
            $this.email = [Email]::new().jinit_Email_8($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, $true)
        } else {
            $this.email = [Email]::new().jinit_Email_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase)
        }
        return $this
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
    [object] getEmail_0() {
        return $this.email
        return $null
    }
    [object] toXmlDoc_0() {
        return $this.email.toXmlDoc_0()
        return $null
    }
}


