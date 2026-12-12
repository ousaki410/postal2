Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.FastRockets'
exec function FastRockets()
{
	// End:0x1B
	if(__NFUN_129__(RecordCheater("FastRockets", true)))
	{
		return;
	}
	RocketConversion(Class'Inventory.LauncherProjectile', 3.0000000);
	RocketConversion(Class'Inventory.LauncherSeekingProjectile', 3.0000000);
	RocketConversion(Class'Inventory.LauncherSeekingProjectileTrad', 3.0000000);
	Outer.ClientMessage("Rocket speed increased");
	return;
}
