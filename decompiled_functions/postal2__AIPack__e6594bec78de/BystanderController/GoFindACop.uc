Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.GoFindACop'
function GoFindACop()
{
	// End:0x47
	if(__NFUN_132__(__NFUN_114__(InterestPawn2, none), __NFUN_114__(PoliceController(InterestPawn2.Controller), none)))
	{
		// End:0x3C
		if(__NFUN_119__(Attacker, none))
		{
			InterestPawn = Attacker;
		}
		GotoStateSave('LookForCop');
	}
	return;
}
