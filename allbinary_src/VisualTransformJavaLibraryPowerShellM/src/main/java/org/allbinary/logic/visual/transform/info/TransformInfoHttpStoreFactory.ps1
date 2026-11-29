# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStoreFactory : JObject {
    static [string] $jinterfaces = ' TransformInfoFactoryInterface '
    static [object] $instance = $null

    static TransformInfoHttpStoreFactory() {
        [TransformInfoHttpStoreFactory]::instance = [TransformInfoHttpStoreFactory]::new().jinit_TransformInfoHttpStoreFactory_0()
    }

    [void] initFields_TransformInfoHttpStoreFactory() {
    }
    static [object] getInstance_0() {
        return [TransformInfoHttpStoreFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoHttpStoreFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoHttpStoreFactory()
        return $this
    }
    [object] getInstance_3($databaseHashMap, $propertiesHashMap, $pageContext) {
        return [TransformInfoHttpStore]::new().jinit_TransformInfoHttpStore_3($databaseHashMap, $propertiesHashMap, $pageContext)
        return $null
    }
}


