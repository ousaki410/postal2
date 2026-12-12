Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsWeapon.PlayFiring'
simulated function PlayFiring()
{
	// End:0x91
	if(bRightFist)
	{
		AnimPlayed = __NFUN_167__(2);
		switch(AnimPlayed)
		{
			// End:0x39
			case 0:
				__NFUN_259__('right_jab', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot2Rand, __NFUN_195__())));
				// End:0x5B
				break;
			// End:0x58
			case 1:
				__NFUN_259__('right_uppercut', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot2Rand, __NFUN_195__())));
				// End:0x5B
				break;
			// End:0xFFFF
			default:
				break;
		}
		ThirdAnimUsed = __NFUN_146__(AnimPlayed, 2);
		// End:0x8E
		if(__NFUN_119__(WeaponAttachment(ThirdPersonActor), none))
		{
			WeaponAttachment(ThirdPersonActor).ThirdPersonEffects();
		}		
	}
	else
	{
		AnimPlayed = __NFUN_167__(2);
		switch(AnimPlayed)
		{
			// End:0xC1
			case 0:
				__NFUN_259__('left_jab', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())));
				// End:0xE3
				break;
			// End:0xE0
			case 1:
				__NFUN_259__('left_uppercut', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())));
				// End:0xE3
				break;
			// End:0xFFFF
			default:
				break;
		}
		ThirdAnimUsed = AnimPlayed;
		// End:0x112
		if(__NFUN_119__(WeaponAttachment(ThirdPersonActor), none))
		{
			WeaponAttachment(ThirdPersonActor).ThirdPersonEffects();
		}
	}
	bRightFist = __NFUN_129__(bRightFist);
	// End:0x138
	if(bShowHint1)
	{
		bShowHint1 = false;
		UpdateHudHints();
	}
	return;
}
