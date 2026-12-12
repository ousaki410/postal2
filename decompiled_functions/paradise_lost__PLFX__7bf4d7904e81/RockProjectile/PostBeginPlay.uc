Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.RockProjectile.PostBeginPlay'
event PostBeginPlay()
{
	local int i;

	RotationRate = __NFUN_320__();
	i = __NFUN_167__(RandomRocks.Length);
	SetStaticMesh(RandomRocks[i].StaticMesh);
	// End:0x5B
	if(__NFUN_181__(RandomRocks[i].DrawScale, float(0)))
	{
		SetDrawScale(RandomRocks[i].DrawScale);
	}
	// End:0xCD
	if(__NFUN_155__(RandomRocks[i].Skins.Length, 0))
	{
		Skins.Length = RandomRocks[i].Skins.Length;
		j = 0;
		J0x91:

		// End:0xCD [Loop If]
		if(__NFUN_150__(j, Skins.Length))
		{
			Skins[j] = RandomRocks[i].Skins[j];
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x91;
		}
	}
	super(Actor).PostBeginPlay();
	return;
}
