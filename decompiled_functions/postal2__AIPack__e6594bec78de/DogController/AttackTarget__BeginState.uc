Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.AttackTarget.BeginState'
function BeginState()
{
	local byte StateChange;

	// End:0x2D
	if(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0x15D
		if(__NFUN_152__(Attacker.Health, 0))
		{
			CheckForEnemies(512.0000000, StateChange);
			// End:0x15D
			if(__NFUN_154__(int(StateChange), 0))
			{
				// End:0x88
				if(__NFUN_130__(__NFUN_119__(PlayerAttackedMe, none), __NFUN_151__(PlayerAttackedMe.Health, 0)))
				{
					GoAfterPlayerAgain();					
				}
				else
				{
					// End:0xE7
					if(__NFUN_176__(__NFUN_195__(), 0.2500000))
					{
						// End:0xD9
						if(__NFUN_178__(__NFUN_195__(), 0.3500000))
						{
							SetNextState('Pissing');
							SetEndPoint(Attacker.Location, 70.0000000);
							SetAttacker(none);
							GotoStateSave('WalkToTarget');							
						}
						else
						{
							GotoStateSave('Thinking');
						}						
					}
					else
					{
						// End:0x152
						if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), __NFUN_174__(float(70), Attacker.CollisionRadius)))
						{
							SetEndPoint(Attacker.Location, 70.0000000);
							SetNextState('ShredAttack');
							GotoStateSave('RunToAttacker');							
						}
						else
						{
							GotoStateSave('ShredAttack');
						}
					}
				}
			}
		}
	}
	return;
}
