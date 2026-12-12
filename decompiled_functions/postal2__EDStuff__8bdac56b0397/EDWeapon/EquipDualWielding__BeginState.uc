Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.EquipDualWielding.BeginState'
function BeginState()
{
	// End:0x10
	if(bDisableDualWielding)
	{
		__NFUN_113__('Idle');
	}
	ChangeWeaponHoldStyle();
	PlaySelect();
	// End:0x7E
	if(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.BringUp();
		LeftWeapon.AttachToPawn(Instigator);
		// End:0x7E
		if(__NFUN_119__(EDWeapon(LeftWeapon), none))
		{
			EDWeapon(LeftWeapon).FireMode = FireMode;
		}
	}
	SetLeftArmVisibility();
	return;
}
