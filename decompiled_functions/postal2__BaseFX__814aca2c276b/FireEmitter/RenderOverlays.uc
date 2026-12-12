Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	// End:0x37
	if(__NFUN_130__(__NFUN_181__(Damage, float(0)), __NFUN_154__(0, 1)))
	{
		tempcolor.R = 255;
		Canvas.DrawColor = tempcolor;
	}
	return;
}
