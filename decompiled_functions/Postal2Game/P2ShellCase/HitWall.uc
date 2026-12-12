Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ShellCase.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x37
	if(__NFUN_130__(bHasBounced, __NFUN_132__(__NFUN_151__(numBounces, 4), __NFUN_177__(Velocity.Z, float(-100)))))
	{
		bBounce = false;
	}
	__NFUN_165__(numBounces);
	// End:0x4F
	if(__NFUN_151__(numBounces, 5))
	{
		return;		
	}
	else
	{
		// End:0xAE
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(PhysicsVolume.bWaterVolume), __NFUN_151__(HitSounds.Length, 0)), __NFUN_177__(SoundVol, 0.0000000)))
		{
			__NFUN_264__(HitSounds[__NFUN_167__(HitSounds.Length)], 1, SoundVol,, TransientSoundRadius, GetRandPitch());
			HitSounds.Length = 0;
		}
	}
	RealHitNormal = HitNormal;
	HitNormal = __NFUN_226__(__NFUN_215__(HitNormal, __NFUN_213__(0.4000000, __NFUN_252__())));
	// End:0xF1
	if(__NFUN_176__(__NFUN_219__(HitNormal, RealHitNormal), float(0)))
	{
		__NFUN_221__(HitNormal, -0.5000000);
	}
	Velocity = __NFUN_213__(0.5000000, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
	RandSpin(100000.0000000);
	bHasBounced = true;
	return;
}
