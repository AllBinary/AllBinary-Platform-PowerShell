# Generated Code Do Not Modify
# package org.allbinary.input.automation

class ImageOutputData : JObject {
    static [object] $SAVE_PATH = $null

    static ImageOutputData() {
        [ImageOutputData]::SAVE_PATH = [StringMaker]::new().jinit_StringMaker_0().append_1([JSystem]::getProperty_1('user.dir')).appendchar_1([FilePathData]::getInstance_0().SEPARATORCHAR).append_1('saves').appendchar_1([FilePathData]::getInstance_0().SEPARATORCHAR).toString_0()
    }

    [void] initFields_ImageOutputData() {
    }
    [object] jinit_ImageOutputData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageOutputData()
        return $this
    }
}


