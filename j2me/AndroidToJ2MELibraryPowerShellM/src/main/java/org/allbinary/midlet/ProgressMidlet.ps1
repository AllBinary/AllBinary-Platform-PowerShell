# Generated Code Do Not Modify
# package org.allbinary.midlet

class ProgressMidlet : AllBinaryMidlet {
    [object] $abeClientInformation = $null

    [void] initFields_ProgressMidlet() {
    }
    [object] jinit_ProgressMidlet_1($clientInformationFactory) {
        $this.jinit_AllBinaryMidlet_0()
        $this.initFields_ProgressMidlet()
        [Globals]::getInstance_0().init_2([TsUtil]::getInstance_0().getClassClassLoader_1($this), [StringUtil]::getInstance_0().EMPTY_STRING)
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
            $jcaughtN72300 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72300, [Exception])) {
                $e = $jcaughtN72300
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'exit', $e)
            try {
                $processor.process_0()
            } catch {
                $jcaughtN72533 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN72533, [Exception])) {
                    $e2 = $jcaughtN72533
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'exit', $e)
                } else {
                    throw $jcaughtN72533
                }
            }
            } else {
                throw $jcaughtN72300
            }
        }
    }
}


