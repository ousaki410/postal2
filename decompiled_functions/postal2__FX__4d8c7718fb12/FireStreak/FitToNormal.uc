Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStreak.FitToNormal'
simulated function FitToNormal()
{
	local @NULL HNormal;

	// End:0xCD
	if(__NFUN_176__(HNormal.Z, -0.1000000))
	{
		usez = __NFUN_172__(__NFUN_171__(HNormal.Z, Emitters[0].StartVelocityRange.Z.Max), float(2));
		__NFUN_185__(Emitters[0].StartVelocityRange.X.Max, usez);
		__NFUN_184__(Emitters[0].StartVelocityRange.X.Min, usez);
		__NFUN_185__(Emitters[0].StartVelocityRange.Y.Max, usez);
		__NFUN_184__(Emitters[0].StartVelocityRange.Y.Min, usez);		
	}
	else
	{
		// End:0x22D
		if(__NFUN_176__(HNormal.Z, 0.1000000))
		{
			usez = __NFUN_172__(Emitters[0].StartVelocityRange.Z.Max, float(2));
			Emitters[0].StartVelocityRange.X.Max = __NFUN_171__(__NFUN_174__(HNormal.X, float(1)), usez);
			Emitters[0].StartVelocityRange.X.Min = __NFUN_171__(__NFUN_175__(HNormal.X, float(1)), usez);
			Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(__NFUN_174__(HNormal.Y, float(1)), usez);
			Emitters[0].StartVelocityRange.Y.Min = __NFUN_171__(__NFUN_175__(HNormal.Y, float(1)), usez);
			__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, usez);
			__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, usez);
			Emitters[0].StartLocationRange.Z.Max = 15.0000000;
		}
	}
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, Emitters[0].StartVelocityRange.Z.Max));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(HNormal.Z, Emitters[0].StartVelocityRange.Z.Min));
	UseNormal = HNormal;
	CollisionLocation = Location;
	return;
}
