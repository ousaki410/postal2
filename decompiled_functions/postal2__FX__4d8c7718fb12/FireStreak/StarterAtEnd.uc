Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStreak.StarterAtEnd'
function StarterAtEnd()
{
	local float SetDist;

	// End:0x7E
	if(__NFUN_154__(int(SuperSpriteEmitter(Emitters[0]).LocationShapeExtend), int(1)))
	{
		// End:0x7E
		if(__NFUN_242__(VectorsInFuzz(SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd, 0.1000000), true))
		{
			SuperSpriteEmitter(Emitters[0]).LocationShapeExtend = 0;
			DamageDistMag = 200.0000000;
		}
	}
	sstreak = __NFUN_278__(Class'FX.SmokeStreak',,, Location);
	sstreak.CalcParticleNeed(__NFUN_225__(__NFUN_216__(SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd)));
	sstreak.SetLine(SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd, Emitters[0].StartVelocityRange, UseNormal);
	MySmoke = sstreak;
	MySmoke.SetupLifetime(float(OrigLifeSpan));
	newsize = __NFUN_216__(SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd);
	NewHeight = newsize.Z;
	newsize.Z = 0.0000000;
	__NFUN_283__(__NFUN_174__(__NFUN_225__(newsize), DefCollRadius), __NFUN_174__(NewHeight, DefCollHeight));
	return;
}
