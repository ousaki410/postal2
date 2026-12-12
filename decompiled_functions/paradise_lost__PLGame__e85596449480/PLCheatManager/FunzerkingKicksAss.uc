Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.FunzerkingKicksAss'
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
	// End:0x157
	if(__NFUN_119__(Weap, none))
	{
		bShouldDualWield = __NFUN_132__(P2Player(Outer).bCheatDualWield, __NFUN_177__(P2Player(Outer).DualWieldUseTime, float(0)));
		// End:0x128
		if(__NFUN_243__(bShouldDualWield, Weap.bDualWielding))
		{
			Weap.__NFUN_113__('ToggleDualWielding');			
		}
		else
		{
			// End:0x157
			if(__NFUN_130__(__NFUN_129__(bShouldDualWield), Weap.bDualWielding))
			{
				Weap.__NFUN_113__('ToggleDualWielding');
			}
		}
	}
	return;
}
