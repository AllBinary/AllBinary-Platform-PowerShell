# Generated Code Do Not Modify
# package views.generic.user

class UsersView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $userVector = $null

    [void] initFields_UsersView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UsersView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_UsersView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $usersNode = $document.createElement_1([UsersData]::NAME)
            $size = $this.userVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $userInterface = $this.userVector.get_1($index)
                if ((-not [JR]::isNull($userInterface))) {
                    $node = [UserDomNode]::new().jinit_UserDomNode_1($userInterface).toXmlNode_1($document)
                    $usersNode.appendChild_1($node)
                } else {
                    $this.logUtil.putF_3('UserHelper', $this, 'toXmlNode')
                }
            }
            return $usersNode
        } catch {
            $jcaughtN73411 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73411, [Exception])) {
                $e = $jcaughtN73411
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN73411
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN74124 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74124, [Exception])) {
                $e = $jcaughtN74124
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74124
            }
        }
        return $null
    }
}


