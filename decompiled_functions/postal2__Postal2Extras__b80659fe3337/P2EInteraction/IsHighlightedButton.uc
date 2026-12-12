Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.IsHighlightedButton'
function IsHighlightedButton()
{
	local int idx;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(ViewportOwner.WindowsMouseX, pos.X), __NFUN_177__(ViewportOwner.WindowsMouseY, pos.Y)), __NFUN_176__(ViewportOwner.WindowsMouseX, __NFUN_174__(pos.X, __NFUN_171__(__NFUN_171__(float(ButtonTexture.USize), Buttons[idx].Scale.X), CanvasScale)))), __NFUN_176__(ViewportOwner.WindowsMouseY, __NFUN_174__(pos.Y, __NFUN_171__(__NFUN_171__(float(ButtonTexture.VSize), Buttons[idx].Scale.Y), CanvasScale))));
	return;
}
