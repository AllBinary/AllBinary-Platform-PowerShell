# Generated Code Do Not Modify
# package org.allbinary.business.backup

class BlisketBackupFactory : JObject {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    [object] $commonStrings = $null
    [object] $directory = $null
    static [object] $instance = $null

    static BlisketBackupFactory() {
        [BlisketBackupFactory]::instance = [BlisketBackupFactory]::new().jinit_BlisketBackupFactory_0()
    }

    [void] initFields_BlisketBackupFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
    }

    [object] jinit_BlisketBackupFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BlisketBackupFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BlisketBackupFactory]::instance
        return $null
    }
    [object] getFileBasicArrayList_1($pathString) {
        $path = [AbPath]::new().jinit_AbPath_2($pathString, $this.stringUtil.EMPTY_STRING)
        $file = [AbFile]::createAbFileFromAbPath_1($path)
        return $this.directory.search_2($file, $true)
        return $null
    }
    [void] backup_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'backup()')
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            $backupPath = $stringBuffer.toString_0()
            $path = [AbPath]::new().jinit_AbPath_2($backupPath, $this.stringUtil.EMPTY_STRING)
            $fileBasicArrayList = $this.getFileBasicArrayList_1($backupPath)
            $this.backup_2($fileBasicArrayList, ($path.toFileSystemString_0() + 'backup.zip'))
        } catch {
            $jcaughtN74352 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74352, [Exception])) {
                $e = $jcaughtN74352
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            } else {
                throw $jcaughtN74352
            }
        }
    }
    [void] backupViews_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'backupViews()')
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            $backupPath = $stringBuffer.toString_0()
            $path = [AbPath]::new().jinit_AbPath_2($backupPath, $this.stringUtil.EMPTY_STRING)
            $fileBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $storeFrontsEntity = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0()
            $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0()
            $size = $storeFrontNamesBasicArrayList.size_0()
            $nextStore = $null
            $viewsPath = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index)
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().VIEWS_PATH)
                $stringBuffer.append_1($nextStore)
                $viewsPath = $stringBuffer.toString_0()
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Backup Store Views: ')
                $stringBuffer.append_1($nextStore)
                $stringBuffer.append_1(' from: ')
                $stringBuffer.append_1($viewsPath)
                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, 'backupViews()')
                $fileBasicArrayList.addAllList_1($this.getFileBasicArrayList_1($viewsPath))
            }
            $this.backup_2($fileBasicArrayList, ($path.toFileSystemString_0() + 'backupViews.zip'))
        } catch {
            $jcaughtN74868 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74868, [Exception])) {
                $e = $jcaughtN74868
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backupViews()', $e)
            } else {
                throw $jcaughtN74868
            }
        }
    }
    [void] backupResources_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'backupResources()')
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            $backupPath = $stringBuffer.toString_0()
            $path = [AbPath]::new().jinit_AbPath_2($backupPath, $this.stringUtil.EMPTY_STRING)
            $fileBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $storeFrontsEntity = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0()
            $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0()
            $size = $storeFrontNamesBasicArrayList.size_0()
            $nextStore = $null
            $storeFrontInterface = $null
            $resourcesPath = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index)
                $storeFrontInterface = $storeFrontsEntity.getStoreFrontInterface_1($nextStore)
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0())
                $stringBuffer.append_1($storeFrontInterface.getCategoryPath_0())
                $resourcesPath = $stringBuffer.toString_0()
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Backup Store Resrouces: ')
                $stringBuffer.append_1($nextStore)
                $stringBuffer.append_1(' from: ')
                $stringBuffer.append_1($resourcesPath)
                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, 'backupResources()')
                $fileBasicArrayList.addAllList_1($this.getFileBasicArrayList_1($resourcesPath))
            }
            $this.backup_2($fileBasicArrayList, ($path.toFileSystemString_0() + 'backupResources.zip'))
        } catch {
            $jcaughtN76191 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76191, [Exception])) {
                $e = $jcaughtN76191
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backupResources()', $e)
            } else {
                throw $jcaughtN76191
            }
        }
    }
    [void] backupJsps_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'backupJsps()')
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            $backupPath = $stringBuffer.toString_0()
            $path = [AbPath]::new().jinit_AbPath_2($backupPath, $this.stringUtil.EMPTY_STRING)
            $fileBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $storeFrontsEntity = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0()
            $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0()
            $size = $storeFrontNamesBasicArrayList.size_0()
            $nextStore = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index)
                [PreLogUtil]::put_3(('Backup Store Jsps: ' + $nextStore), $this, 'backupJsps()')
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $stringBuffer.append_1($nextStore)
                $fileBasicArrayList.addAllList_1($this.getFileBasicArrayList_1($stringBuffer.toString_0()))
            }
            $this.backup_2($fileBasicArrayList, ($path.toFileSystemString_0() + 'backupJsps.zip'))
        } catch {
            $jcaughtN77585 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77585, [Exception])) {
                $e = $jcaughtN77585
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backupJsps()', $e)
            } else {
                throw $jcaughtN77585
            }
        }
    }
    [void] backup_2($fileBasicArrayList, $zipFile) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('ZipFile: ')
            $stringBuffer.append_1($zipFile)
            $stringBuffer.append_1(' BasicArrayList: ')
            $stringBuffer.appendint_1($fileBasicArrayList.size_0())
            [PreLogUtil]::put_3(('Creating Backup Zip File: ' + $stringBuffer.toString_0()), $this, 'backup()')
            [ZipFileUtil]::getInstance_0().create_2($zipFile, $fileBasicArrayList)
            $this.logUtil.putF_3('Created Backup Zip File', $this, 'backup()')
        } catch {
            $jcaughtN78651 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78651, [Exception])) {
                $e = $jcaughtN78651
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            } else {
                throw $jcaughtN78651
            }
        }
    }
}


