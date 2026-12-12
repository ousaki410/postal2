Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x33
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_176__(Level.TimeSeconds, __NFUN_174__(TimeCreated, 0.0100000))))
	{
		return;
	}
	// End:0x44
	if(__NFUN_114__(Other, Instigator))
	{
		return;
	}
	// End:0x1C5
	if(__NFUN_129__(RelatedToMe(Pawn(Other))))
	{
		// End:0x7C
		if(__NFUN_119__(Window(Other), none))
		{
			Other.Bump(self);			
		}
		else
		{
			// End:0x127
			if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), bBounce))
			{
				__NFUN_264__(ScissorsBodyStick);
				// End:0xEE
				if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
				{
					Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);					
				}
				else
				{
					Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
				}
				__NFUN_279__();				
			}
			else
			{
				// End:0x1C2
				if(bBounce)
				{
					__NFUN_264__(ScissorsWallStick,,,, 1.0000000);
					// End:0x18F
					if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
					{
						Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
					}
				}
				__NFUN_279__();
			}
		}
	}
	return;
}
