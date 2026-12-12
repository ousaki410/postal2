Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokePuddle.CheckToMakeCeilingEmitter'
function CheckToMakeCeilingEmitter()
{
	local @NULL StartPos;

	CheckDist = __NFUN_171__(__NFUN_172__(__NFUN_174__(Emitters[0].LifetimeRange.Max, Emitters[0].LifetimeRange.Min), float(2)), __NFUN_172__(__NFUN_174__(Emitters[0].StartVelocityRange.Z.Max, Emitters[0].StartVelocityRange.Z.Min), float(2)));
	__NFUN_184__(CheckDist, __NFUN_172__(__NFUN_174__(Emitters[0].StartSizeRange.X.Max, Emitters[0].StartSizeRange.X.Min), float(2)));
	StartPos = Location;
	EndPos = Location;
	__NFUN_184__(EndPos.Z, CheckDist);
	// End:0x30B
	if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndPos, StartPos, false), none))
	{
		ceilingheight = __NFUN_175__(HitNormal.Z, StartPos.Z);
		// End:0x130
		if(__NFUN_179__(HitNormal.Z, -0.9000000))
		{
			return;
		}
		MakeLocation = HitLocation;
		__NFUN_184__(StartPos.X, Emitters[0].SphereRadiusRange.Max);
		__NFUN_184__(EndPos.X, Emitters[0].SphereRadiusRange.Max);
		// End:0x30B
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndPos, StartPos, false), none))
		{
			// End:0x1D3
			if(__NFUN_130__(__NFUN_179__(HitNormal.Z, -0.9000000), __NFUN_177__(__NFUN_175__(HitNormal.Z, StartPos.Z), ceilingheight)))
			{
				return;
			}
			__NFUN_185__(StartPos.X, __NFUN_171__(float(2), Emitters[0].SphereRadiusRange.Max));
			__NFUN_185__(EndPos.X, __NFUN_171__(float(2), Emitters[0].SphereRadiusRange.Max));
			// End:0x30B
			if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndPos, StartPos, false), none))
			{
				// End:0x30B
				if(__NFUN_130__(__NFUN_176__(HitNormal.Z, -0.9000000), __NFUN_178__(__NFUN_175__(HitNormal.Z, StartPos.Z), ceilingheight)))
				{
					MyCeilingEmitter = __NFUN_278__(Class'FX.SmokePuddleCeiling', Owner,, MakeLocation);
					MyCeilingEmitter.SetupLifetime(float(OrigLifeSpan));
					MyCeilingEmitter.PrepSize(Emitters[0].SphereRadiusRange.Max);
					ceilingheight = __NFUN_172__(__NFUN_169__(ceilingheight), float(2));
					// End:0x2F7
					if(__NFUN_176__(ceilingheight, float(-150)))
					{
						ceilingheight = -150.0000000;
					}
					MyCeilingEmitter.ClientSquishZ(ceilingheight);
				}
			}
		}
	}
	return;
}
