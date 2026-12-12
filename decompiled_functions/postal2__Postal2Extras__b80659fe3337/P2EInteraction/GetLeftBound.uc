Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.GetLeftBound'
function GetLeftBound()
{
	local @NULL Canvas;

	StandardWidth = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
	ScreenRemainder = __NFUN_172__(__NFUN_175__(Canvas.ClipX, StandardWidth), float(2));
	return __NFUN_172__(ScreenRemainder, Canvas.ClipX);
	return;
}
