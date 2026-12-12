Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.ThrowMachete'
function ThrowMachete()
{
	local @NULL HitLocation;

	// End:0x65
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		bBladey = true;
	}
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	StartTrace = __NFUN_215__(StartTrace, __NFUN_212__(X, Instigator.CollisionRadius));
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	TurnOffHint();
	macproj = __NFUN_278__(Class'AWInventory.MacheteProjectile', Instigator,, StartTrace, AdjustedAim);
	// End:0x188
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Instigator), none), __NFUN_129__(PersonPawn(Instigator).bPlayer)), PersonPawn(Instigator).bAdvancedFiring), P2GameInfoSingle(Level.Game).InLudicrousMode()))
	{
		bBladey = true;
		bForceReload = true;
	}
	// End:0x1C6
	if(__NFUN_130__(__NFUN_119__(macproj, none), P2GameInfoSingle(Level.Game).InLudicrousMode()))
	{
		macproj.bLudicrousMachete = true;
	}
	// End:0x222
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x222
		if(__NFUN_119__(p2p, none))
		{
			p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
		}
	}
	// End:0x263
	if(__NFUN_119__(macproj, none))
	{
		// End:0x263
		if(__NFUN_119__(P2Player(Instigator.Controller), none))
		{
			P2Player(Instigator.Controller).ThrowMachete();
		}
	}
	// End:0x2A1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(macproj, none), __NFUN_129__(macproj.bDeleteMe)), __NFUN_129__(bBladey)))
	{
		__NFUN_113__('WaitingOnBlade');
		ClientWaitMachete();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	// End:0x2D1
	if(__NFUN_130__(__NFUN_119__(ThirdPersonActor, none), __NFUN_129__(bBladey)))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
