Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SetWeaponUseability'
function SetWeaponUseability()
{
	local bool bUseable;

	Inv = Pawn.Inventory;
	J0x14:

	// End:0x7C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x65
		if(__NFUN_130__(__NFUN_114__(Inv.Class, WeapClass), __NFUN_119__(P2Weapon(Inv), none)))
		{
			P2Weapon(Inv).SetReadyForUse(bUseable);
			return;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
