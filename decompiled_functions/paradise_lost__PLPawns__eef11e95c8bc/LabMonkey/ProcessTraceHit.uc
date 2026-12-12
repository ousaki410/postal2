Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x38
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.PistolBulletHitPack',,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		Other.TakeDamage(int(PistolDamage), self, HitLocation, __NFUN_213__(PistolMomentum, X), PistolDamageType);
		// End:0xD0
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
		{
			Other.__NFUN_264__(FleshHitSounds[__NFUN_167__(FleshHitSounds.Length)], 2,,, 200.0000000);			
		}
		else
		{
			__NFUN_278__(Class'FX.BulletSparkPack',,, HitLocation, Rotator(HitNormal));
		}
	}
	return;
}
