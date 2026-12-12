Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.RespondToAnimalCaller'
function RespondToAnimalCaller()
{
	local @NULL Thrower;

	StateChange = 1;
	// End:0x7A
	if(__NFUN_119__(Other, none))
	{
		SetEndGoal(Other, __NFUN_174__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), float(50)), float(50)));
		Focus = Other;
		LastNipLoc = Other.Location;
		SetNextState('CatNipCovering');
		// End:0x6F
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		GotoStateSave('WalkToNip');
	}
	return;
}
