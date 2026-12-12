Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.DrawCrossHair'
simulated function DrawCrossHair()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(CrossHair, none))
	{
		return;
	}
	XLength = 32.0000000;
	Canvas.bNoSmooth = false;
	Canvas.SetPos(__NFUN_171__(0.5030000, __NFUN_175__(Canvas.ClipX, XLength)), __NFUN_171__(0.5040000, __NFUN_175__(Canvas.ClipY, XLength)));
	Canvas.Style = 3;
	Canvas.SetDrawColor(255, 255, 255);
	Canvas.__NFUN_466__(CrossHair, XLength, XLength, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.bNoSmooth = true;
	Canvas.Style = Style;
	return;
}
