Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToTargetShy.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0x6F
	if(__NFUN_114__(LookAtMe, InterestPawn))
	{
		// End:0x6C
		if(__NFUN_130__(CanSeePawn(MyPawn, LookAtMe), __NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, LookAtMe.Location)), __NFUN_171__(float(4), MyPawn.CollisionRadius))))
		{
			bPreserveMotionValues = true;
			__NFUN_113__('RunToTargetShy');
		}		
	}
	else
	{
		// End:0x9E
		if(__NFUN_130__(__NFUN_119__(Attacker, LookAtMe), CanSeePawn(MyPawn, LookAtMe)))
		{
			ActOnPawnLooks(LookAtMe);
		}
	}
	return;
}
