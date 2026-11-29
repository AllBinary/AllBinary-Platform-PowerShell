# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue

class BasicEmailQueue : BasicQueue {
    static [string] $jinterfaces = ' EmailQueueInterface '
    [object] $logUtil = $null
    static [object] $instance = $null
    static [object] $basicEmailQueue = $null

    static BasicEmailQueue() {
        [BasicEmailQueue]::instance = [BasicEmailQueue]::new().jinit_BasicEmailQueue_0()
    }

    [void] initFields_BasicEmailQueue() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicEmailQueue_0() {
        $this.jinit_BasicQueue_0()
        $this.initFields_BasicEmailQueue()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::isNull([BasicEmailQueue]::basicEmailQueue))) {
            [BasicEmailQueue]::basicEmailQueue = [BasicEmailQueue]::new().jinit_BasicEmailQueue_0()
        }
        return [BasicEmailQueue]::basicEmailQueue
        return $null
    }
    [object] offer_1($emailInterface) {
        $this.offer_1($emailInterface)
        $this.post_1($emailInterface)
        return $true
        return $null
    }
    [void] remove_1($emailInterface) {
        $this.remove_1($emailInterface)
    }
    [object] remove_0() {
        return $null
        return $null
    }
    [void] post_1($emailInterface) {
        if ($this.send_1($emailInterface)) {
            $this.remove_1($emailInterface)
            $this.processAllUnsent_0()
        }
    }
    [void] processAllUnsent_0() {
        $size = $this.queueVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $emailInterface = $this.queueVector.get_1($index)
            if ($this.send_1($emailInterface)) {
                $this.remove_1($emailInterface)
                $this.processAllUnsent_0()
            }
        }
    }
    [object] send_1($emailInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3(('Sending: ' + $emailInterface.log_0()), $this, 'send')
            }
            [Transport]::send_1($emailInterface.getMimeMessage_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3(('Email Send Debug: ' + $emailInterface.getDebugInfo_0()), $this, 'send')
            }
            return $true
        } catch {
            $jcaughtN69363 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69363, [Exception])) {
                $e = $jcaughtN69363
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.put_4(('Failed Email Send Debug: ' + $emailInterface.getDebugInfo_0()), $this, 'send', $e)
            }
            return $false
            } else {
                throw $jcaughtN69363
            }
        }
        return $null
    }
}


