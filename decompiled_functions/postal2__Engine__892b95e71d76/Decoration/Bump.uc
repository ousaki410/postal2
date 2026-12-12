Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Decoration.Bump'
function Bump()
{
	local @NULL Other;

	// End:0xFD
	if(__NFUN_130__(__NFUN_130__(bPushable, __NFUN_119__(Pawn(Other), none)), __NFUN_177__(Other.Mass, float(40))))
	{
		OldZ = Velocity.Z;
		speed = __NFUN_225__(Other.Velocity);
		Velocity = __NFUN_214__(__NFUN_212__(Other.Velocity, __NFUN_244__(120.0000000, __NFUN_174__(20.0000000, speed))), speed);
		// End:0xCF
		if(__NFUN_154__(int(Physics), int(0)))
		{
			Velocity.Z = 25.0000000;
			// End:0xCC
			if(__NFUN_129__(bPushSoundPlaying))
			{
				__NFUN_264__(PushSound, 1, 0.2500000);
				bPushSoundPlaying = true;
			}			
		}
		else
		{
			Velocity.Z = OldZ;
		}
		__NFUN_3970__(2);
		__NFUN_280__(0.3000000, false);
		Instigator = Pawn(Other);
	}
	return;
}
