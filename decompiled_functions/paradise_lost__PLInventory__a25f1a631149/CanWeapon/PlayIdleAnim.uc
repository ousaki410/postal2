Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.CanWeapon.PlayIdleAnim'
simulated function PlayIdleAnim()
{
	local @NULL p2p;

	// End:0x31
	if(bWasFiring)
	{
		__NFUN_259__('Gesture_End', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
		bWasFiring = false;		
	}
	else
	{
		// End:0xFA
		if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_153__(AmmoType.AmmoAmount, AmmoType.MaxAmmo)))
		{
			checkg = P2GameInfoSingle(Level.Game);
			p2p = P2Player(Instigator.Controller);
			// End:0xF1
			if(__NFUN_119__(checkg, none))
			{
				checkg.CheckForErrandCompletion(self, none, none, p2p, false);
				// End:0xF1
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					p2p.GetEntryLevel().EvaluateAchievement(p2p, 'PLCollectMoney', true);
				}
			}
			SwapBackToHands();			
		}
		else
		{
			super.PlayIdleAnim();
		}
	}
	return;
}
