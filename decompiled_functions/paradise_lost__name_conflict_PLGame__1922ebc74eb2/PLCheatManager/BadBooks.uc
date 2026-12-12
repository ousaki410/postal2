Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.BadBooks'
exec function BadBooks()
{
	local Class PawnClass;

	// End:0x18
	if(__NFUN_129__(RecordCheater("BadBooks", false)))
	{
		return;
	}
	Outer.ClientMessage("Shelving your bystanders--please wait.");
	PawnClass = Class<P2Pawn>(DynamicLoadObject("PLPawns.ThatFuckingBookcase", Class'Core.Class'));
	DudePlayer(Outer).ConvertNonImportants(PawnClass);
	DudePlayer(Outer).MyPawn.__NFUN_264__(BooksTalking);
	return;
}
