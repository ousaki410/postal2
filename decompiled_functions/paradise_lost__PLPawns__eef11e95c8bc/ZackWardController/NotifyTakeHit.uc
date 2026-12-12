Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(ZackWard, none))
	{
		return;
	}
	// End:0x1C
	if(bPlayPainSound)
	{
		PlayPainSound();
	}
	// End:0x140
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.FlashBangDamage'), CanBeBlinded()))
	{
		bCanBeBlinded = false;
		// End:0xE3
		if(__NFUN_130__(__NFUN_281__('Reloading'), __NFUN_119__(DroppedAmmoClass, none)))
		{
			i = 0;
			J0x5E:

			// End:0xE3 [Loop If]
			if(__NFUN_150__(i, DroppedAmmoCount))
			{
				AmmoPickup = Pawn.__NFUN_278__(DroppedAmmoClass);
				// End:0xD9
				if(__NFUN_119__(AmmoPickup, none))
				{
					AmmoDropVel = __NFUN_212__(__NFUN_252__(), float(512));
					AmmoDropVel.Z = __NFUN_186__(AmmoDropVel.Z);
					AmmoPickup.__NFUN_3970__(2);
					AmmoPickup.Velocity = AmmoDropVel;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x5E;
			}
		}
		// End:0x139
		if(__NFUN_130__(__NFUN_281__('ThrowGrenade'), bPreppingGrenade))
		{
			bDropGrenade = true;
			// End:0x124
			if(__NFUN_114__(ZackWard.GrenadeBolton, none))
			{
				ZackWard.NotifyAttachGrenade();
			}
			NotifyQuickThrowGrenade();
			ZackWard.DetachGrenadeBolton();
		}
		__NFUN_113__('BlindStart');
	}
	// End:0x1A1
	if(__NFUN_130__(__NFUN_129__(bJumpDown), __NFUN_176__(__NFUN_172__(float(ZackWard.Health), ZackWard.HealthMax), JumpDownHealthPct)))
	{
		bJumpDown = true;
		RemoveTimerByID('PlayStationaryTauntSound');
		AddTimer(GetRangeValue(CombatTauntInterval), 'PlayCombatTauntSound', false);
	}
	return;
}
