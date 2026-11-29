# Generated Code Do Not Modify
# package org.allbinary.midlet

class ProgressMidlet : AllBinaryMidlet {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_ProgressMidlet() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ProgressMidlet_1($clientInformationFactory) {
        $this.jinit_AllBinaryMidlet_0()
        $this.initFields_ProgressMidlet()
        $this.preInit_0()
        $this.abeClientInformation = $clientInformationFactory.getInstance_0()
        return $this
    }
    [void] preInit_0() {
    }
    [void] exitProgress_1($isProgress) {
        $processor = [MidletExitProcessorFactory]::getInstance_0().getExitInstance_1($this)
        try {
            $primaryThreadPool = [PrimaryThreadPool]::getInstance_0()
            $runnable = [ExitRunnable]::new().jinit_ExitRunnable_3($this, $processor, $isProgress)
            $primaryThreadPool.runTask_1($runnable)
        } catch {
            $jcaughtN72720 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72720, [Exception])) {
                $e = $jcaughtN72720
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'exit', $e)
            try {
                $processor.process_0()
            } catch {
                $jcaughtN72935 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN72935, [Exception])) {
                    $e2 = $jcaughtN72935
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'exit', $e)
                } else {
                    throw $jcaughtN72935
                }
            }
            } else {
                throw $jcaughtN72720
            }
        }
    }
}


