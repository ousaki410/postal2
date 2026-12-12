Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchParade.CheckInterest'
function CheckInterest()
{
	// End:0xA7
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(InterestPawn, none), InterestPawn.bDeleteMe), __NFUN_152__(InterestPawn.Health, 0)), __NFUN_114__(PersonController(InterestPawn.Controller), none)), __NFUN_129__(PersonController(InterestPawn.Controller).__NFUN_281__('MarchToTarget'))), __NFUN_129__(__NFUN_548__(InterestPawn.Location, MyPawn.Location))))
	{
		GotoStateSave('Thinking');
	}
	return;
}
