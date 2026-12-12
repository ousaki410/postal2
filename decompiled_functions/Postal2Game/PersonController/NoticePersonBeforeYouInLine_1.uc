Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkInQ.NoticePersonBeforeYouInLine'
function NoticePersonBeforeYouInLine()
{
	local @NULL Other;

	CheckForLineCutter(Other, YourNewSpot, Cutter);
	StateCount = YourNewSpot;
	// End:0x60
	if(__NFUN_154__(int(Cutter), 1))
	{
		// End:0x45
		if(__NFUN_255__(MyNextState, 'WaitInQ'))
		{
			NextStateAfterGoal();			
		}
		else
		{
			MyPawn.StopAcc();
			__NFUN_113__('WaitInQ', 'PissedAtCutter');
		}
	}
	return;
}
