Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.Osama'
exec function Osama()
{
	// End:0x15
	if(__NFUN_129__(RecordCheater("Osama", false)))
	{
		return;
	}
	Outer.ClientMessage("Fanaticizing your bystanders--please wait.");
	DudePlayer(Outer).ConvertNonImportants(Class'PLPawns.PLFanatics',,, true,, true);
	DudePlayer(Outer).ConvertNonImportants(Class'PLPawns.PLKumquat',,, true, true);
	DudePlayer(Outer).MyPawn.__NFUN_264__(FanaticsTalking);
	return;
}
