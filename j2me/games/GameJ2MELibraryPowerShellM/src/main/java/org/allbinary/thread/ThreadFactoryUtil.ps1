# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadFactoryUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ThreadFactoryUtil() {
        [ThreadFactoryUtil]::instance = [ThreadFactoryUtil]::new().jinit_ThreadFactoryUtil_0()
    }

    [void] initFields_ThreadFactoryUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_ThreadFactoryUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThreadFactoryUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ThreadFactoryUtil]::instance
        return $null
    }
    [object] getInstanceGameCanvasRunnable_1($runnable) {
        return $this.getInstanceType_2($runnable, $runnable.getType_0())
        return $null
    }
    [object] getInstanceForRunnable_1($runnable) {
        return $this.getInstanceType_2($runnable, $runnable.getType_0())
        return $null
    }
    [object] getInstanceType_2($runnable, $type) {
        $commonStrings = [CommonStrings]::getInstance_0()
        if ([J2MEUtil]::isHTML_0()) {
            if ((($type -eq [DemoCanvas]::TYPE) -or ($type -eq [AllBinaryGameCanvas]::TYPE))) {
                $demoGameSingleThreadStartRunnable = [RunnableCanvasSingleThreadStartRunnable]::new().jinit_RunnableCanvasSingleThreadStartRunnable_1($runnable)
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ').append_1([StringUtil]::getInstance_0().toString_1($runnable)).toString_0(), $this, $commonStrings.CONSTRUCTOR)
                $primaryThreadPool = [PrimaryThreadPool]::getInstance_0()
                $primaryThreadPool.runTask_1($demoGameSingleThreadStartRunnable)
            } else {
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Using Pseudo Thread for Runnable under PlayN/HTML5: ').append_1([StringUtil]::getInstance_0().toString_1($runnable)).toString_0(), $this, $commonStrings.CONSTRUCTOR)
                $primaryThreadPool = [PrimaryThreadPool]::getInstance_0()
                $primaryThreadPool.runTask_1($runnable)
            }
        }
        $thread = [Thread]::new().jinit_Thread_2($runnable, $runnable.toString_0())
        $this.logUtil.putF_3($thread.toString_0(), $this, $commonStrings.CONSTRUCTOR)
        return $thread
        return $null
    }
    [void] start_1($thread) {
        $thread.start_0()
    }
}


