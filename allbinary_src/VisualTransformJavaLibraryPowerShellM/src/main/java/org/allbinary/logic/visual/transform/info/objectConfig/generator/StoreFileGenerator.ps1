# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

class StoreFileGenerator : TransformInfoObjectConfigGenerator {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $output = $null
    [object] $fileAbPath = $null
    [object] $file = $null

    [void] initFields_StoreFileGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_StoreFileGenerator_1($transformInfoInterface) {
        $this.jinit_TransformInfoObjectConfigGenerator_0()
        $this.initFields_StoreFileGenerator()
        $httpTransformInfoInterface = $transformInfoInterface
        $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
        $stringBuffer.append_1($weblisketSession.getStoreName_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $abPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $fileName = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1([InputOutputTypeData]::getInstance_0().FILE)
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($fileName)) {
            $transformInfoHttpStoreInterface = $transformInfoInterface
            $fileName = $transformInfoInterface.getName_0().substring_1([JR]::i32($transformInfoHttpStoreInterface.getStoreName_0().length_0() + 1))
            $outputMappingHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $outputMappingHashMap.put_2([TransformInfosData]::getInstance_0().PREVIEW, 'Preview')
            $outputMappingHashMap.put_2([TransformInfosData]::getInstance_0().SMALL_PREVIEW, 'SmallPreview')
            $outputMappingHashMap.put_2([CommonSeps]::getInstance_0().SPACE, [StringUtil]::getInstance_0().EMPTY_STRING)
            $replace = [Replace]::new().jinit_Replace_1($outputMappingHashMap)
            $fileName = $replace.all_1($fileName)
        }
        if ($stringValidationUtil.isEmpty_1($fileName)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('TransformInfoObjectConfigGenerator FileName Not Specified'))
        }
        $tempOutput = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1([InputOutputTypeData]::getInstance_0().NAME)
        if ($stringValidationUtil.isEmpty_1($tempOutput)) {
            $tempOutput = [InputOutputTypeData]::getInstance_0().DEFAULT
        }
        $this.output = $tempOutput
        if ($stringValidationUtil.isEmpty_1($this.output)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('TransformInfoObjectConfigGenerator Output=extension Not Specified'))
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($fileName)
        $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
        $stringBuffer.append_1($this.output)
        $abPath = [AbPath]::new().jinit_AbPath_2($abPath.toString_0(), $stringBuffer.toString_0())
        $this.fileAbPath = $abPath
        $this.file = [AbFile]::createAbFileFromAbPath_1($this.fileAbPath)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('File: ' + $this.fileAbPath.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] process_1($input_) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3('Processing', $this, $this.commonStrings.PROCESS)
        }
        if ((-not $this.file.exists_0())) {
            $this.file.createNewFile_0()
        }
        if ($this.file.exists_0()) {
            $inputStream = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($input_.getBytes_0())
            [FileUtil]::getInstance_0().write_2($inputStream, $this.file)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Could Not Create: ' + $this.fileAbPath.toString_0())))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3('Processed', $this, $this.commonStrings.PROCESS)
        }
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
}


