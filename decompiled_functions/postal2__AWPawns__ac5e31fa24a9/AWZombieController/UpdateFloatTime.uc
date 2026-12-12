Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.UpdateFloatTime'
function UpdateFloatTime()
{
	local byte StateChange;

	// End:0x151
	if(__NFUN_130__(__NFUN_119__(Hero, none), __NFUN_177__(ZPawn.FloatTime, float(0))))
	{
		usef = Level.TimeSeconds;
		__NFUN_185__(ZPawn.FloatTime, __NFUN_175__(usef, ZPawn.LastFloatTime));
		// End:0xBC
		if(__NFUN_130__(__NFUN_176__(ZPawn.FloatTime, float(30)), __NFUN_129__(bDidPlead)))
		{
			bDidPlead = true;
			StateChange = 1;
			SetEndGoal(Hero, __NFUN_174__(70.0000000, float(80)));
			SetNextState('PleadForHealth');
			GotoStateSave('RunToHeroPlead');
		}
		// End:0x113
		if(__NFUN_178__(ZPawn.FloatTime, float(0)))
		{
			ZPawn.TakeDamage(ZPawn.Health, none, ZPawn.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'AWEffects.HeadKillDamage');			
		}
		else
		{
			// End:0x13D
			if(__NFUN_130__(bDidPlead, __NFUN_177__(ZPawn.FloatTime, float(50))))
			{
				bDidPlead = false;
			}
			ZPawn.LastFloatTime = usef;
		}
	}
	return;
}
