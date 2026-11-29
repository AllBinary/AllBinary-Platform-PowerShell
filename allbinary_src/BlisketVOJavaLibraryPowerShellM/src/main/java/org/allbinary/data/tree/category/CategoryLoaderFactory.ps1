# Generated Code Do Not Modify
# package org.allbinary.data.tree.category

class CategoryLoaderFactory : JObject {

    [void] initFields_CategoryLoaderFactory() {
    }
    [object] jinit_CategoryLoaderFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryLoaderFactory()
        return $this
    }
    static [object] getInstance_1($categoryFactoryInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [CategoryLoader]::new().jinit_CategoryLoader_1($categoryFactoryInterface)
        } catch {
            $jcaughtN68860 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68860, [Exception])) {
                $e = $jcaughtN68860
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'CategoryNodeFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68860
            }
        }
        return $null
    }
}


