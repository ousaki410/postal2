Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLPointsKActor.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0x46
	if(__NFUN_132__(__NFUN_154__(Health, 0), __NFUN_130__(__NFUN_178__(PeeHealth, float(0)), bUsePeeHealth)))
	{
		return;
	}
	// End:0x85
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.UrineDamage'), bUsePeeHealth))
	{
		__NFUN_185__(PeeHealth, TickDeltaTime);
		// End:0x85
		if(__NFUN_178__(PeeHealth, float(0)))
		{
			Damage = Health;
		}
	}
	Health = __NFUN_250__(__NFUN_147__(Health, Damage), 0);
	// End:0x1C8
	if(__NFUN_152__(Health, 0))
	{
		// End:0xBB
		if(__NFUN_119__(DestroyedStaticMesh, none))
		{
			SetStaticMesh(DestroyedStaticMesh);
		}
		i = 0;
		J0xC2:

		// End:0x104 [Loop If]
		if(__NFUN_150__(i, DestroyedSkins.Length))
		{
			// End:0xFA
			if(__NFUN_119__(DestroyedSkins[i], none))
			{
				Skins[i] = DestroyedSkins[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xC2;
		}
		// End:0x155
		if(__NFUN_119__(DestroyedExplosionEmitter, none))
		{
			Asplosion = __NFUN_278__(DestroyedExplosionEmitter,,, Location, Rotation);
			// End:0x155
			if(__NFUN_119__(Asplosion, none))
			{
				Asplosion.Instigator = EventInstigator;
				Asplosion.__NFUN_298__(self);
			}
		}
		// End:0x18D
		if(__NFUN_119__(CounterTrigger, none))
		{
			__NFUN_161__(CounterTrigger.UseTimes, __NFUN_147__(Points, 1));
			CounterTrigger.Trigger(self, EventInstigator);
		}
		// End:0x1C8
		if(__NFUN_255__(DestroyedEvent, 'None'))
		{
			// End:0x1C7
			foreach __NFUN_313__(Class'Engine.Actor', A, DestroyedEvent)
			{
				A.Trigger(self, EventInstigator);				
			}			
		}
	}
	return;
}
