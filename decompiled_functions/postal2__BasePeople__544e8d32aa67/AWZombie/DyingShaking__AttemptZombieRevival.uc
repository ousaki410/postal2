Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.DyingShaking.AttemptZombieRevival'
function AttemptZombieRevival()
{
	local @NULL Other;

	// End:0x183
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bHasHead), bMissingBottomHalf), __NFUN_154__(int(BoneArr[0]), 1)), __NFUN_154__(int(BoneArr[2]), 1)), __NFUN_119__(AWDude(Other), none)))
	{
		// End:0x183
		if(__NFUN_114__(zfblast, none))
		{
			__NFUN_184__(PissTime, PissInc);
			// End:0x161
			if(__NFUN_177__(PissTime, PissReqTime))
			{
				// End:0x131
				if(__NFUN_119__(zfblastclass, none))
				{
					endpt = Location;
					__NFUN_185__(endpt.Z, float(500));
					HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, Location, true);
					// End:0xE5
					if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
					{
						UseLoc = HitLocation;						
					}
					else
					{
						UseLoc = Location;
					}
					zfblast = __NFUN_278__(zfblastclass, self,, UseLoc);
					zfblast.awp = P2Player(Other.Controller);
					__NFUN_113__('DyingShakingFloating');					
				}
				else
				{
					__NFUN_232__("can't continue without zfloatblast class!");
				}				
			}
			else
			{
				// End:0x177
				if(__NFUN_177__(TimeTillDissolve, float(0)))
				{
					__NFUN_280__(TimeTillDissolve, false);
				}
				HandleZStartEffect();
				ShakeMe();
			}
		}
	}
	return;
}
