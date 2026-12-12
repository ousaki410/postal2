Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.SetCanvasFontScale'
function SetCanvasFontScale()
{
	local @NULL Canvas;

	GetP2EUtils().GetClientResolution(PlayerOwner, V);
	CanvasScale = __NFUN_172__(V.Y, 1024.0000000);
	Canvas.FontScaleX = __NFUN_171__(FontScale.X, CanvasScale);
	Canvas.FontScaleY = __NFUN_171__(FontScale.Y, CanvasScale);
	return;
}
