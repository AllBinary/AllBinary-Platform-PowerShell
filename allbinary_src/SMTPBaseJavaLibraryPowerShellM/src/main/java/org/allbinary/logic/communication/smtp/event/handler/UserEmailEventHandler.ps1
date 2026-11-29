# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler

class UserEmailEventHandler : JObject {
    [object] $emailVector = $null
    [object] $emailInfo = $null
    [object] $userEmailEventNameData = $null

    [void] initFields_UserEmailEventHandler() {
    }
    [object] jinit_UserEmailEventHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventHandler()
        $this.emailVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] receiveEmailInfo_2($userEmailEventNameData_l, $emailInfo_l) {
        $this.userEmailEventNameData = $userEmailEventNameData_l
        $this.emailInfo = $emailInfo_l
        $this.fireEmailEvent_0()
    }
    [void] addListener_1([object]$vector) {
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userEmailEventListenerInterface = $vector.get_1($index)
            $this.addListener_1($userEmailEventListenerInterface)
        }
    }
    [void] addListener_1([object]$emailEventListenerInterface) {
        $this.emailVector.add_1($emailEventListenerInterface)
    }
    [void] removeListener_1($emailEventListenerInterface) {
        $this.emailVector.remove_1($emailEventListenerInterface)
    }
    [void] fireEmailEvent_0() {
        $emailEvent = [EmailEvent]::new().jinit_EmailEvent_4($this, $this.userEmailEventNameData, $this.emailInfo, 0)
        $size = $this.emailVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $emailEventListenerInterface = $this.emailVector.get_1($index)
            $emailEventListenerInterface.onEmailSendRequest_1($emailEvent)
        }
    }
}


