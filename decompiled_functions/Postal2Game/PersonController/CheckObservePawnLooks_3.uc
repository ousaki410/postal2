Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0x89
	if(__NFUN_114__(LookAtMe, Attacker))
	{
		StartLoc = MyPawn.Location;
		__NFUN_184__(StartLoc.Z, MyPawn.EyeHeight);
		// End:0x64
		if(__NFUN_548__(StartLoc, LookAtMe.Location))
		{
			ActOnPawnLooks(LookAtMe);			
		}
		else
		{
			UseAttribute = __NFUN_174__(__NFUN_195__(), 1.0000000);
			InterestVect2 = LastAttackerPos;
			GotoStateSave('WaitToAttack');
		}
	}
	return;
}
