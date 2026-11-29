# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env

class RuntimeEnvironmentVariables : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_RuntimeEnvironmentVariables() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_RuntimeEnvironmentVariables_0() {
        $this.jinit_JObject_0()
        $this.initFields_RuntimeEnvironmentVariables()
        return $this
    }
    [object] getTest1_0() {
        return [JSystem]::getProperty_1('java.java.home')
        return $null
    }
    [object] getVariable_1($var) {
        $environmentVariables = $this.get_0()
        return $environmentVariables.getProperty_1($var)
        return $null
    }
    [object] get_0() {
        try {
            $process = $null
            $environmentVariables = [Properties]::new().jinit_Properties_0()
            $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
            $osName = $operatingSystemInterface.getName_0()
            $linuxCommand = 'env'
            $windowsCommand = 'cmd.exe /c set'
            $solarisCommand = $linuxCommand
            $operatingSystems = [OperatingSystems]::getInstance_0()
            if (($osName.compareTo_1($operatingSystems.LINUX) -eq 0)) {
                $process = [Runtime]::getRuntime_0().exec_1($linuxCommand)
            } elseif (($osName.indexOf_1($operatingSystems.WINDOWS) -ge 0)) {
                $process = [Runtime]::getRuntime_0().exec_1($windowsCommand)
            } elseif (($osName.compareTo_1($operatingSystems.SOLARIS) -eq 0)) {
                $process = [Runtime]::getRuntime_0().exec_1($solarisCommand)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            }
            $processInputStreamReader = [InputStreamReader]::new().jinit_InputStreamReader_1($process.getInputStream_0())
            $bufferedReader = [BufferedReader]::new().jinit_BufferedReader_1($processInputStreamReader)
            $keyValuePair = $null
            while ((-not [JR]::isNull((($keyValuePair = $bufferedReader.readLine_0()))))) {
                $index = $keyValuePair.indexOf_1(61)
                $key = $keyValuePair.substring_2(0, $index)
                $value = $keyValuePair.substring_1([JR]::i32($index + 1))
                $environmentVariables.put_2($key, $value)
            }
            return $environmentVariables
        } catch {
            $jcaughtN69617 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69617, [Exception])) {
                $e = $jcaughtN69617
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'get()', $e)
            }
            return $null
            } else {
                throw $jcaughtN69617
            }
        }
        return $null
    }
    [object] getTempDir_0() {
        try {
            return [JSystem]::getProperty_1('java.io.tmpdir')
        } catch {
            $jcaughtN70876 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70876, [Exception])) {
                $e = $jcaughtN70876
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getTempDir()', $e)
            }
            return $null
            } else {
                throw $jcaughtN70876
            }
        }
        return $null
    }
    [object] getLibraryPath_0() {
        try {
            return [JSystem]::getProperty_1('java.library.path')
        } catch {
            $jcaughtN71113 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71113, [Exception])) {
                $e = $jcaughtN71113
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getLibraryPath()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71113
            }
        }
        return $null
    }
    [object] getClassPath_0() {
        try {
            return [JSystem]::getProperty_1('java.class.path')
        } catch {
            $jcaughtN71350 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71350, [Exception])) {
                $e = $jcaughtN71350
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getClassPath()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71350
            }
        }
        return $null
    }
    [void] updateLibraryPath_1($libPath) {
        try {
            $existingPath = $this.getLibraryPath_0()
            [JSystem]::setProperty_2('java.library.path', (($libPath + ':') + $existingPath))
        } catch {
            $jcaughtN71587 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71587, [Exception])) {
                $e = $jcaughtN71587
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateLibraryPath()', $e)
            }
            } else {
                throw $jcaughtN71587
            }
        }
    }
    [object] getUserHome_0() {
        try {
            return [JSystem]::getProperty_1('user.home')
        } catch {
            $jcaughtN71905 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71905, [Exception])) {
                $e = $jcaughtN71905
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getUserHome()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71905
            }
        }
        return $null
    }
    [object] getUserDir_0() {
        try {
            return [JSystem]::getProperty_1('user.dir')
        } catch {
            $jcaughtN72142 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72142, [Exception])) {
                $e = $jcaughtN72142
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getUserDir()', $e)
            }
            return $null
            } else {
                throw $jcaughtN72142
            }
        }
        return $null
    }
    [void] set_0() {
        try {
        } catch {
            $jcaughtN72379 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72379, [Exception])) {
                $e = $jcaughtN72379
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'get()', $e)
            }
            } else {
                throw $jcaughtN72379
            }
        }
    }
    [void] setVariable_2($var, $val) {
        try {
            $process = $null
            $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
            $operatingSystems = [OperatingSystems]::getInstance_0()
            $osName = $operatingSystemInterface.getName_0()
            $windowsCommand = ((('cmd.exe /c set' + $var) + '=') + $val)
            if (($osName.compareTo_1($operatingSystems.LINUX) -eq 0)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            } elseif (($osName.indexOf_1($operatingSystems.WINDOWS) -ge 0)) {
                $process = [Runtime]::getRuntime_0().exec_1($windowsCommand)
            } elseif (($osName.compareTo_1($operatingSystems.SOLARIS) -eq 0)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            }
        } catch {
            $jcaughtN72574 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72574, [Exception])) {
                $e = $jcaughtN72574
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setVariable()', $e)
            }
            } else {
                throw $jcaughtN72574
            }
        }
    }
}


