# Generated Code Do Not Modify
# package org.allbinary.business.installer

class InitDb : JObject {
    [object] $anyType = $null
    [object] $METHOD_CALL_GET_HOST_NAME = $null
    [object] $METHOD_CALL_ADD_USERS = $null
    [object] $METHOD_CALL_ADD_DATABASES = $null
    [object] $METHOD_CALL_ADD_TABLES = $null
    [object] $METHOD_CALL_TEMP_MAIN_PATH = $null
    [object] $METHOD_CALL_MAIN_PATH = $null

    [void] initFields_InitDb() {
        $this.METHOD_CALL_GET_HOST_NAME = 'getHostName'
        $this.METHOD_CALL_ADD_USERS = 'addUsers'
        $this.METHOD_CALL_ADD_DATABASES = 'addDatabases'
        $this.METHOD_CALL_ADD_TABLES = 'addTables'
        $this.METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath'
        $this.METHOD_CALL_MAIN_PATH = 'useNormalMainPath'
    }
    [object] jinit_InitDb_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitDb()
        return $this
    }
    [object] jinit_InitDb_1($dbConnectionInfo) {
        $this.jinit_JObject_0()
        $this.initFields_InitDb()
        return $this
    }
    [void] setHelper_1($anyType_l) {
        $this.anyType = $anyType_l
    }
    [object] getHelper_0() {
        return $this.anyType
        return $null
    }
    [object] getHostName_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_GET_HOST_NAME, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result
        } catch {
            $jcaughtN67850 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67850, [Exception])) {
                $e = $jcaughtN67850
            return $null
            } else {
                throw $jcaughtN67850
            }
        }
        return $null
    }
    [object] addUsers_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_ADD_USERS, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN68119 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68119, [Exception])) {
                $e = $jcaughtN68119
            return $false
            } else {
                throw $jcaughtN68119
            }
        }
        return $null
    }
    [object] addDatabases_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_ADD_DATABASES, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN68393 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68393, [Exception])) {
                $e = $jcaughtN68393
            return $false
            } else {
                throw $jcaughtN68393
            }
        }
        return $null
    }
    [object] addTables_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_ADD_TABLES, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN68667 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68667, [Exception])) {
                $e = $jcaughtN68667
            return $false
            } else {
                throw $jcaughtN68667
            }
        }
        return $null
    }
    [object] useTemporaryMainPath_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_TEMP_MAIN_PATH, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN68941 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68941, [Exception])) {
                $e = $jcaughtN68941
            return $false
            } else {
                throw $jcaughtN68941
            }
        }
        return $null
    }
    [object] useNormalMainPath_0() {
        try {
            $dynamicClass = [JR]::getClass($this.anyType)
            $method = $dynamicClass.getMethod_2($this.METHOD_CALL_MAIN_PATH, $null)
            $result = $method.invoke_2($this.anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN69215 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69215, [Exception])) {
                $e = $jcaughtN69215
            return $false
            } else {
                throw $jcaughtN69215
            }
        }
        return $null
    }
}


