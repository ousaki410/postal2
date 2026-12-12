Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ResetFlying'
function ResetFlying()
{
	// End:0xAC
	if(__NFUN_119__(Outer.Pawn, none))
	{
		Outer.bCheatFlying = false;
		Outer.Pawn.UnderWaterTime = Outer.Pawn.default.UnderWaterTime;
		Outer.Pawn.__NFUN_262__(true, true, true);
		Outer.Pawn.__NFUN_3970__(1);
		Outer.Pawn.bCollideWorld = true;
		Outer.ClientReStart();
	}
	return;
}
