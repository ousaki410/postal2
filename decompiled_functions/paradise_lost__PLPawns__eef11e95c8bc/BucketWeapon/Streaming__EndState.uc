Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.Streaming.EndState'
function EndState()
{
	// End:0x3A
	if(__NFUN_177__(float(AmmoType.AmmoAmount), __NFUN_171__(0.7500000, float(AmmoType.MaxAmmo))))
	{
		Skins[2] = MilkTex;
	}
	// End:0x55
	if(__NFUN_119__(MilkingCow, none))
	{
		MilkingCow.BeingMilkedBy(none);
	}
	super.EndState();
	ForceEndFire();
	return;
}
