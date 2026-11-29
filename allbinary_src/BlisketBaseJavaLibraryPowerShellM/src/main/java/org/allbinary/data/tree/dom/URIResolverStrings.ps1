# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class URIResolverStrings : JObject {
    [object] $IMPORT_URL = $null
    [object] $ATTEMPT = $null
    [object] $BASE = $null
    [object] $NEW_PATH = $null
    [object] $NOTE = $null
    [object] $URL_GLOBAL = $null
    [object] $REQUIRED_EXTENSION = $null
    [object] $RESOLVE = $null
    static [object] $instance = $null

    static URIResolverStrings() {
        [URIResolverStrings]::instance = [URIResolverStrings]::new().jinit_URIResolverStrings_0()
    }

    [void] initFields_URIResolverStrings() {
        $this.IMPORT_URL = '/{import url}'
        $this.ATTEMPT = 'attempt to use xsl:import: href='
        $this.BASE = "`nBase= "
        $this.NEW_PATH = "`nNew path= "
        $this.NOTE = "`nNote: "
        $this.URL_GLOBAL = ' is a urlglobal'
        $this.REQUIRED_EXTENSION = "`nRequired Extension: "
        $this.RESOLVE = 'resolve'
    }

    [object] jinit_URIResolverStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_URIResolverStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [URIResolverStrings]::instance
        return $null
    }
}


