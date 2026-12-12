Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.Dying.AttemptZombieRevival'
function AttemptZombieRevival()
{
	local @NULL Other;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " body juice "), string(Other)), " head "), string(bHasHead)), " missing "), string(bMissingBottomHalf)), " left "), string(BoneArr[0])), " right "), string(BoneArr[2])));
	// End:0x14F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bHasHead), bMissingBottomHalf), __NFUN_154__(int(BoneArr[0]), 1)), __NFUN_154__(int(BoneArr[2]), 1)), __NFUN_119__(AWDude(Other), none)))
	{
		// End:0xDA
		if(__NFUN_176__(PissTime, StartPissTime))
		{
			PissTime = StartPissTime;
		}
		// End:0xF0
		if(__NFUN_177__(TimeTillDissolve, float(0)))
		{
			__NFUN_280__(TimeTillDissolve, false);
		}
		HandleZStartEffect();
		// End:0x148
		if(__NFUN_114__(KParams, none))
		{
			GetKarmaSkeleton();
			// End:0x148
			if(__NFUN_119__(KParams, none))
			{
				ShouldCrouch(false);
				ShouldDeathCrawl(false);
				StopAnimating();
				bPhysicsAnimUpdate = false;
				__NFUN_3970__(14);
				KWake();
				KSetSkelVel(__NFUN_213__(DeathVelMag, __NFUN_252__()));
			}
		}
		__NFUN_113__('DyingShaking');
	}
	return;
}
