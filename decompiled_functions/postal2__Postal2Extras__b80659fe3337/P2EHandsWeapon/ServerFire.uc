Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.ServerFire'
function ServerFire()
{
	// End:0x41
	if(__NFUN_129__(Level.Game.bIsSingleplayer))
	{
		P2MoCapPawn(Instigator).ServerFollowMe();
		PlayFiring();
		__NFUN_113__('NormalFire');		
	}
	else
	{
		// End:0x56
		if(__NFUN_119__(HeldActor, none))
		{
			ThrowHeldActor(true);			
		}
		else
		{
			FindHoldableActor();
		}
	}
	return;
}
