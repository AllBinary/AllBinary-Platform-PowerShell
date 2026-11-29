# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class AuthorizationTypeFactory : JObject {
    [object] $NONE = $null
    [object] $VOICE = $null
    [object] $RETINAL = $null
    [object] $IMAGE = $null
    [object] $DNA = $null
    [object] $PRINT = $null
    [object] $CHIP = $null
    static [object] $instance = $null

    static AuthorizationTypeFactory() {
        [AuthorizationTypeFactory]::instance = [AuthorizationTypeFactory]::new().jinit_AuthorizationTypeFactory_0()
    }

    [void] initFields_AuthorizationTypeFactory() {
        $this.NONE = [AuthorizationType]::new().jinit_AuthorizationType_1('None')
        $this.VOICE = [AuthorizationType]::new().jinit_AuthorizationType_1('Voice')
        $this.RETINAL = [AuthorizationType]::new().jinit_AuthorizationType_1('Retinal')
        $this.IMAGE = [AuthorizationType]::new().jinit_AuthorizationType_1('Image')
        $this.DNA = [AuthorizationType]::new().jinit_AuthorizationType_1('DNA')
        $this.PRINT = [AuthorizationType]::new().jinit_AuthorizationType_1('Print')
        $this.CHIP = [AuthorizationType]::new().jinit_AuthorizationType_1('Chip')
    }

    [object] jinit_AuthorizationTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AuthorizationTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AuthorizationTypeFactory]::instance
        return $null
    }
}


