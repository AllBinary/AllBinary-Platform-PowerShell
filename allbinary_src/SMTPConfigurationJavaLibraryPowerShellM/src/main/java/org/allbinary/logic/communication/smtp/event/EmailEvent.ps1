# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event

class EmailEvent : EventObject {
    [object] $emailInfo = $null
    [object] $userEmailEventNameData = $null
    [object] $attempts = 0

    [void] initFields_EmailEvent() {
    }
    [object] jinit_EmailEvent_4($emailEventHandler, $userEmailEventNameData_l, $emailInfo_l, $attempts_l) {
        $this.jinit_EventObject_1($emailEventHandler)
        $this.initFields_EmailEvent()
        $this.userEmailEventNameData = $userEmailEventNameData_l
        $this.emailInfo = $emailInfo_l
        return $this
    }
    [object] getEmailInfo_0() {
        return $this.emailInfo
        return $null
    }
    [object] getAttempts_0() {
        return $this.attempts
        return $null
    }
    [void] setAttempts_1($attempts_l) {
        $this.attempts = $attempts_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("EmailEvent Log: `n")
        $stringBuffer.append_1('Event Name: ')
        $stringBuffer.append_1($this.userEmailEventNameData.toString_0())
        $stringBuffer.append_1($this.getEmailInfo_0().toString_0())
        $stringBuffer.append_1("`nNumber of Attempts: ")
        $stringBuffer.appendint_1($this.getAttempts_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


