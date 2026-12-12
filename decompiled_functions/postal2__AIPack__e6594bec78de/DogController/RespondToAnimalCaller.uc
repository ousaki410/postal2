Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RespondToAnimalCaller'
function RespondToAnimalCaller()
{
	local @NULL Thrower;

	// End:0x1E
	if(__NFUN_130__(__NFUN_152__(HeroLove, 0), __NFUN_281__('BotherHero')))
	{
		UnhookHero();
	}
	// End:0x155
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Thrower, none), __NFUN_132__(__NFUN_114__(Hero, Thrower), __NFUN_114__(Hero, none))), __NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, Thrower))))
	{
		// End:0x155
		if(__NFUN_132__(__NFUN_119__(Attacker, Thrower), __NFUN_130__(__NFUN_119__(P2PowerupPickup(Other), none), P2PowerupPickup(Other).bEdible)))
		{
			StateChange = 1;
			InterestPawn = Thrower;
			// End:0x102
			if(__NFUN_114__(Hero, none))
			{
				// End:0xEC
				if(Thrower.bPlayer)
				{
					// End:0xE9
					if(__NFUN_119__(ProspectiveHero, Thrower))
					{
						ProspectiveHero = Thrower;
					}					
				}
				else
				{
					// End:0x102
					if(__NFUN_114__(ProspectiveHero, none))
					{
						ProspectiveHero = Thrower;
					}
				}
			}
			PreviousActor = Other;
			SetEndGoal(Other, 70.0000000);
			SetNextState('GrabPickup');
			// End:0x13B
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			MyPawn.PlayHappySound();
			GotoStateSave('RunToTarget');
		}
	}
	return;
}
