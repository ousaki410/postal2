Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.LikeABirdy'
exec function LikeABirdy()
{
	// End:0x1A
	if(__NFUN_129__(RecordCheater("LikeABirdy", true)))
	{
		return;
	}
	// End:0xF7
	if(__NFUN_129__(__NFUN_130__(Outer.bCheatFlying, Outer.Pawn.bCollideWorld)))
	{
		Outer.Pawn.UnderWaterTime = Outer.Pawn.default.UnderWaterTime;
		Outer.ClientMessage("You feel much lighter.");
		Outer.Pawn.__NFUN_262__(true, true, true);
		Outer.Pawn.bCollideWorld = true;
		Outer.bCheatFlying = true;
		Outer.__NFUN_113__('PlayerFlying');		
	}
	else
	{
		ResetFlying();
	}
	return;
}
