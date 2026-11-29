# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory : JObject {
    [object] $NO_DESCRIPTION = $null
    [object] $OS = $null
    [object] $FACTORYERROR = $null
    static [object] $instance = $null

    static LogConfigTypeFactory() {
        [LogConfigTypeFactory]::instance = [LogConfigTypeFactory]::new().jinit_LogConfigTypeFactory_0()
    }

    [void] initFields_LogConfigTypeFactory() {
        $this.NO_DESCRIPTION = 'No Description'
        $this.OS = [LogConfigType]::new().jinit_LogConfigType_2('Operating System', $this.NO_DESCRIPTION)
        $this.FACTORYERROR = [LogConfigType]::new().jinit_LogConfigType_2('Factory Error', $this.NO_DESCRIPTION)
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


