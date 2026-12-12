Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeWeapon.ThrowSledge'
function ThrowSledge()
{
	local @NULL HitLocation;

	// End:0x65
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		bHulkSmash = true;
	}
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	StartTrace = __NFUN_215__(StartTrace, __NFUN_212__(X, Instigator.CollisionRadius));
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	TurnOffHint();
	sledgeproj = __NFUN_278__(Class'AWInventory.SledgeProjectile', Instigator,, StartTrace, AdjustedAim);
	// End:0x150
	if(__NFUN_155__(BloodTextureIndex, 0))
	{
		sledgeproj.BloodTextureIndex = BloodTextureIndex;
		sledgeproj.Skins[1] = BloodTextures[__NFUN_147__(BloodTextureIndex, 1)];
	}
	// End:0x1AC
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x1AC
		if(__NFUN_119__(p2p, none))
		{
			p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
		}
	}
	// End:0x1EB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(sledgeproj, none), __NFUN_129__(sledgeproj.bDeleteMe)), __NFUN_129__(bHulkSmash)))
	{
		__NFUN_113__('DownWeaponEmpty');
		ClientThrownEmpty(false);		
	}
	else
	{
		__NFUN_113__('Idle');
		ClientThrownEmpty(true);
	}
	// End:0x21A
	if(sledgeproj.bMadePickup)
	{
		sledgeproj.SetupForDestroy();
	}
	// End:0x243
	if(__NFUN_130__(__NFUN_119__(ThirdPersonActor, none), __NFUN_129__(bHulkSmash)))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
