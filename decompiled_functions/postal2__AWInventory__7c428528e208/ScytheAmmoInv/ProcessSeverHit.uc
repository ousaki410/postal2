Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheAmmoInv.ProcessSeverHit'
function ProcessSeverHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x53
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		DamageAmount = DamageAmountMP;		
	}
	else
	{
		DamageAmount = default.DamageAmount;
	}
	// End:0x95
	if(__NFUN_119__(AnimalPawn(Other), none))
	{
		Instigator.PlayOwnedSound(ScytheHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
	}
	// End:0xF0
	if(HurtingAttacker(Other))
	{
		Momentum = __NFUN_213__(__NFUN_169__(SeverMag), __NFUN_215__(__NFUN_214__(Z, float(2)), __NFUN_252__()));
		Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
	}
	return;
}
