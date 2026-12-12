Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MiniNukeExplosion.CheckHurtRadius2'
simulated function CheckHurtRadius2()
{
	local float DamageAmount;

	// End:0x2AF
	foreach __NFUN_321__(Class'Engine.Actor', Victims, DamageRadius, HitLocation)
	{
		// End:0x2AE
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(Victims.bHidden), __NFUN_119__(Victims, self)), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))))
		{
			// End:0xB5
			if(__NFUN_130__(__NFUN_119__(Pawn(Victims), none), __NFUN_119__(PlayerController(Pawn(Victims).Controller), none)))
			{
				// End:0xAA
				if(__NFUN_548__(Victims.Location, Location))
				{
					bDoHurt = true;					
				}
				else
				{
					bDoHurt = false;
				}				
			}
			else
			{
				bDoHurt = true;
			}
			// End:0x2AE
			if(bDoHurt)
			{
				Dir = __NFUN_216__(Victims.Location, HitLocation);
				Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
				Dir = __NFUN_214__(Dir, Dist);
				damageScale = __NFUN_175__(1.0000000, __NFUN_245__(0.0000000, __NFUN_172__(__NFUN_175__(Dist, Victims.CollisionRadius), DamageRadius)));
				Momentum = __NFUN_213__(__NFUN_171__(damageScale, MomMag), Dir);
				// End:0x186
				if(__NFUN_177__(Dir.Z, float(0)))
				{
					__NFUN_184__(Momentum.Z, __NFUN_171__(MomMag, __NFUN_175__(float(1), __NFUN_172__(Dist, DamageRadius))));
				}
				FinalDamage = int(__NFUN_171__(damageScale, DamageAmount));
				// End:0x24F
				if(__NFUN_119__(AWPerson(Victims), none))
				{
					AWPerson(Victims).SetOnFire(FPSPawn(Instigator));
					// End:0x24F
					if(__NFUN_179__(__NFUN_171__(float(FinalDamage), __NFUN_175__(float(1), AWPerson(Victims).0.4500000)), float(AWPerson(Victims).Health)))
					{
						UseBlowOffMom = __NFUN_215__(__NFUN_215__(BlowOffMom, __NFUN_213__(float(250), __NFUN_216__(Victims.Location, Location))), __NFUN_213__(float(50), __NFUN_252__()));
						BlowOffHeadAndLimbs(AWPerson(Victims), Instigator, UseBlowOffMom);
					}
				}
				Victims.TakeDamage(FinalDamage, Instigator, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), Momentum, DamageType);
			}
		}		
	}	
	return;
}
