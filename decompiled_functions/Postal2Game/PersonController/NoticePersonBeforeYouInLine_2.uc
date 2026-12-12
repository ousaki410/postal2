Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WaitInQ.NoticePersonBeforeYouInLine'
function NoticePersonBeforeYouInLine()
{
	local @NULL Other;

	// End:0x20
	if(__NFUN_119__(Other, none))
	{
		CheckForLineCutter(Other, YourNewSpot, Cutter);
	}
	StateCount = YourNewSpot;
	// End:0x44
	if(__NFUN_154__(int(Cutter), 1))
	{
		__NFUN_113__('WaitInQ', 'PissedAtCutter');
	}
	return;
}
