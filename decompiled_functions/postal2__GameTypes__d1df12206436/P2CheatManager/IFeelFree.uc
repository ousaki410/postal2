Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.IFeelFree'
exec function IFeelFree()
{
	// End:0x19
	if(__NFUN_129__(RecordCheater("IFeelFree", true)))
	{
		return;
	}
	// End:0xDE
	if(__NFUN_129__(__NFUN_130__(Outer.bCheatFlying, __NFUN_129__(Outer.Pawn.bCollideWorld))))
	{
		Outer.Pawn.UnderWaterTime = -1.0000000;
		Outer.ClientMessage("You feel free.");
		Outer.Pawn.__NFUN_262__(false, false, false);
		Outer.Pawn.bCollideWorld = false;
		Outer.bCheatFlying = true;
		Outer.__NFUN_113__('PlayerFlying');		
	}
	else
	{
		ResetFlying();
	}
	return;
}
