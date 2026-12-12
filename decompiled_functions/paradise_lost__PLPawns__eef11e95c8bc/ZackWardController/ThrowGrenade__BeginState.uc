Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.ThrowGrenade.BeginState'
function BeginState()
{
	LogDebug("Entered ThrowGrenade state...");
	bCanThrowGrenade = false;
	bPreppingGrenade = true;
	Focus = Player;
	// End:0x75
	if(__NFUN_119__(ZackWard, none))
	{
		// End:0x66
		if(ShouldUseMolotov())
		{
			ZackWard.PlayMolotovLightSound();			
		}
		else
		{
			ZackWard.PlayGrenadePinPullSound();
		}
	}
	PlayAnimByDuration(GrenadeThrowAnim, GrenadeThrowTime);
	PlayGrenadeThrowTaunt();
	__NFUN_280__(GrenadeThrowTime, false);
	AddTimer(GrenadeThrowCooldownTime, 'EnableGrenadeThrow', false);
	return;
}
