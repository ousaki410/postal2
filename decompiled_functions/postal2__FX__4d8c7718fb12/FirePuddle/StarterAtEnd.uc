Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddle.StarterAtEnd'
simulated function StarterAtEnd()
{
	local float SetDist;

	Emitters[0].SphereRadiusRange.Max = SetDist;
	ClientSynchSize(Emitters[0].SphereRadiusRange.Max);
	UseLoc = Location;
	__NFUN_184__(UseLoc.Z, __NFUN_171__(Emitters[0].StartVelocityRange.Z.Max, 0.4000000));
	// End:0x100
	if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		spuddle = __NFUN_278__(Class'FX.SmokePuddle', Instigator,, UseLoc);
		spuddle.PrepSize(Emitters[0].SphereRadiusRange.Max);
		MySmoke = spuddle;
		MySmoke.SetupLifetime(float(OrigLifeSpan));
	}
	DefCollRadius = __NFUN_171__(1.3000000, Emitters[0].SphereRadiusRange.Max);
	__NFUN_283__(__NFUN_171__(2.5000000, Emitters[0].SphereRadiusRange.Max), CollisionHeight);
	__NFUN_113__('Burning');
	ClientGotoState('Burning');
	return;
}
