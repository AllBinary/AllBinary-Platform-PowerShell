# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class TestRemoteLogUtil : JObject {
    static [object] $PATH = "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"

    [void] initFields_TestRemoteLogUtil() {
    }
    [object] jinit_TestRemoteLogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TestRemoteLogUtil()
        [Globals]::getInstance_0().init_2([JR]::getClass($this).getClassLoader_0(), [TestRemoteLogUtil]::PATH)
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil.put_4($commonStrings.EXCEPTION, 'Test', 'TestClass', [Exception]::new().jinit_Exception_1('Pretend Exception'))
        return $this
    }
    static [void] main_1($args_) {
        [TestRemoteLogUtil]::new().jinit_TestRemoteLogUtil_0()
    }
}


