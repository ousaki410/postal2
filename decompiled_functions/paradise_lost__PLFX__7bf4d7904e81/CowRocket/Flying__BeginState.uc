Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.CowRocket.Flying.BeginState'
function BeginState()
{
	// End:0x24
	if(PhysicsVolume.bWaterVolume)
	{
		Velocity = __NFUN_213__(0.6000000, Velocity);
	}
	__NFUN_264__(CatStartFlying, 1, 1.0000000, false, TransientSoundRadius, 1.0000000);
	__NFUN_280__(GetSoundDuration(CatStartFlying), false);
	__NFUN_259__('freefall');
	return;
}
