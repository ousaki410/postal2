Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToFireSafeRange.InterimChecks'
function InterimChecks()
{
	local float disttofire;

	DodgeThinWall();
	// End:0x76
	if(__NFUN_119__(EndGoal, none))
	{
		disttofire = __NFUN_225__(__NFUN_216__(EndGoal.Location, MyPawn.Location));
		// End:0x76
		if(__NFUN_130__(__NFUN_177__(disttofire, EndGoal.CollisionRadius), __NFUN_176__(disttofire, __NFUN_171__(1.5000000, UseSafeRangeMin))))
		{
			bPreserveMotionValues = true;
			__NFUN_113__('WalkToFireSafeRange');
		}
	}
	return;
}
