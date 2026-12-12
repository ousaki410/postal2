Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.AttackEnemy.Timer'
function Timer()
{
	local float PistolRefireTime;

	// End:0x20
	if(__NFUN_132__(ShouldMoveToEnemy(), __NFUN_129__(HasLineOfSightToEnemy())))
	{
		__NFUN_113__('MoveToEnemy');		
	}
	else
	{
		// End:0x40
		if(__NFUN_132__(__NFUN_114__(Enemy, none), ShouldAbandonEnemy()))
		{
			__NFUN_113__('Idle');			
		}
		else
		{
			// End:0xBE
			if(__NFUN_119__(Enemy, none))
			{
				// End:0x69
				if(__NFUN_152__(Enemy.Health, 0))
				{
					__NFUN_113__('Idle');					
				}
				else
				{
					// End:0xBE
					if(__NFUN_130__(IsInFacingAngle(Enemy, FiringFOV), bCanFirePistol))
					{
						PistolRefireTime = RandRange(FiringInterval.Min, FiringInterval.Max);
						AddTimer(PistolRefireTime, 'AllowPistolRefire', false);
						FirePistol();
					}
				}
			}
		}
	}
	return;
}
