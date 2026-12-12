Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Zombification'
exec function Zombification()
{
	local Class PawnClass;

	// End:0x1D
	if(__NFUN_129__(RecordCheater("Zombification", false)))
	{
		return;
	}
	Outer.ClientMessage("Zombifying your bystanders--please wait.");
	PawnClass = Class<P2Pawn>(DynamicLoadObject("AWPawns.AWZombieTom", Class'Core.Class'));
	DudePlayer(Outer).ConvertNonImportants(PawnClass);
	DudePlayer(Outer).MyPawn.__NFUN_264__(ZombieTalking);
	return;
}
