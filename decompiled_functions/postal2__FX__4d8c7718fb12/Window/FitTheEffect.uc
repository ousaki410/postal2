Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Window.FitTheEffect'
function FitTheEffect()
{
	local @NULL pse;

	vecrot = Vector(Rotation);
	xsize = pse.Emitters[0].StartSizeRange.X.Min;
	xradsize = pse.Emitters[0].StartLocationRange.X.Max;
	yradsize = __NFUN_175__(CollisionRadius, xsize);
	zradsize = __NFUN_171__(CollisionHeight, __NFUN_186__(vecrot.Z));
	pse.Emitters[0].StartLocationRange.X.Max = __NFUN_174__(__NFUN_174__(__NFUN_171__(xradsize, vecrot.X), __NFUN_171__(yradsize, vecrot.Y)), zradsize);
	pse.Emitters[0].StartLocationRange.X.Min = __NFUN_169__(pse.Emitters[0].StartLocationRange.X.Max);
	pse.Emitters[0].StartLocationRange.Y.Max = __NFUN_174__(__NFUN_174__(__NFUN_171__(xradsize, vecrot.Y), __NFUN_171__(yradsize, vecrot.X)), zradsize);
	pse.Emitters[0].StartLocationRange.Y.Min = __NFUN_169__(pse.Emitters[0].StartLocationRange.Y.Max);
	pse.Emitters[0].StartLocationRange.Z.Max = __NFUN_171__(__NFUN_186__(__NFUN_175__(1.0000000, vecrot.Z)), CollisionHeight);
	pse.Emitters[0].StartLocationRange.Z.Min = __NFUN_169__(pse.Emitters[0].StartLocationRange.Z.Max);
	NewMax = pse.Emitters[0].MaxParticles;
	totalarea = __NFUN_171__(__NFUN_171__(4.0000000, CollisionRadius), CollisionHeight);
	startarea = __NFUN_171__(140.0000000, float(112));
	NewMax = int(__NFUN_171__(float(NewMax), __NFUN_172__(totalarea, startarea)));
	// End:0x2BB
	if(__NFUN_150__(NewMax, 4))
	{
		NewMax = 4;
	}
	SuperSpriteEmitter(pse.Emitters[0]).SetMaxParticles(NewMax);
	SuperSpriteEmitter(pse.Emitters[1]).SetMaxParticles(NewMax);
	HitMomentum.Z = 0.0000000;
	usedot = __NFUN_219__(vecrot, HitMomentum);
	// End:0x33F
	if(__NFUN_176__(usedot, float(0)))
	{
		vecrot = __NFUN_211__(vecrot);
	}
	velmag = __NFUN_174__(pse.Emitters[0].StartVelocityRange.X.Max, float(__NFUN_144__(Damage, 10)));
	pse.Emitters[0].StartVelocityRange.X.Max = __NFUN_171__(velmag, vecrot.X);
	pse.Emitters[0].StartVelocityRange.X.Min = __NFUN_172__(__NFUN_169__(pse.Emitters[0].StartVelocityRange.X.Max), float(8));
	pse.Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(velmag, vecrot.Y);
	pse.Emitters[0].StartVelocityRange.Y.Min = __NFUN_172__(__NFUN_169__(pse.Emitters[0].StartVelocityRange.Y.Max), float(8));
	return;
}
