# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class AbeFactory : JObject {
    [object] $logUtil = $null
    [object] $useCustomLoader = $false
    static [object] $instance = $null

    static AbeFactory() {
        [AbeFactory]::instance = [AbeFactory]::new().jinit_AbeFactory_0()
    }

    [void] initFields_AbeFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.useCustomLoader = $false
    }
    static [object] getInstance_0() {
        return [AbeFactory]::instance
        return $null
    }
    [object] jinit_AbeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeFactory()
        return $this
    }
    [object] getInstance_2($abeClientInformation, $className) {
        try {
            return $this.getClass_2($abeClientInformation, $className).newInstance_0()
        } catch {
            $jcaughtN69510 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69510, [LicensingException])) {
                $e = $jcaughtN69510
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(('Failure for: ' + $className), $this, 'getInstance(classname)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69510, [Exception])) {
                $e = $jcaughtN69510
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(('Failure for: ' + $className), $this, 'getInstance(classname)', $e)
            }
            return $null
            } else {
                throw $jcaughtN69510
            }
        }
        return $null
    }
    [object] getInstance_4($abeClientInformation, $className, $classes, $params) {
        $constructor = $null
        try {
            $parent = [WebappClassLoaderInfo]::getLoader_0()
            if ($this.useCustomLoader) {
                $loader = [AbeClassLoader]::new().jinit_AbeClassLoader_2($parent, [AbKeys]::getInstance_0().getKey_2($abeClientInformation, $className))
                $myClass = $loader.loadClass_1($className)
                $constructor = $myClass.getConstructor_1($classes)
                return $constructor.newInstance_1($params)
            } else {
                $myClass = $parent.loadClass_1($className)
                $constructor = $myClass.getConstructor_1($classes)
                return $constructor.newInstance_1($params)
            }
        } catch {
            $jcaughtN70011 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70011, [LicensingException])) {
                $e = $jcaughtN70011
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Failure for: ')
                $stringBuffer.append_1($className)
                $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
                $stringBuffer.append_1([ConstructorUtil]::view_2($constructor, [CommonSeps]::getInstance_0().NEW_LINE))
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'getInstance(className,params)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70011, [Exception])) {
                $e = $jcaughtN70011
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Failure for: ')
                $stringBuffer.append_1($className)
                $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
                $stringBuffer.append_1([ConstructorUtil]::view_2($constructor, [CommonSeps]::getInstance_0().NEW_LINE))
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'getInstance(className,params)', $e)
            }
            return $null
            } else {
                throw $jcaughtN70011
            }
        }
        return $null
    }
    [object] getClass_2($abeClientInformation, $className) {
        try {
            $parent = [WebappClassLoaderInfo]::getLoader_0()
            if ($this.useCustomLoader) {
                $loader = [AbeClassLoader]::new().jinit_AbeClassLoader_2($parent, [AbKeys]::getInstance_0().getKey_2($abeClientInformation, $className))
                $c = $loader.loadClass_1($className)
                return $c
            } else {
                $c = $parent.loadClass_1($className)
                return $c
            }
        } catch {
            $jcaughtN71338 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71338, [LicensingException])) {
                $e = $jcaughtN71338
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(('Failure for: ' + $className), $this, 'getClass(className)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71338, [Exception])) {
                $e = $jcaughtN71338
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LOADERERROR)) {
                $this.logUtil.put_4(('Failure for: ' + $className), $this, 'getClass(className)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71338
            }
        }
        return $null
    }
}


