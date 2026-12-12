Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.PotOfGoldBeacon.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL RainbowScale;

	super.PostBeginPlay();
	// End:0x33
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x32
		if(__NFUN_119__(PlayerController(Player.Controller), none))
		{
			// End:0x33
			break;
		}		
	}	
	bInitializeRainbow = true;
	RainbowScale = DrawScale3D;
	RainbowScale.Z = 0.0000000;
	SetDrawScale3D(RainbowScale);
	return;
}
