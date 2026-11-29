# Generated Code Do Not Modify
# package org.allbinary.business.installer

class InitializerData : JObject {
    [object] $DBUSER = $null
    [object] $DBPASSWORD = $null
    [object] $ADMINJDBCDRIVER = $null
    [object] $ADMINSCHEMA = $null
    [object] $ADMINSERVER = $null
    [object] $ADMINPORT = $null
    [object] $CUSTOMERJDBCDRIVER = $null
    [object] $CUSTOMERNAME = $null
    [object] $CUSTOMERUSERNAME = $null
    [object] $CUSTOMERPASSWORD = $null
    [object] $CUSTOMERSCHEMA = $null
    [object] $CUSTOMERSERVER = $null
    [object] $CUSTOMERPORT = $null
    [object] $HISTORYJDBCDRIVER = $null
    [object] $HISTORYNAME = $null
    [object] $HISTORYUSERNAME = $null
    [object] $HISTORYPASSWORD = $null
    [object] $HISTORYSCHEMA = $null
    [object] $HISTORYSERVER = $null
    [object] $HISTORYPORT = $null
    [object] $LOGJDBCDRIVER = $null
    [object] $LOGNAME = $null
    [object] $LOGUSERNAME = $null
    [object] $LOGPASSWORD = $null
    [object] $LOGSCHEMA = $null
    [object] $LOGSERVER = $null
    [object] $LOGPORT = $null
    [object] $INVENTORYJDBCDRIVER = $null
    [object] $INVENTORYNAME = $null
    [object] $INVENTORYUSERNAME = $null
    [object] $INVENTORYPASSWORD = $null
    [object] $INVENTORYSCHEMA = $null
    [object] $INVENTORYSERVER = $null
    [object] $INVENTORYPORT = $null
    [object] $STATICPAGESJDBCDRIVER = $null
    [object] $STATICPAGESNAME = $null
    [object] $STATICPAGESUSERNAME = $null
    [object] $STATICPAGESPASSWORD = $null
    [object] $STATICPAGESSCHEMA = $null
    [object] $STATICPAGESSERVER = $null
    [object] $STATICPAGESPORT = $null
    static [object] $instance = $null

    static InitializerData() {
        [InitializerData]::instance = [InitializerData]::new().jinit_InitializerData_0()
    }

    [void] initFields_InitializerData() {
        $this.DBUSER = 'DBUSER'
        $this.DBPASSWORD = 'DBPASSWORD'
        $this.ADMINJDBCDRIVER = 'ADMIN_JDBCDRIVER'
        $this.ADMINSCHEMA = 'ADMINSCHEMA'
        $this.ADMINSERVER = 'ADMINSERVER'
        $this.ADMINPORT = 'ADMINPORT'
        $this.CUSTOMERJDBCDRIVER = 'CUSTOMER_JDBCDRIVER'
        $this.CUSTOMERNAME = 'CUSTOMERNAME'
        $this.CUSTOMERUSERNAME = 'CUSTOMERUSERNAME'
        $this.CUSTOMERPASSWORD = 'CUSTOMERPASSWORD'
        $this.CUSTOMERSCHEMA = 'CUSTOMERSCHEMA'
        $this.CUSTOMERSERVER = 'CUSTOMERSERVER'
        $this.CUSTOMERPORT = 'CUSTOMERPORT'
        $this.HISTORYJDBCDRIVER = 'HISTORY_JDBCDRIVER'
        $this.HISTORYNAME = 'HISTORYNAME'
        $this.HISTORYUSERNAME = 'HISTORYUSERNAME'
        $this.HISTORYPASSWORD = 'HISTORYPASSWORD'
        $this.HISTORYSCHEMA = 'HISTORYSCHEMA'
        $this.HISTORYSERVER = 'HISTORYSERVER'
        $this.HISTORYPORT = 'HISTORYPORT'
        $this.LOGJDBCDRIVER = 'LOG_JDBCDRIVER'
        $this.LOGNAME = 'LOGNAME'
        $this.LOGUSERNAME = 'LOGUSERNAME'
        $this.LOGPASSWORD = 'LOGPASSWORD'
        $this.LOGSCHEMA = 'LOGSCHEMA'
        $this.LOGSERVER = 'LOGSERVER'
        $this.LOGPORT = 'LOGPORT'
        $this.INVENTORYJDBCDRIVER = 'INVENTORY_JDBCDRIVER'
        $this.INVENTORYNAME = 'INVENTORYNAME'
        $this.INVENTORYUSERNAME = 'INVENTORYUSERNAME'
        $this.INVENTORYPASSWORD = 'INVENTORYPASSWORD'
        $this.INVENTORYSCHEMA = 'INVENTORYSCHEMA'
        $this.INVENTORYSERVER = 'INVENTORYSERVER'
        $this.INVENTORYPORT = 'INVENTORYPORT'
        $this.STATICPAGESJDBCDRIVER = 'STATICPAGES_JDBCDRIVER'
        $this.STATICPAGESNAME = 'STATICPAGESNAME'
        $this.STATICPAGESUSERNAME = 'STATICPAGESUSERNAME'
        $this.STATICPAGESPASSWORD = 'STATICPAGESPASSWORD'
        $this.STATICPAGESSCHEMA = 'STATICPAGESSCHEMA'
        $this.STATICPAGESSERVER = 'STATICPAGESSERVER'
        $this.STATICPAGESPORT = 'STATICPAGESPORT'
    }

    [object] jinit_InitializerData_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitializerData()
        return $this
    }
    static [object] getInstance_0() {
        return [InitializerData]::instance
        return $null
    }
    [object] getJdbcDriverSolutionInfo_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>')
        $stringBuffer.append_1('1. A JDBC driver you specified is not in your classpath.<br/>')
        $stringBuffer.append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>')
        $stringBuffer.append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>')
        $stringBuffer.append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>')
        $stringBuffer.append_1('2. The JDBC driver you specified does not exit.<br/>')
        $stringBuffer.append_1('Solution: Get a JDBC driver. <br/>')
        $stringBuffer.append_1('3. The JDBC driver you specified is not valid.<br/>')
        $stringBuffer.append_1('Solution: Use a valid JDBC driver.<p/>')
        return $stringBuffer.toString_0()
        return $null
    }
}


