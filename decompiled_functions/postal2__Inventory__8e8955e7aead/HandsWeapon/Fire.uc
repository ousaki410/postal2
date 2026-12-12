Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.HandsWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x86
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Instigator), none), __NFUN_114__(Bot(Instigator.Controller), none)), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer))))
	{
		ServerFire();
		// End:0x83
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			PlayFiring();
			__NFUN_113__('ClientFiring');
		}		
	}
	else
	{
		// End:0xC9
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_129__(UsingOldHands())))
		{
			P2Player(Instigator.Controller).FlipMiddleFinger();
		}
	}
	TurnOffHint();
	return;
}
