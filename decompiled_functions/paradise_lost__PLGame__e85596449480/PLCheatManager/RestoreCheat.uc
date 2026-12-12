Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.RestoreCheat'
exec function RestoreCheat()
{
	local string CheatToRestore;

	super.RestoreCheat(CheatToRestore);
	// End:0x41
	if(__NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.DidPlayerCheat()))
	{
		return;
	}
	// End:0xD5
	if(__NFUN_122__(CheatToRestore, "FunzerkingKicksAss"))
	{
		P2Player(Outer).bCheatDualWield = true;
		Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
		// End:0xD5
		if(__NFUN_119__(Weap, none))
		{
			Weap.SetupDualWielding();
			// End:0xD5
			if(__NFUN_129__(Weap.bDualWielding))
			{
				Weap.__NFUN_113__('ToggleDualWielding');
			}
		}
	}
	return;
}
