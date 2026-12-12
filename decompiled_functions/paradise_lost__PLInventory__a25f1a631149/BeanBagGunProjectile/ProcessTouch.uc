Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagGunProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x1E7
	if(__NFUN_129__(RelatedToMe(Pawn(Other))))
	{
		// End:0x38
		if(__NFUN_119__(Window(Other), none))
		{
			Other.Bump(self);			
		}
		else
		{
			// End:0x11A
			if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), bBounce))
			{
				// End:0xA2
				if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
				{
					Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);					
				}
				else
				{
					Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
				}
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsBodyStick)));
				__NFUN_278__(HitEffect,,, HitLocation).__NFUN_264__(ScissorsBodyStick,,,, TransientSoundRadius, GetRandPitch());
				__NFUN_279__();				
			}
			else
			{
				// End:0x1A5
				if(bBounce)
				{
					// End:0x172
					if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
					{
						Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
					}
				}
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsWallStick)));
				__NFUN_278__(HitEffect,,, HitLocation).__NFUN_264__(ScissorsWallStick,,,, TransientSoundRadius, GetRandPitch());
				__NFUN_279__();
			}
		}
	}
	return;
}
