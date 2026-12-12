Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.FunzerkingKicksAss'
exec function FunzerkingKicksAss()
{
	local @NULL Weap;

	// End:0x22
	if(__NFUN_129__(RecordCheater("FunzerkingKicksAss", true)))
	{
		return;
	}
	P2Player(Outer).bCheatDualWield = __NFUN_129__(P2Player(Outer).bCheatDualWield);
	PLGameState(P2GameInfoSingle(Outer.Level.Game).TheGameState).bFunzerking = P2Player(Outer).bCheatDualWield;
	Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
	// End:0x134
	if(__NFUN_119__(Weap, none))
	{
		bShouldDualWield = __NFUN_132__(P2Player(Outer).bCheatDualWield, __NFUN_177__(P2Player(Outer).DualWieldUseTime, float(0)));
		Weap.SetupDualWielding();
		// End:0x134
		if(__NFUN_243__(bShouldDualWield, Weap.bDualWielding))
		{
			Weap.__NFUN_113__('ToggleDualWielding');
		}
	}
	return;
}
