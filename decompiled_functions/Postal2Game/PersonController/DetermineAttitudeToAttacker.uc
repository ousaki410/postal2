Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ReactToAttack.DetermineAttitudeToAttacker'
function DetermineAttitudeToAttacker()
{
	SaveAttackerData();
	// End:0x7A
	if(__NFUN_132__(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)), __NFUN_129__(MyPawn.bHasViolentWeapon)))
	{
		DangerPos = Attacker.Location;
		GotoStateSave('FleeFromAttacker');
		return;		
	}
	else
	{
		GotoStateSave('RecognizeAttacker');
		return;
	}
	return;
}
