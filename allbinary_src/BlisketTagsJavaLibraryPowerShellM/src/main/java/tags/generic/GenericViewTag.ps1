# Generated Code Do Not Modify
# package tags.generic

class GenericViewTag : TransformTag {
    [object] $logUtil = $null
    [object] $output = $null
    [object] $file = $null

    [void] initFields_GenericViewTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericViewTag_0() {
        $this.jinit_TransformTag_0()
        $this.initFields_GenericViewTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] setOutput_1($value) {
        $this.output = $value
        $this.getPropertiesHashMap_0().put_2([InputOutputTypeData]::getInstance_0().NAME, $this.output)
    }
    [void] setFile_1($value) {
        $this.file = $value
        $this.getPropertiesHashMap_0().put_2([InputOutputTypeData]::getInstance_0().FILE, $this.file)
    }
}


