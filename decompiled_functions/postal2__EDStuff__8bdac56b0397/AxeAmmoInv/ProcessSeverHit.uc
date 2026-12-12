Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.AxeAmmoInv.ProcessSeverHit'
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
	// End:0xE0
	if(HurtingAttacker(Other))
	{
		Momentum = __NFUN_213__(__NFUN_169__(SeverMag), __NFUN_215__(__NFUN_214__(Z, float(2)), __NFUN_252__()));
		Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
		Instigator.PlayOwnedSound(MacheteHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
	}
	return;
}
