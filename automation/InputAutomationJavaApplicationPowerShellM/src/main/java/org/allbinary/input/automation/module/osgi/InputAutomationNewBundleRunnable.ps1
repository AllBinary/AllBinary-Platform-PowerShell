# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi

class InputAutomationNewBundleRunnable : JObject {
    static [string] $jinterfaces = ' RunnableInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputAutomationBundleActivator = $null
    [object] $running = $false
    [object] $fileBasicArrayList = $null
    static [object] $FILE = 'file:'
    static [object] $JAR_DIR_PROP = 'org.knopflerfish.gosg.jars'
    static [object] $INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = 'ia/auto'
    static [object] $MODULES_START_LEVEL = 8

    [void] initFields_InputAutomationNewBundleRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationNewBundleRunnable_1($inputAutomationBundleActivator_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationNewBundleRunnable()
        $this.inputAutomationBundleActivator = $inputAutomationBundleActivator_l
        $this.fileBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] setThread_1($thread) {
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] updateModules_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'updateModules')
        $list = $this.findNewModules_0()
        $size = $list.size_0()
        $bundle = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bundle = $this.install_1($list.get_1($index))
            if ((-not [JR]::isNull($bundle))) {
                $bundle.start_1([InputAutomationNewBundleRunnable]::MODULES_START_LEVEL)
            }
        }
    }
    [object] getAllJarSymbolicNameHashMap_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getAllJarSymbolicNameHashMap')
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $jarFileBasicArrayList = $this.getJarModuleFileBasicArrayList_0()
        $this.logUtil.putF_3(('Jar Module Files: ' + [JR]::str($jarFileBasicArrayList)), $this, 'getAllJarSymbolicNameHashMap')
        $size = $jarFileBasicArrayList.size_0()
        $file_l = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $file_l = $jarFileBasicArrayList.get_1($index)
            if ((-not $file_l.isDirectory_0())) {
                $fileInputStream = [FileInputStream]::new().jinit_FileInputStream_1($file_l)
                $jarInputStream = [JarInputStream]::new().jinit_JarInputStream_1($fileInputStream)
                $manifest = $jarInputStream.getManifest_0()
                if (([JR]::isNull($manifest))) {
                } else {
                    $symbolicName = $manifest.getMainAttributes_0().getValue_1([Constants]::BUNDLE_SYMBOLICNAME)
                    if ((-not [JR]::isNull($symbolicName))) {
                        $hashMap.put_2($symbolicName, [URL]::new().jinit_URL_1(([InputAutomationNewBundleRunnable]::FILE + $file_l.getAbsolutePath_0())))
                    }
                }
            }
        }
        return $hashMap
        return $null
    }
    [object] getJarModuleFileBasicArrayList_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getJarModuleFileBasicArrayList')
        $baseJarPath = [JSystem]::getProperty_1([InputAutomationNewBundleRunnable]::JAR_DIR_PROP)
        if ($baseJarPath.startsWith_1([InputAutomationNewBundleRunnable]::FILE)) {
            $baseJarPath = $baseJarPath.substring_1([InputAutomationNewBundleRunnable]::FILE.length_0())
        }
        $jarFileFilter = [BasicFileFilterUtil]::getInstance_1('.jar')
        $path = ($baseJarPath + [InputAutomationNewBundleRunnable]::INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
        $this.logUtil.putF_3(('Path: ' + $path), $this, 'getJarModuleFileBasicArrayList')
        $file_l = [File]::new().jinit_File_1($path)
        $this.logUtil.putF_3(((('File: ' + $file_l.getAbsolutePath_0()) + ' isDirectory: ') + [JR]::str($file_l.isDirectory_0())), $this, 'getJarModuleFileBasicArrayList')
        return [SubDirectory]::getInstance_0().search_2($jarFileFilter, [FileWrapperUtil]::wrapFile_1($file_l))
        return $null
    }
    [object] getInstalledJarSymbolicNameBasicArrayList_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstalledJarSymbolicNameBasicArrayList')
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $bundleContext = [InputAutomationBundleActivator]::getBundleContext_0()
        $bundleArray = $bundleContext.getBundles_0()
        if ((-not [JR]::isNull($bundleArray))) {
            $this.logUtil.putF_3(('bundleArray: ' + [JR]::str($bundleArray.Length)), $this, 'getInputAutomationModuleServices')
            $index = 0
            for (; ($index -lt $bundleArray.Length); $index++) {
                $bundle = $bundleArray[$index]
                $vector.add_1($bundle.getSymbolicName_0())
            }
        }
        return $vector
        return $null
    }
    [object] isInstalled_1($symbolicName) {
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + $symbolicName), $this, 'isInstalled')
        $list = $this.getInstalledJarSymbolicNameBasicArrayList_0()
        $size = $list.size_0()
        $nextSymbolicName = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextSymbolicName = $list.get_1($index)
            if (($nextSymbolicName.compareTo_1($symbolicName) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] findNewModules_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'findNewModules')
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $hashMap = $this.getAllJarSymbolicNameHashMap_0()
        $this.logUtil.putF_3(('All: ' + [JR]::str($hashMap)), $this, 'findNewModules')
        $set = $hashMap.keySet_0()
        $symbolicNameArray = $set.toArray_0()
        $size = $symbolicNameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $symbolicName = $symbolicNameArray[$index]
            if ((-not $this.isInstalled_1($symbolicName))) {
                $vector.add_1($hashMap.get_1($symbolicName))
            }
        }
        return $vector
        return $null
    }
    [object] install_1($url) {
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + [JR]::str($url)), $this, 'install')
        $bundleContext = [InputAutomationBundleActivator]::getBundleContext_0()
        return $bundleContext.installBundle_1($url.toString_0())
        return $null
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            while ($this.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0()
                $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
                $this.updateModules_0()
                break
            }
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN77095 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77095, [Exception])) {
                $e = $jcaughtN77095
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN77095
            }
        }
    }
}


