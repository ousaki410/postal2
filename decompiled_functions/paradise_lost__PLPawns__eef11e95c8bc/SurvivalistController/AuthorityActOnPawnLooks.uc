Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SurvivalistController.AuthorityActOnPawnLooks'
function AuthorityActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x11D
	if(__NFUN_130__(__NFUN_130__(MyPawn.bPlayerIsEnemy, LookAtMe.bPlayer), DudeDressedAsDude(LookAtMe)))
	{
		// End:0xE3
		if(MyPawn.bHasViolentWeapon)
		{
			// End:0x85
			if(__NFUN_114__(Attacker, none))
			{
				InterestPawn = LookAtMe;
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				GotoStateSave('SightedHatedGuy');
				StateChange = 1;				
			}
			else
			{
				// End:0xDE
				if(__NFUN_129__(__NFUN_281__('SightedHatedGuy')))
				{
					MyPawn.DropBoltons(MyPawn.Velocity);
					SetAttacker(LookAtMe);
					MakeMoreAlert();
					SaveAttackerData(LookAtMe);
					GotoStateSave('RecognizeAttacker');
					StateChange = 1;
				}
			}
			return;			
		}
		else
		{
			DangerPos = LookAtMe.Location;
			GenSafeRangeMin();
			InterestPawn = LookAtMe;
			GotoStateSave('ShyToSafeDistance');
			StateChange = 1;
			return;
		}
	}
	super(PoliceController).AuthorityActOnPawnLooks(LookAtMe, StateChange);
	return;
}
