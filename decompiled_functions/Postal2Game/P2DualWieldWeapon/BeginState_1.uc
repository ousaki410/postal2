Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.EquipDualWielding.BeginState'
function BeginState()
{
	ChangeWeaponHoldStyle();
	PlaySelect();
	// End:0x5A
	if(__NFUN_119__(LeftWeapon, none))
	{
		// End:0x46
		if(bDualWielding)
		{
			LeftWeapon.BringUp();
			LeftWeapon.AttachToPawn(Instigator);			
		}
		else
		{
			LeftWeapon.DetachFromPawn(Instigator);
		}
	}
	SetLeftArmVisibility();
	return;
}
