# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class TrackedStrings : JObject {
    [object] $TARGET_PATH_WINDOWS = $null
    [object] $TARGET_PATH_UNIX = $null
    [object] $HTML_TEMP = $null
    [object] $APPLICATION = $null
    [object] $APP = $null
    [object] $GIT_COMMAND = $null
    [object] $CHANGE_DIRECTORY_OPTION = $null
    [object] $LIST_FILES_COMMAND = $null
    [object] $ERROR_UNMATCH_OPTION = $null
    [object] $PATHSPEC_SEPARATOR = $null
    [object] $SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = $null
    static [object] $instance = $null

    static TrackedStrings() {
        [TrackedStrings]::instance = [TrackedStrings]::new().jinit_TrackedStrings_0()
    }

    [void] initFields_TrackedStrings() {
        $this.TARGET_PATH_WINDOWS = "\target\"
        $this.TARGET_PATH_UNIX = '/target/'
        $this.HTML_TEMP = 'HTMLTemp'
        $this.APPLICATION = 'Application'
        $this.APP = "\app"
        $this.GIT_COMMAND = 'git'
        $this.CHANGE_DIRECTORY_OPTION = '-C'
        $this.LIST_FILES_COMMAND = 'ls-files'
        $this.ERROR_UNMATCH_OPTION = '--error-unmatch'
        $this.PATHSPEC_SEPARATOR = '--'
        $this.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = '-z'
    }

    [object] jinit_TrackedStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_TrackedStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [TrackedStrings]::instance
        return $null
    }
}


