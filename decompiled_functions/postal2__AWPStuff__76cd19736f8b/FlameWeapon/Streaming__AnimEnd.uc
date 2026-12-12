Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.FlameWeapon.Streaming.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x5A
	if(NotDedOnServer())
	{
		// End:0x4E
		if(__NFUN_130__(AmmoType.HasAmmo(), __NFUN_132__(Instigator.PressingFire(), __NFUN_130__(bBotFiring, bBotDone))))
		{
			PlayFiring();			
		}
		else
		{
			EndStreaming();
			ServerEndStreaming();
		}
	}
	return;
}
