Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.Robolution'
exec function Robolution()
{
	local Class PawnClass;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("Robolution", false)))
	{
		return;
	}
	Outer.ClientMessage("Commencing robot uprising--please wait.");
	PawnClass = Class<P2Pawn>(DynamicLoadObject("PLPawns.VendACurePawn", Class'Core.Class'));
	DudePlayer(Outer).ConvertNonImportants(PawnClass);
	// End:0xC3
	foreach Outer.__NFUN_313__(Class'PLPawns.VendACurePawn', piss)
	{
		piss.bRiotMode = true;		
	}	
	DudePlayer(Outer).MyPawn.__NFUN_264__(PisstrapTalking);
	return;
}
