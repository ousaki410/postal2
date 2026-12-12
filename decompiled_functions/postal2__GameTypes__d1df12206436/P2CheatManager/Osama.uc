Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Osama'
exec function Osama()
{
	// End:0x15
	if(__NFUN_129__(RecordCheater("Osama", false)))
	{
		return;
	}
	Outer.ClientMessage("Fanaticizing your bystanders--please wait.");
	DudePlayer(Outer).ConvertNonImportants(Class'BasePeople.Fanatics',,, true,, true);
	DudePlayer(Outer).ConvertNonImportants(Class'People.Kumquat',,, true, true);
	DudePlayer(Outer).MyPawn.__NFUN_264__(FanaticsTalking);
	return;
}
