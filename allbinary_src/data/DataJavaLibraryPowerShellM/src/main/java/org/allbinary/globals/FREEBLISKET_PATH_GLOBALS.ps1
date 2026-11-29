# Generated Code Do Not Modify
# package org.allbinary.globals

class FREEBLISKET_PATH_GLOBALS : JObject {
    [object] $INSTALLPATH = $null
    [object] $XSLPATH = $null
    [object] $TEMPLATEPATH = $null
    [object] $STYLEPATH = $null
    [object] $THEMEPATH = $null
    [object] $DBINITPATH = $null
    [object] $LINEDATAPATH = $null
    [object] $CONFIGURATIONPATH = $null
    [object] $USERCONFIGURATIONPATH = $null
    [object] $CONTEXTCONFIGURATIONPATH = $null
    [object] $LICENSEERRORPAGE = $null
    [object] $ERRORPAGE = $null
    static [object] $instance = $null

    static FREEBLISKET_PATH_GLOBALS() {
        [FREEBLISKET_PATH_GLOBALS]::instance = [FREEBLISKET_PATH_GLOBALS]::new().jinit_FREEBLISKET_PATH_GLOBALS_0()
    }

    [void] initFields_FREEBLISKET_PATH_GLOBALS() {
        $this.TEMPLATEPATH = ('template' + [AbPathData]::getInstance_0().SEPARATOR)
        $this.STYLEPATH = (($this.TEMPLATEPATH + 'style') + [AbPathData]::getInstance_0().SEPARATOR)
        $this.THEMEPATH = (($this.STYLEPATH + 'theme') + [AbPathData]::getInstance_0().SEPARATOR)
        $this.DBINITPATH = (([PATH_GLOBALS]::getInstance_0().INIT_PATH + 'db') + [AbPathData]::getInstance_0().SEPARATOR)
        $this.LINEDATAPATH = (([PATH_GLOBALS]::getInstance_0().INIT_PATH + 'lineData') + [AbPathData]::getInstance_0().SEPARATOR)
        $this.LICENSEERRORPAGE = 'LicensingError.jsp'
        $this.ERRORPAGE = 'Error.jsp'
    }
    static [object] getInstance_0() {
        return [FREEBLISKET_PATH_GLOBALS]::instance
        return $null
    }
    [object] jinit_FREEBLISKET_PATH_GLOBALS_0() {
        $this.jinit_JObject_0()
        $this.initFields_FREEBLISKET_PATH_GLOBALS()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('install')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.INSTALLPATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().INIT_PATH)
        $stringBuffer.append_1('views')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.XSLPATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.XSLPATH)
        $stringBuffer.append_1('configuration')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.CONFIGURATIONPATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.CONFIGURATIONPATH)
        $stringBuffer.append_1('user')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.USERCONFIGURATIONPATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.CONFIGURATIONPATH)
        $stringBuffer.append_1('context')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.CONTEXTCONFIGURATIONPATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        return $this
    }
}


