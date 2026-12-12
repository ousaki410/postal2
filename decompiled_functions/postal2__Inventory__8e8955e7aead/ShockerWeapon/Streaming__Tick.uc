Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerWeapon.Streaming.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x23
	if(ReduceAmmo(DeltaTime))
	{
		TraceFire(TraceAccuracy, 0.0000000, 0.0000000);
	}
	// End:0x65
	if(NotDedOnServer())
	{
		// End:0x65
		if(__NFUN_129__(Instigator.PressingFire()))
		{
			ServerEndStreaming();
			// End:0x65
			if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
			{
				EndStreaming();
			}
		}
	}
	return;
}
