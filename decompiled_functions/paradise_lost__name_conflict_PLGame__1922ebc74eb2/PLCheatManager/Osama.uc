Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.Osama'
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
