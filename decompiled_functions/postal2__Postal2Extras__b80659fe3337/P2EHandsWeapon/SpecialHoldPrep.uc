Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.SpecialHoldPrep'
function SpecialHoldPrep()
{
	// End:0xBD
	if(__NFUN_119__(P2Pawn(HeldActor), none))
	{
		// End:0x40
		if(__NFUN_177__(float(P2Pawn(HeldActor).Health), 0.0000000))
		{
			HeldActor.__NFUN_3970__(6);			
		}
		else
		{
			// End:0xAE
			if(__NFUN_119__(P2MoCapPawn(HeldActor), none))
			{
				// End:0x9C
				if(__NFUN_114__(HeldActor.KParams, none))
				{
					HeldActor.TakeDamage(1, Instigator, HeldActor.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.P2Damage');					
				}
				else
				{
					HeldActor.KWake();
				}				
			}
			else
			{
				HeldActor.KWake();
			}
		}
	}
	// End:0x196
	if(__NFUN_130__(__NFUN_119__(P2Pawn(HeldActor), none), __NFUN_119__(P2Pawn(HeldActor).Controller, none)))
	{
		HeldActor.Instigator = Instigator;
		HeldActor.__NFUN_3970__(2);
		// End:0x196
		if(__NFUN_119__(LambController(Pawn(HeldActor).Controller), none))
		{
			// End:0x16E
			if(P2Pawn(HeldActor).bAuthorityFigure)
			{
				LambController(Pawn(HeldActor).Controller).damageAttitudeTo(Instigator, 1.0000000);				
			}
			else
			{
				LambController(Pawn(HeldActor).Controller).InterestIsAnnoyingUs(Instigator, false);
			}
		}
	}
	// End:0x1BF
	if(__NFUN_119__(P2Projectile(HeldActor), none))
	{
		P2Projectile(HeldActor).TransferInstigator(Instigator);
	}
	return;
}
