Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x113
	if(__NFUN_130__(__NFUN_119__(Other, Instigator), __NFUN_119__(Other, self)))
	{
		// End:0x3F
		if(__NFUN_119__(Window(Other), none))
		{
			Other.Bump(self);			
		}
		else
		{
			// End:0x68
			if(Other.bStatic)
			{
				BounceOffSomething(__NFUN_211__(__NFUN_226__(Velocity)), Other);				
			}
			else
			{
				// End:0xF7
				if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), __NFUN_132__(__NFUN_114__(hitpawn, none), __NFUN_119__(P2MoCapPawn(Other), hitpawn))))
				{
					bMadeContact = true;
					Launcher.MadeContact();
					Other.AttachToBone(self, 'MALE01 pelvis');
					SetRelativeLocation(vect(0.0000000, 0.0000000, 0.0000000));
					hitpawn = P2MoCapPawn(Other);
					Skins[0] = UseSkin;
				}
				DoDamage(Other, Instigator, HitLocation, __NFUN_226__(Velocity));
			}
		}
	}
	return;
}
