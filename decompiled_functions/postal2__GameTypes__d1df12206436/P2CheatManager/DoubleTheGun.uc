Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.DoubleTheGun'
exec function DoubleTheGun()
{
	local @NULL Weap;

	// End:0x1C
	if(__NFUN_129__(RecordCheater("DoubleTheGun", true)))
	{
		return;
	}
	P2Player(Outer).bCheatDualWield = __NFUN_129__(P2Player(Outer).bCheatDualWield);
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bDualWield = P2Player(Outer).bCheatDualWield;
	// End:0xA8
	if(__NFUN_177__(P2Player(Outer).DualWieldUseTime, float(0)))
	{
		return;
	}
	Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
	// End:0x12F
	if(__NFUN_119__(Weap, none))
	{
		// End:0x11F
		if(__NFUN_129__(Weap.bDualWielding))
		{
			// End:0x10C
			if(__NFUN_114__(Weap.LeftWeapon, none))
			{
				Weap.SetupDualWielding();
			}
			Weap.__NFUN_113__('ToggleDualWielding');			
		}
		else
		{
			Weap.__NFUN_113__('ToggleDualWielding');
		}
	}
	return;
}
