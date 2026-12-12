Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	StartDamage = float(Damage);
	Rot = Vector(Rotation);
	diff = __NFUN_216__(HitLocation, Location);
	dmom.Z = 0.0000000;
	dmom = __NFUN_226__(diff);
	dot1 = __NFUN_219__(Rot, dmom);
	usec = GetBoneCoords('Bip01 Head');
	// End:0x178
	if(__NFUN_177__(dot1, -0.2000000))
	{
		// End:0xB3
		if(__NFUN_132__(__NFUN_258__(DamageType, HeadExplodeDamageClass), __NFUN_258__(DamageType, HeadExplodeDamageClass2)))
		{
			ExplodedHead(instigatedBy);
			bNoSuper = true;			
		}
		else
		{
			// End:0xD8
			if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
			{
				HeadDamage = __NFUN_171__(HeadTakesScytheDamage, StartDamage);				
			}
			else
			{
				// End:0xFA
				if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
				{
					HeadDamage = __NFUN_171__(HeadTakesMacheteDamage, StartDamage);
				}
			}
			__NFUN_185__(HeadHealth, HeadDamage);
			// End:0x178
			if(__NFUN_178__(HeadHealth, float(0)))
			{
				Health = 0;
				SeverHead();
				// End:0x140
				if(__NFUN_119__(instigatedBy, none))
				{
					Killer = instigatedBy.GetKillerController();
				}
				// End:0x15B
				if(bPhysicsAnimUpdate)
				{
					TearOffMomentum = __NFUN_214__(Momentum, Mass);
				}
				Died(Killer, DamageType, HitLocation);
				bNoSuper = true;
			}
		}
	}
	// End:0x1A2
	if(__NFUN_129__(bNoSuper))
	{
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
