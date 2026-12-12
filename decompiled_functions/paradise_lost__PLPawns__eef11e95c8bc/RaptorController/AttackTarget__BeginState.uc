Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.AttackTarget.BeginState'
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
		// End:0x118
		if(__NFUN_152__(Attacker.Health, 0))
		{
			CheckForEnemies(512.0000000, StateChange);
			// End:0x118
			if(__NFUN_154__(int(StateChange), 0))
			{
				// End:0x88
				if(__NFUN_130__(__NFUN_119__(PlayerAttackedMe, none), __NFUN_151__(PlayerAttackedMe.Health, 0)))
				{
					GoAfterPlayerAgain();					
				}
				else
				{
					// End:0xA2
					if(__NFUN_176__(__NFUN_195__(), 0.2500000))
					{
						GotoStateSave('Thinking');						
					}
					else
					{
						// End:0x10D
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
