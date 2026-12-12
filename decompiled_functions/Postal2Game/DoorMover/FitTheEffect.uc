Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.FitTheEffect'
function FitTheEffect()
{
	local @NULL pse;

	pse.Emitters[0].StartLocationRange.X.Max = CollisionRadius;
	pse.Emitters[0].StartLocationRange.X.Min = __NFUN_169__(CollisionRadius);
	pse.Emitters[0].StartLocationRange.Y.Max = CollisionRadius;
	pse.Emitters[0].StartLocationRange.Y.Min = __NFUN_169__(CollisionRadius);
	pse.Emitters[0].StartLocationRange.Z.Max = CollisionHeight;
	pse.Emitters[0].StartLocationRange.Z.Min = __NFUN_169__(CollisionHeight);
	pse.Emitters[0].StartVelocityRange.X.Max = __NFUN_174__(__NFUN_171__(0.0200000, HitMomentum.X), pse.Emitters[0].StartVelocityRange.X.Max);
	pse.Emitters[0].StartVelocityRange.X.Min = __NFUN_172__(__NFUN_169__(pse.Emitters[0].StartVelocityRange.X.Max), float(8));
	pse.Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(0.0200000, HitMomentum.Y);
	pse.Emitters[0].StartVelocityRange.Y.Min = __NFUN_172__(__NFUN_169__(pse.Emitters[0].StartVelocityRange.Y.Max), float(8));
	pse.Emitters[0].StartVelocityRange.Z.Max = __NFUN_171__(0.0200000, HitMomentum.Z);
	pse.Emitters[0].StartVelocityRange.Z.Min = __NFUN_172__(__NFUN_169__(pse.Emitters[0].StartVelocityRange.Z.Max), float(8));
	i = 0;
	J0x2B4:

	// End:0x39F [Loop If]
	if(__NFUN_150__(i, pse.Emitters.Length))
	{
		pse.Emitters[i].UseColorScale = true;
		pse.Emitters[i].ColorScale[0].Color = ParticleColor;
		pse.Emitters[i].ColorScale[0].RelativeTime = 0.0000000;
		pse.Emitters[i].ColorScale[1].Color = ParticleColor;
		pse.Emitters[i].ColorScale[1].RelativeTime = 1.0000000;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2B4;
	}
	return;
}
