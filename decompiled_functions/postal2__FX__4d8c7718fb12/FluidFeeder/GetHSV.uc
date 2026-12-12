Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.GetHSV'
function GetHSV()
{
	local byte H;

	Brightness = __NFUN_172__(__NFUN_171__(float(V), 1.4000000), 255.0000000);
	__NFUN_182__(Brightness, __NFUN_172__(0.7000000, __NFUN_174__(0.0100000, __NFUN_193__(Brightness))));
	Brightness = float(__NFUN_251__(int(Brightness), 0, 1));
	// End:0xB4
	if(__NFUN_150__(int(H), 86))
	{
		hue.X = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(85, int(H)))), float(85));
		hue.Y = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(int(H), 0))), float(85));
		hue.Z = 0.0000000;		
	}
	else
	{
		// End:0x11F
		if(__NFUN_150__(int(H), 171))
		{
			hue.X = 0.0000000;
			hue.Y = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(170, int(H)))), float(85));
			hue.Z = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(int(H), 85))), float(85));			
		}
		else
		{
			hue.X = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(int(H), 170))), float(85));
			hue.Y = 0.0000000;
			hue.Z = __NFUN_172__(__NFUN_171__(255.0000000, float(__NFUN_147__(255, int(H)))), float(84));
		}
	}
	return;
}
