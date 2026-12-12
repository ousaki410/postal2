Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.UseZipper'
exec function UseZipper()
{
	local float f;

	// End:0x2B
	if(__NFUN_132__(__NFUN_114__(P2Pawn(Pawn), none), P2Pawn(Pawn).bPlayerStarting))
	{
		return;
	}
	// End:0x45
	if(__NFUN_114__(Level.Pauser, PlayerReplicationInfo))
	{
		return;
	}
	// End:0x59
	if(Pawn.PressingFire())
	{
		return;
	}
	// End:0xA0
	if(__NFUN_114__(P2Pawn(Pawn).MyUrethra, none))
	{
		__NFUN_231__(__NFUN_112__("I'm a p2pawn and I have no urethra ", string(self)));
		return;
	}
	// End:0x152
	if(__NFUN_119__(Pawn.Weapon, P2Pawn(Pawn).MyUrethra))
	{
		// End:0x11B
		if(__NFUN_119__(Pawn.Weapon, none))
		{
			LastWeaponGroupPee = int(Pawn.Weapon.InventoryGroup);
			LastWeaponOffsetPee = int(Pawn.Weapon.GroupOffset);			
		}
		else
		{
			LastWeaponGroupPee = 1;
			LastWeaponOffsetPee = 0;
		}
		SwitchToThisWeapon(int(Class'Inventory.UrethraWeapon'.default.InventoryGroup), int(Class'Inventory.UrethraWeapon'.default.GroupOffset));		
	}
	else
	{
		// End:0x18E
		if(__NFUN_129__(P2Pawn(Pawn).MyUrethra.__NFUN_281__('NormalFire')))
		{
			bPee = 0;
			SwitchToThisWeapon(LastWeaponGroupPee, LastWeaponOffsetPee);
		}
	}
	return;
}
