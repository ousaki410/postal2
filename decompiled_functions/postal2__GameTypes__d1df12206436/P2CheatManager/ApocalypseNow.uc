Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.ApocalypseNow'
exec function ApocalypseNow()
{
	// End:0x1D
	if(__NFUN_129__(RecordCheater("ApocalypseNow", true)))
	{
		return;
	}
	// End:0xB1
	if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bIsApocalypse)
	{
		P2GameInfoSingle(Outer.Level.Game).TheGameState.bIsApocalypse = false;
		NormalizeThem(true);
		P2GameInfoSingle(Outer.Level.Game).__NFUN_113__('Running');		
	}
	else
	{
		P2GameInfoSingle(Outer.Level.Game).TheGameState.bIsApocalypse = true;
		P2GameInfoSingle(Outer.Level.Game).ConvertAllPawnsToRiotMode();
		P2GameInfoSingle(Outer.Level.Game).__NFUN_113__('RunningApocalypse');
	}
	return;
}
