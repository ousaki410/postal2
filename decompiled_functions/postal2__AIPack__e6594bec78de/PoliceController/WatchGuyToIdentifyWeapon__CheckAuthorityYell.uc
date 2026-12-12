Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchGuyToIdentifyWeapon.CheckAuthorityYell'
function CheckAuthorityYell()
{
	local @NULL CreatorPawn;

	LastAttackedTime = Level.TimeSeconds;
	InterestPawn = PersonController(CreatorPawn.Controller).InterestPawn;
	// End:0x63
	if(__NFUN_114__(InterestPawn, none))
	{
		InterestPawn = PersonController(CreatorPawn.Controller).Attacker;
	}
	DangerPos = blipLoc;
	// End:0x81
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('WatchGuyToIdentifyWeapon');
	// End:0xCC
	if(__NFUN_119__(InterestPawn, none))
	{
		usedist = __NFUN_175__(P2Weapon(InterestPawn.Weapon).RecognitionDist, InterestPawn.CollisionRadius);		
	}
	else
	{
		usedist = 70.0000000;
	}
	SetEndPoint(blipLoc, usedist);
	GotoStateSave('RunToInterest');
	return;
}
