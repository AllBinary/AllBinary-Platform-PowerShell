# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory : JObject {
    [object] $NO_DESCRIPTION = $null
    [object] $OS = $null
    [object] $FACTORYERROR = $null
    [object] $FILE = $null
    [object] $FILEERROR = $null
    [object] $IDLOGGING = $null
    [object] $REPLACE = $null
    [object] $REPLACE_INFO = $null
    [object] $REPLACEERROR = $null
    static [object] $instance = $null

    static LogConfigTypeFactory() {
        [LogConfigTypeFactory]::instance = [LogConfigTypeFactory]::new().jinit_LogConfigTypeFactory_0()
    }

    [void] initFields_LogConfigTypeFactory() {
        $this.NO_DESCRIPTION = 'No Description'
        $this.OS = [LogConfigType]::new().jinit_LogConfigType_2('Operating System', $this.NO_DESCRIPTION)
        $this.FACTORYERROR = [LogConfigType]::new().jinit_LogConfigType_2('Factory Error', $this.NO_DESCRIPTION)
        $this.FILE = [LogConfigType]::new().jinit_LogConfigType_2('File', $this.NO_DESCRIPTION)
        $this.FILEERROR = [LogConfigType]::new().jinit_LogConfigType_2('File Error', $this.NO_DESCRIPTION)
        $this.IDLOGGING = [LogConfigType]::new().jinit_LogConfigType_2('ID Logging', $this.NO_DESCRIPTION)
        $this.REPLACE = [LogConfigType]::new().jinit_LogConfigType_2('Replace', $this.NO_DESCRIPTION)
        $this.REPLACE_INFO = [LogConfigType]::new().jinit_LogConfigType_2('Replace Info', $this.NO_DESCRIPTION)
        $this.REPLACEERROR = [LogConfigType]::new().jinit_LogConfigType_2('Replace Error', $this.NO_DESCRIPTION)
    }
    static [object] getInstance_0() {
        return [LogConfigTypeFactory]::instance
        return $null
    }
    [object] jinit_LogConfigTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigTypeFactory()
        [LogConfigTypes]::LOGGING.add_1($this.OS)
        [LogConfigTypes]::LOGGING.add_1($this.FACTORYERROR)
        return $this
    }
}


