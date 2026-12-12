Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.VomitExplosion.AddVelocity'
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
