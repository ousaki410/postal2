Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.HandleDualFire'
function HandleDualFire()
{
	// End:0x3A
	if(__NFUN_130__(Instigator.PressingFire(), __NFUN_132__(__NFUN_129__(bDualWielding), __NFUN_119__(RightWeapon, none))))
	{
		Fire(0.0000000);		
	}
	else
	{
		// End:0x7E
		if(__NFUN_130__(Instigator.PressingAltFire(), __NFUN_114__(RightWeapon, none)))
		{
			// End:0x70
			if(bDualWielding)
			{
				Fire(0.0000000);				
			}
			else
			{
				AltFire(0.0000000);
			}			
		}
		else
		{
			PlayIdleAnim();
			__NFUN_113__('Idle');
		}
	}
	// End:0xF0
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(P2Player(Instigator.Controller), none), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Owner).bForceDualWield), __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.Fire(0.0000000);
	}
	return;
}
