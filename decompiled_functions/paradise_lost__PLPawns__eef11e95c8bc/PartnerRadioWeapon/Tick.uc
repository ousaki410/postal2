Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.Tick'
event Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	// End:0x4E
	if(__NFUN_176__(PartnerSpawnCurTime, PartnerSpawnDelay))
	{
		PartnerSpawnCurTime = __NFUN_244__(__NFUN_174__(PartnerSpawnCurTime, DeltaTime), PartnerSpawnDelay);
		// End:0x4E
		if(__NFUN_180__(PartnerSpawnCurTime, PartnerSpawnDelay))
		{
			SpawnPartner(GetPartnerSpawnLocation());
		}
	}
	// End:0x6A
	if(__NFUN_119__(RadioBoltOn, none))
	{
		RadioBoltOn.__NFUN_299__(Rotation);
	}
	return;
}
