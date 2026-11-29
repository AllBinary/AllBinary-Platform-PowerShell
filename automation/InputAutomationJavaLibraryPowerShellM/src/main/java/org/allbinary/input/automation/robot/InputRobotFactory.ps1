# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot

class InputRobotFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $hashtable = $null
    [object] $helpSetListenerInterface = $null
    static [object] $inputRobotFactory = $null

    static InputRobotFactory() {
        [InputRobotFactory]::inputRobotFactory = [InputRobotFactory]::new().jinit_InputRobotFactory_0()
    }

    [void] initFields_InputRobotFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    static [object] getInstance_0() {
        return [InputRobotFactory]::inputRobotFactory
        return $null
    }
    [object] jinit_InputRobotFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputRobotFactory()
        try {
            $graphenv = [GraphicsEnvironment]::getLocalGraphicsEnvironment_0()
            $screens = $graphenv.getScreenDevices_0()
            $inputRobotInterface = $null
            $i = 0
            for (; ($i -lt $screens.Length); $i++) {
                $inputRobotInterface = [InputRobot]::new().jinit_InputRobot_1($screens[$i])
                $this.logUtil.putF_3(('Adding Robot: ' + $inputRobotInterface.getName_0()), $this, 'getRobots')
                $this.get_0().put_2($inputRobotInterface.getName_0(), $inputRobotInterface)
            }
            $this.logUtil.putF_3(('Number Of Robots: ' + [JR]::str($this.hashtable.size_0())), $this, 'getRobots')
        } catch {
            $jcaughtN70264 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70264, [Exception])) {
                $e = $jcaughtN70264
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR)
            } else {
                throw $jcaughtN70264
            }
        }
        return $this
    }
    [void] addListener_1($helpSetListenerInterface_l) {
        $this.helpSetListenerInterface = $helpSetListenerInterface_l
    }
    [void] add_1($inputRobotInterface) {
        $this.logUtil.putF_3(('Adding InputRobotInterface: ' + $inputRobotInterface.getName_0()), $this, 'add')
        $this.get_0().put_2($inputRobotInterface.getName_0(), $inputRobotInterface)
        $helpSet = $inputRobotInterface.getHelpSet_0()
        if ((-not [JR]::isNull($this.helpSetListenerInterface))) {
            if ((-not [JR]::isNull($helpSet))) {
                if ((-not [JavaHelpSetNotifier]::isNotified_1($helpSet))) {
                    $helpSetEvent = [HelpSetEvent]::new().jinit_HelpSetEvent_3($this, $helpSet, [HelpSetEvent]::HELPSET_ADDED)
                    $this.helpSetListenerInterface.helpSetAdded_1($helpSetEvent)
                }
            } else {
                $this.logUtil.putF_3(('Null HelpSet For: ' + $inputRobotInterface.getName_0()), $this, 'add')
            }
        } else {
            $this.logUtil.putF_3('No HelpSet Listener', $this, 'add')
        }
    }
    [void] loadLibraries_0() {
        $set = $this.get_0().keySet_0()
        $this.logUtil.putF_3('Loading Libraries', $this, 'loadLibraries')
        $nameArray = $set.toArray_0()
        $size = $nameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $inputRobotInterface = [InputRobotFactory]::getInstance_0().get_1($nameArray[$index])
            [InputRobotFactory]::loadLibrary_1($inputRobotInterface)
        }
    }
    static [void] loadLibraries_1($collection) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $logUtil_l.putF_3('Loading Libraries', 'InputRobotFactory', 'loadLibraries')
        $iterator = $collection.iterator_0()
        while ($iterator.hasNext_0()) {
            [InputRobotFactory]::loadLibrary_1($iterator.next_0())
        }
    }
    static [void] loadLibrary_1($inputRobotInterface) {
        $logUtil_l = [LogUtil]::getInstance_0()
        if ([InterfaceUtil]::isImplemented_2([SecuredNativeLibraryInterface], $inputRobotInterface)) {
            $logUtil_l.putF_3(('Loading Library: ' + $inputRobotInterface.getName_0()), 'InputRobotFactory', 'loadLibraries')
            $securedNativeLibraryInterface = $inputRobotInterface
            $securedNativeLibraryInterface.load_0()
        }
    }
    [void] unloadLibraries_0() {
        $this.logUtil.putF_3('Unloading Libraries', $this, 'unloadLibraries')
        $set = $this.get_0().keySet_0()
        $inputRobotInterface = $null
        $inputRobotArray = $set.toArray_0()
        $size = $inputRobotArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $inputRobotInterface = $this.get_1($inputRobotArray[$index])
            if ([InterfaceUtil]::isImplemented_2([SecuredNativeLibraryInterface], $inputRobotInterface)) {
                $this.logUtil.putF_3(('Unloading Library: ' + $inputRobotInterface.getName_0()), $this, 'unloadLibraries')
                $securedNativeLibraryInterface = $inputRobotInterface
                $securedNativeLibraryInterface.unload_0()
            }
        }
    }
    [object] get_0() {
        return $this.hashtable
        return $null
    }
    [object] get_1($name) {
        $this.logUtil.putF_3(('Getting Robot: ' + $name), $this, 'getRobots')
        return $this.hashtable.get_1($name)
        return $null
    }
}


