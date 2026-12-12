Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.Streaming.Tick'
function Tick()
{
	local float DeltaTime;

	SnapUrineStreamToGun();
	bInfected = IsInfected();
	// End:0x62
	if(__NFUN_130__(ReduceAmmo(DeltaTime), bInfected))
	{
		Instigator.TakeDamage(2, Instigator, Instigator.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.GonorrheaDamage');
	}
	__NFUN_184__(PeeTime, DeltaTime);
	// End:0x11B
	if(__NFUN_129__(bSighed))
	{
		// End:0x11B
		if(__NFUN_176__(__NFUN_195__(), __NFUN_172__(PeeTime, 3.0000000)))
		{
			bSighed = true;
			// End:0x11B
			if(__NFUN_114__(P2Pawn(Instigator).MyBodyFire, none))
			{
				// End:0xEB
				if(__NFUN_129__(bInfected))
				{
					P2Pawn(Instigator).Say(P2Pawn(Instigator).myDialog.lPissing);					
				}
				else
				{
					P2Pawn(Instigator).Say(P2Pawn(Instigator).myDialog.lDude_HasDisease);
				}
			}
		}
	}
	return;
}
