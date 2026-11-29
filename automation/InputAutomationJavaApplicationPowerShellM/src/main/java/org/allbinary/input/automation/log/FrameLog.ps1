# Generated Code Do Not Modify
# package org.allbinary.input.automation.log

class FrameLog : JObject {
    [object] $frame = $null
    [object] $infoStringBuffer = $null
    [object] $actionsStringBuffer = $null
    static [object] $frameBytes = $null
    static [object] $info = $null
    static [object] $actions = $null

    static FrameLog() {
        [FrameLog]::frameBytes = [JString]::newString_1('Frame: ').getBytes_0()
        [FrameLog]::info = [JString]::newString_1("Info: `n").getBytes_0()
        [FrameLog]::actions = [JString]::newString_1("Actions: `n").getBytes_0()
    }

    [void] initFields_FrameLog() {
        $this.infoStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $this.actionsStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
    }
    [object] jinit_FrameLog_1($frame_l) {
        $this.jinit_JObject_0()
        $this.initFields_FrameLog()
        $this.frame = $frame_l
        return $this
    }
    [void] addInfo_1($infoString) {
        $this.infoStringBuffer.append_1($infoString)
    }
    [void] addActions_1($vectorOfStrings) {
        $size = $vectorOfStrings.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.addAction_1($vectorOfStrings.get_1($index))
        }
    }
    [void] addAction_1($action) {
        $this.actionsStringBuffer.append_1($action)
        $this.actionsStringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
    }
    [void] write_0() {
        $filePathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer.append_1([ImageOutputData]::SAVE_PATH)
        $filePathStringBuffer.append_1([LongUtil]::fillIn_1($this.frame.toString_0()))
        $filePathStringBuffer.append_1('.txt')
        $filePath = $filePathStringBuffer.toString_0()
        $fileOutputStream = [FileOutputStream]::new().jinit_FileOutputStream_1([File]::new().jinit_File_1($filePath))
        $fileOutputStream.write_1([FrameLog]::frameBytes)
        $fileOutputStream.write_1($this.getFrame_0().toString_0().getBytes_0())
        $fileOutputStream.write_1(10)
        $fileOutputStream.write_1([FrameLog]::info)
        $fileOutputStream.write_1($this.infoStringBuffer.toString_0().getBytes_0())
        $fileOutputStream.write_1(10)
        $fileOutputStream.write_1([FrameLog]::actions)
        $fileOutputStream.write_1($this.actionsStringBuffer.toString_0().getBytes_0())
        $fileOutputStream.close_0()
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
}


