# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator

class IdGeneratorEntityFactory : JObject {

    [void] initFields_IdGeneratorEntityFactory() {
    }
    [object] jinit_IdGeneratorEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_IdGeneratorEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        try {
            return [IdGeneratorEntity]::new().jinit_IdGeneratorEntity_0()
        } catch {
            $jcaughtN70355 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70355, [Exception])) {
                $e = $jcaughtN70355
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil.put_4($commonStrings.EXCEPTION, 'ServerLicenseRequestEntityFactory', $commonStrings.GET_INSTANCE, $e)
            return $null
            } else {
                throw $jcaughtN70355
            }
        }
        return $null
    }
}


