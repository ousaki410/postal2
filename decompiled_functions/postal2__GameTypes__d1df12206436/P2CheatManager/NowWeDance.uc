Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.NowWeDance'
exec function NowWeDance()
{
	local @NULL Inv;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("NowWeDance", true)))
	{
		return;
	}
	Inv = MachineGunWeapon(P2Player(Outer).MyPawn.FindInventoryType(Class'Inventory.MachineGunWeapon'));
	// End:0xA1
	if(__NFUN_119__(Inv, none))
	{
		// End:0x90
		if(__NFUN_154__(int(Inv.ShootScissors), 0))
		{
			P2Player(Outer).CommentOnCheating();
			Inv.ShootScissors = 1;			
		}
		else
		{
			Inv.ShootScissors = 0;
		}
	}
	return;
}
