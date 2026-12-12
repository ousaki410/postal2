Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SonicSpeed'
exec function SonicSpeed()
{
	// End:0x1A
	if(__NFUN_129__(RecordCheater("SonicSpeed", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bSonicBoom = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bSonicBoom);
	// End:0x192
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bSonicBoom)
	{
		P2Player(Outer).MyPawn.GroundSpeedMult = 2.0000000;
		P2Player(Outer).MyPawn.AccelRate = __NFUN_171__(P2Player(Outer).MyPawn.default.AccelRate, 2.0000000);
		P2Player(Outer).MyPawn.LadderSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.LadderSpeed, 2.0000000);
		P2Player(Outer).MyPawn.AirSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.AirSpeed, 2.0000000);		
	}
	else
	{
		P2Player(Outer).MyPawn.GroundSpeedMult = 1.0000000;
		P2Player(Outer).MyPawn.AccelRate = P2Player(Outer).MyPawn.default.AccelRate;
		P2Player(Outer).MyPawn.LadderSpeed = P2Player(Outer).MyPawn.default.LadderSpeed;
		P2Player(Outer).MyPawn.AirSpeed = P2Player(Outer).MyPawn.default.AirSpeed;
	}
	return;
}
