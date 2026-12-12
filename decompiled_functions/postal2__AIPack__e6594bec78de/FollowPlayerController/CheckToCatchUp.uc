Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.FollowPlayerController.CheckToCatchUp'
function CheckToCatchUp()
{
	local @NULL CheckP;

	// End:0x0D
	if(__NFUN_119__(Attacker, none))
	{
		return;
	}
	// End:0x1E
	if(__NFUN_114__(DudePawn, none))
	{
		FindDude();
	}
	// End:0xAE
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DudePawn, none), __NFUN_119__(EndGoal, DudePawn)), __NFUN_132__(__NFUN_177__(__NFUN_225__(__NFUN_216__(MyPawn.Location, DudePawn.Location)), 1024.0000000), __NFUN_129__(__NFUN_548__(MyPawn.Location, DudePawn.Location)))))
	{
		SetEndGoal(DudePawn, 512.0000000);
		SetNextState('Thinking');
		__NFUN_113__('RunToTarget');
	}
	LastCheckedForDude = Level.TimeSeconds;
	return;
}
