# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class AbeClassLoader : ClassLoader {
    [object] $logUtil = $null
    [object] $abCryptUtil = $null
    [object] $LOAD_CLASS = $null
    [object] $ENCRYPTED_EXTENSION = $null
    [object] $key = $null
    static [object] $classes = $null
    static [object] $PATH = $null

    static AbeClassLoader() {
        [AbeClassLoader]::classes = [StdUtil]::getInstance_0().createHashMap_0()
    }

    [void] initFields_AbeClassLoader() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abCryptUtil = [AbCryptUtil]::getInstance_0()
        $this.LOAD_CLASS = 'loadClass'
        $this.ENCRYPTED_EXTENSION = ([AbPathData]::getInstance_0().EXTENSION_SEP + 'abc')
    }
    [object] jinit_AbeClassLoader_2($parent, $key_l) {
        $this.jinit_ClassLoader_1($parent)
        $this.initFields_AbeClassLoader()
        $this.key = $key_l
        [AbeClassLoader]::PATH = ([URLGLOBALS]::getWebappPath_0() + 'WEB-INF/classes/')
        return $this
    }
    [object] findLoadedClass1_1($name) {
        return [AbeClassLoader]::classes.get_1($name)
        return $null
    }
    [object] loadClass_1($name) {
        return $this.loadClass_2($name, $false)
        return $null
    }
    [object] loadClass_2($name, $resolve) {
        $loadedWith = 'findLoadedClass1'
        $logBuffer = [LogBuffer]::new().jinit_LogBuffer_0()
        try {
            $myClass = $this.findLoadedClass1_1($name)
            if (([JR]::isNull($myClass))) {
                try {
                    $loadedWith = 'super.loadClass'
                    $normalClass = ([ClassLoader]$this).loadClass_2($name, $resolve)
                    if ((-not [JR]::isNull($normalClass))) {
                        return $normalClass
                    }
                } catch {
                    $jcaughtN71322 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN71322, [ClassNotFoundException])) {
                        $e = $jcaughtN71322
                    $logBuffer.add_1([LogFactory]::getInstance_4(((('Failed to Load Class: ' + $name) + "`nwith: ") + $loadedWith), $this, $this.LOAD_CLASS, $e))
                    } elseif ([JR]::instanceOf($jcaughtN71322, [Exception])) {
                        $e = $jcaughtN71322
                    $logBuffer.add_1([LogFactory]::getInstance_4(((('Failed to Load Class: ' + $name) + "`nwith: ") + $loadedWith), $this, $this.LOAD_CLASS, $e))
                    } elseif ([JR]::instanceOf($jcaughtN71322, [NoClassDefFoundError])) {
                        $e = $jcaughtN71322
                    $logBuffer.add_1([LogFactory]::getInstanceF_3(((('NoClassDefFoundError Failed Loaded Class: ' + $name) + "`nwith: ") + $loadedWith), $this, $this.LOAD_CLASS))
                    } else {
                        throw $jcaughtN71322
                    }
                }
                $classBytes = $this.loadClassBytesFromFile_1($name)
                if (([JR]::isNull($classBytes))) {
                    throw [JR]::throwable([ClassNotFoundException]::new().jinit_ClassNotFoundException_1(((('My Bytes not loaded for: ' + $name) + "`nwith: ") + 'loadClassBytes')))
                }
                $myClass = $this.defineClass_4($name, $classBytes, 0, $classBytes.Length)
                if (([JR]::isNull($myClass))) {
                    throw [JR]::throwable([ClassNotFoundException]::new().jinit_ClassNotFoundException_1(((('My Class Not Defineable for: ' + $name) + "`nwith: ") + 'loadClassBytes')))
                }
                [AbeClassLoader]::classes.put_2($name, $myClass)
            } else {
                $logBuffer.add_1([LogFactory]::getInstanceF_3(((('Already Loaded: ' + $name) + "`nwith: ") + $loadedWith), $this, $this.LOAD_CLASS))
            }
            $this.resolveClass_1($myClass)
            return $myClass
        } catch {
            $jcaughtN71135 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71135, [Exception])) {
                $e = $jcaughtN71135
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $logBuffer.logAll_0()
                $this.logUtil.put_4(((('Failure loading: ' + $name) + "`nwith: ") + $loadedWith), $this, $this.LOAD_CLASS, $e)
            }
            return $null
            } else {
                throw $jcaughtN71135
            }
        }
        return $null
    }
    [object] loadClassBytesFromFile_1($name) {
        $in = $null
        $cname = [StringUtil]::getInstance_0().EMPTY_STRING
        try {
            $cname = (([AbeClassLoader]::PATH + $name.replace_2(46, [AbPathData]::getInstance_0().SEPARATORCHAR)) + $this.ENCRYPTED_EXTENSION)
            $in = [FileInputStream]::new().jinit_FileInputStream_1($cname)
            $decrypted = $this.abCryptUtil.decrypt_2($in, $this.key)
            return $decrypted
        } catch {
            $jcaughtN72588 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72588, [IOException])) {
                $e = $jcaughtN72588
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(((('(Before LogBuffer Output) Failure loading Encrypted: ' + $name) + ' File: ') + $cname), 'AbeClassLoader', 'loadClassBytes', $e)
            }
            [StreamUtil]::getInstance_0().close_1($in)
            } elseif ([JR]::instanceOf($jcaughtN72588, [Exception])) {
                $e = $jcaughtN72588
            $loadedWith = 'loadClassBytes'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(((((('(Before LogBuffer Output) Failed to Loaded Class: ' + $name) + ' File: ') + $cname) + "`nwith: ") + $loadedWith), $this, 'loadClassBytes', $e)
            }
            } elseif ([JR]::instanceOf($jcaughtN72588, [NoClassDefFoundError])) {
                $e = $jcaughtN72588
            $loadedWith = 'loadClassBytes'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.putF_3(((((('(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ' + $name) + ' File: ') + $cname) + "`nwith: ") + $loadedWith), $this, 'loadClassBytes')
            }
            } else {
                throw $jcaughtN72588
            }
        }
        return $null
        return $null
    }
    [object] oldLoadClass_2($name, $resolve) {
        $loadedWith = 'findLoadedClass1'
        try {
            $myClass = $this.findLoadedClass1_1($name)
            if (([JR]::isNull($myClass))) {
                try {
                    $loadedWith = 'super.loadClass'
                    $normalClass = ([ClassLoader]$this).loadClass_2($name, $resolve)
                    if ((-not [JR]::isNull($normalClass))) {
                        return $normalClass
                    }
                } catch {
                    $jcaughtN73823 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN73823, [ClassNotFoundException])) {
                        $e = $jcaughtN73823
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADER)) {
                        $this.logUtil.putF_3(((('Failed Loaded Class: ' + $name) + ' with: ') + $loadedWith), $this, $this.LOAD_CLASS)
                    }
                    } elseif ([JR]::instanceOf($jcaughtN73823, [Exception])) {
                        $e = $jcaughtN73823
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADER)) {
                        $this.logUtil.putF_3(((('Failed Loaded Class: ' + $name) + ' with: ') + $loadedWith), $this, $this.LOAD_CLASS)
                    }
                    } elseif ([JR]::instanceOf($jcaughtN73823, [NoClassDefFoundError])) {
                        $e = $jcaughtN73823
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADER)) {
                        $this.logUtil.putF_3(((('Failed Loaded Class: ' + $name) + ' with: ') + $loadedWith), $this, $this.LOAD_CLASS)
                    }
                    } else {
                        throw $jcaughtN73823
                    }
                }
                $loadedWith = 'loadClassBytes'
                $classBytes = $this.loadClassBytesFromFile_1($name)
                if (([JR]::isNull($classBytes))) {
                    throw [JR]::throwable([ClassNotFoundException]::new().jinit_ClassNotFoundException_1(('Bytes not loaded for: ' + $name)))
                }
                $myClass = $this.defineClass_4($name, $classBytes, 0, $classBytes.Length)
                if (([JR]::isNull($myClass))) {
                    throw [JR]::throwable([ClassNotFoundException]::new().jinit_ClassNotFoundException_1(('Class Not Defineable for: ' + $name)))
                }
                [AbeClassLoader]::classes.put_2($name, $myClass)
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADER)) {
                    $this.logUtil.putF_3(((('Already Loaded: ' + $name) + ' with: ') + $loadedWith), $this, $this.LOAD_CLASS)
                }
            }
            $this.resolveClass_1($myClass)
            return $myClass
        } catch {
            $jcaughtN73590 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73590, [Exception])) {
                $e = $jcaughtN73590
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(('Failure loading: ' + $name), 'AbeClassLoader', $this.LOAD_CLASS, $e)
            }
            return $null
            } else {
                throw $jcaughtN73590
            }
        }
        return $null
    }
}


