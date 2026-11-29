# Generated Code Do Not Modify
# package org.allbinary.globals

class Globals : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static Globals() {
        [Globals]::instance = [Globals]::new().jinit_Globals_0()
    }

    [void] initFields_Globals() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [Globals]::instance
        return $null
    }
    [object] jinit_Globals_0() {
        $this.jinit_JObject_0()
        $this.initFields_Globals()
        return $this
    }
    [void] init_2($classLoader, $pathString) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $appUrlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
        $appUrlGlobals.setWebappPath_1($pathString)
        [URLGLOBALS]::init_1($appUrlGlobals)
        [WebappClassLoaderInfo]::setLoader_1($classLoader)
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Setting Up AllBinary System Configuration Args: ')
        $stringBuffer.append_1($pathString)
        $stringBuffer.append_1(' ClassLoader: ')
        $stringBuffer.append_1([JR]::getClass($classLoader).getName_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.INIT)
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($pathString)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('No Path Provided. Using Process Path: ')
            $stringBuffer.append_1($pathString)
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $stringBuffer.append_1([CommonSeps]::getInstance_0().EQUALS)
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.INIT)
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1('Webapp Path Set To: ')
        $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.INIT)
    }
}


