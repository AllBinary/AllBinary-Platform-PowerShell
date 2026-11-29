# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue

class EmailQueueFactory : JObject {
    static [object] $emailQueueInterface = $null

    static EmailQueueFactory() {
        [EmailQueueFactory]::emailQueueInterface = [BasicEmailQueue]::getInstance_0()
    }

    [void] initFields_EmailQueueFactory() {
    }
    [object] jinit_EmailQueueFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_EmailQueueFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [EmailQueueFactory]::emailQueueInterface
        return $null
    }
}


