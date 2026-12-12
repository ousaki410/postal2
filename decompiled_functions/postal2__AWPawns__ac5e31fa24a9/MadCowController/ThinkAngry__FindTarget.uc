Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.MadCowController.ThinkAngry.FindTarget'
function FindTarget()
{
	local bool ReturnValue;

	// End:0x101
	if(AWCowPawn(MyPawn).bHasHead)
	{
		// End:0x46
		if(__NFUN_130__(__NFUN_119__(HateTillDeath, none), __NFUN_151__(HateTillDeath.Health, 0)))
		{
			keeptarget = HateTillDeath;			
		}
		else
		{
			// End:0x9A
			if(__NFUN_176__(__NFUN_195__(), MadCowPawn(MyPawn).PickTargetFreq))
			{
				// End:0x9A
				if(__NFUN_176__(__NFUN_195__(), MadCowPawn(MyPawn).PickDudeFreq))
				{
					keepp = GetRandomPlayer();
					keeptarget = keepp.MyPawn;
				}
			}
		}
		// End:0x101
		if(__NFUN_130__(__NFUN_119__(keeptarget, none), __NFUN_548__(keeptarget.Location, MyPawn.Location)))
		{
			// End:0xE9
			if(__NFUN_119__(FPSPawn(keeptarget), none))
			{
				SetAttacker(FPSPawn(keeptarget));
			}
			ChargeTarget = keeptarget;
			GotoStateSave('PreCharge');
			return true;
		}
	}
	return false;
	return;
}
