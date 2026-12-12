Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLMadCowController.ThinkAngry.FindTarget'
function FindTarget()
{
	local bool ReturnValue;

	// End:0x168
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
			if(__NFUN_176__(__NFUN_195__(), PLMadCowPawn(MyPawn).PickTargetFreq))
			{
				// End:0x9A
				if(__NFUN_176__(__NFUN_195__(), PLMadCowPawn(MyPawn).PickDudeFreq))
				{
					keepp = GetRandomPlayer();
					keeptarget = keepp.MyPawn;
				}
			}
		}
		Extent.X = __NFUN_171__(CollisionRadius, float(2));
		Extent.Y = __NFUN_171__(CollisionRadius, float(2));
		// End:0x168
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(keeptarget, none), __NFUN_548__(keeptarget.Location, MyPawn.Location)), __NFUN_114__(__NFUN_277__(HitLocation, HitNormal, keeptarget.Location, MyPawn.Location, true, Extent), keeptarget)))
		{
			// End:0x150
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
