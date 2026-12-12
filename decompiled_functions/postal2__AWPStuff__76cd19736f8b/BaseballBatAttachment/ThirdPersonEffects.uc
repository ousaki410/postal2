Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatAttachment.ThirdPersonEffects'
simulated event ThirdPersonEffects()
{
	// End:0x60
	if(__NFUN_119__(Instigator, none))
	{
		// End:0x47
		if(BaseballBatWeapon(Instigator.Weapon).bAltFiring)
		{
			Instigator.PlayFiring(1.0000000, FiringMode);			
		}
		else
		{
			Instigator.PlayFiring(1.2500000, FiringMode);
		}
	}
	return;
}
