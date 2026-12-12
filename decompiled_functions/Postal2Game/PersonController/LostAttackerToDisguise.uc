Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LostAttackerToDisguise'
function LostAttackerToDisguise()
{
	local @NULL LookAtMe;

	// End:0x6D
	if(__NFUN_114__(Attacker, LookAtMe))
	{
		InterestPawn = Attacker;
		FullClearAttacker();
		DangerPos = LookAtMe.Location;
		// End:0x47
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('WatchACop');
		SetEndPoint(DangerPos, 256.0000000);
		GotoStateSave('RunToTarget');
	}
	return;
}
