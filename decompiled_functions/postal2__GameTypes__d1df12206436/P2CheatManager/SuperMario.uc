Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SuperMario'
exec function SuperMario()
{
	// End:0x1A
	if(__NFUN_129__(RecordCheater("SuperMario", true)))
	{
		return;
	}
	P2GameInfoSingle(Outer.Level.Game).TheGameState.bSuperMario = __NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bSuperMario);
	// End:0x130
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bSuperMario)
	{
		P2Player(Outer).MyPawn.JumpZ = __NFUN_171__(P2Player(Outer).MyPawn.default.JumpZ, 2.0000000);
		P2Player(Outer).MyPawn.MaxFallSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.MaxFallSpeed, 2.0000000);		
	}
	else
	{
		P2Player(Outer).MyPawn.JumpZ = P2Player(Outer).MyPawn.default.JumpZ;
		P2Player(Outer).MyPawn.MaxFallSpeed = P2Player(Outer).MyPawn.default.MaxFallSpeed;
	}
	return;
}
