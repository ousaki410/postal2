Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.BoneExplosion.AddVelocity'
function AddVelocity()
{
	local @NULL Vel;

	// End:0x129
	if(__NFUN_151__(Emitters.Length, 0))
	{
		i = 0;
		J0x13:

		// End:0x129 [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			__NFUN_184__(Emitters[i].StartVelocityRange.X.Min, Vel.X);
			__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, Vel.X);
			__NFUN_184__(Emitters[i].StartVelocityRange.Y.Min, Vel.Y);
			__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, Vel.Y);
			__NFUN_184__(Emitters[i].StartVelocityRange.Z.Min, Vel.Z);
			__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, Vel.Z);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x13;
		}
	}
	return;
}
