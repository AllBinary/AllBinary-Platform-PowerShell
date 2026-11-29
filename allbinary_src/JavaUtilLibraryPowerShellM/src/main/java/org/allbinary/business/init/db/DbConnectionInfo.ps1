# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class DbConnectionInfo : JObject {
    static [string] $jinterfaces = ' DatabaseConnectionInfoInterface '
    [object] $jdbcDriver = $null
    [object] $name = $null
    [object] $userName = $null
    [object] $password = $null
    [object] $schema = $null
    [object] $server = $null
    [object] $port = $null
    [object] $url = $null
    [object] $host = $null
    [object] $SCHEMA_SEP = $null
    [object] $USER_NAME_KEY = $null
    [object] $PASSWORD_KEY = $null

    [void] initFields_DbConnectionInfo() {
        $this.SCHEMA_SEP = '://'
        $this.USER_NAME_KEY = '?user='
        $this.PASSWORD_KEY = '&password='
    }
    [object] jinit_DbConnectionInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_DbConnectionInfo()
        return $this
    }
    [void] updateUrl_0() {
        $this.updateHost_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.getHost_0())
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1($this.getUserNameKey_0())
        $stringBuffer.append_1($this.getUserName_0())
        $stringBuffer.append_1($this.getPasswordKey_0())
        $stringBuffer.append_1($this.getPassword_0())
        $this.url = $stringBuffer.toString_0()
    }
    [object] getUrl_0() {
        return $this.url
        return $null
    }
    [object] getJdbcDriver_0() {
        return $this.jdbcDriver
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getPassword_0() {
        return $this.password
        return $null
    }
    [void] updateHost_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.getSchema_0())
        $stringBuffer.append_1($this.SCHEMA_SEP)
        $stringBuffer.append_1($this.getServer_0())
        if (((-not [JR]::isNull($this.getPort_0())) -and ($this.getPort_0().length_0() -gt 1))) {
            $stringBuffer.append_1([CommonSeps]::getInstance_0().COLON)
            $stringBuffer.append_1($this.getPort_0())
        }
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $this.host = $stringBuffer.toString_0()
    }
    [object] getHost_0() {
        return $this.host
        return $null
    }
    [object] getSchema_0() {
        return $this.schema
        return $null
    }
    [object] getServer_0() {
        return $this.server
        return $null
    }
    [object] getPort_0() {
        return $this.port
        return $null
    }
    [void] setJdbcDriver_1($value) {
        $this.jdbcDriver = $value
    }
    [void] setName_1($value) {
        $this.name = $value
        $this.updateUrl_0()
    }
    [void] setUserName_1($value) {
        $this.userName = $value
        $this.updateUrl_0()
    }
    [void] setPassword_1($value) {
        $this.password = $value
        $this.updateUrl_0()
    }
    [void] setSchema_1($value) {
        $this.schema = $value
        $this.updateUrl_0()
    }
    [void] setServer_1($value) {
        $this.server = $value
        $this.updateUrl_0()
    }
    [void] setPort_1($value) {
        $this.port = $value
        $this.updateUrl_0()
    }
    [object] getUserNameKey_0() {
        return $this.USER_NAME_KEY
        return $null
    }
    [object] getPasswordKey_0() {
        return $this.PASSWORD_KEY
        return $null
    }
}


