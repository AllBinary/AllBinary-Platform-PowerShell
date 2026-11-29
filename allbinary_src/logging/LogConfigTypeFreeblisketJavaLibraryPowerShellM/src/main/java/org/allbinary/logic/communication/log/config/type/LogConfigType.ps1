# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigType : JObject {
    [object] $logUtil = $null
    [object] $name = $null
    [object] $description = $null
    static [object] $availableLogConfigTypes = $null

    static LogConfigType() {
        [LogConfigType]::availableLogConfigTypes = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_LogConfigType() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LogConfigType_2($name_l, $description_l) {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigType()
        $this.name = $name_l
        $this.description = $description_l
        [LogConfigType]::availableLogConfigTypes.add_1($this)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setDescription_1($value) {
        $this.description = $value
    }
}


