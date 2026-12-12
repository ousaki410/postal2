Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.BigwormAttakActor.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x88
	if(__NFUN_151__(Damage, 20))
	{
		__NFUN_162__(Health, Damage);
		// End:0x47
		if(__NFUN_152__(Health, 0))
		{
			__NFUN_278__(wormsexplosion,,, Location);
			__NFUN_162__(WC.chanse, 7);
			__NFUN_279__();
		}
		__NFUN_264__(explodesounds[__NFUN_167__(2)],, float(SoundVolume),, SoundRadius, float(SoundPitch));
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
