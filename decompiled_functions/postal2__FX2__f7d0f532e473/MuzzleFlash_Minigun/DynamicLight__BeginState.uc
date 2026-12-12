Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.MuzzleFlash_Minigun.DynamicLight.BeginState'
simulated function BeginState()
{
	TickCount = 0;
	LightBrightness = RandRange(100.0000000, 200.0000000);
	LightRadius = RandRange(10.0000000, 20.0000000);
	LightType = FlashLightType;
	return;
}
