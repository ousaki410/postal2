Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.RestoreCheat'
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
