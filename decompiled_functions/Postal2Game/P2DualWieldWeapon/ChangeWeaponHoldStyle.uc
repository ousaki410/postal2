Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.ChangeWeaponHoldStyle'
function ChangeWeaponHoldStyle()
{
	// End:0x2D
	if(bDualWielding)
	{
		holdstyle = dualholdstyle;
		switchstyle = dualswitchstyle;
		firingstyle = dualfiringstyle;		
	}
	else
	{
		holdstyle = default.holdstyle;
		switchstyle = default.switchstyle;
		firingstyle = default.firingstyle;
	}
	Instigator.ChangeAnimation();
	return;
}
