Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.SetDrawingRegion'
static final function SetDrawingRegion()
{
	local @NULL C;

	default.DrawRegionStack.Length = __NFUN_146__(default.DrawRegionStack.Length, 1);
	i = __NFUN_147__(default.DrawRegionStack.Length, 1);
	default.DrawRegionStack[i].X = int(C.OrgX);
	default.DrawRegionStack[i].Y = int(C.OrgY);
	default.DrawRegionStack[i].W = int(C.ClipX);
	default.DrawRegionStack[i].H = int(C.ClipY);
	__NFUN_185__(NewClipX, __NFUN_245__(0.0000000, __NFUN_175__(float(default.DrawRegionStack[i].X), NewOrgX)));
	__NFUN_185__(NewClipY, __NFUN_245__(0.0000000, __NFUN_175__(float(default.DrawRegionStack[i].Y), NewOrgY)));
	C.OrgX = __NFUN_246__(NewOrgX, float(default.DrawRegionStack[i].X), float(__NFUN_146__(default.DrawRegionStack[i].X, default.DrawRegionStack[i].W)));
	C.OrgY = __NFUN_246__(NewOrgY, float(default.DrawRegionStack[i].Y), float(__NFUN_146__(default.DrawRegionStack[i].Y, default.DrawRegionStack[i].H)));
	C.ClipX = __NFUN_244__(__NFUN_175__(float(__NFUN_146__(default.DrawRegionStack[i].X, default.DrawRegionStack[i].W)), NewOrgX), NewClipX);
	C.ClipY = __NFUN_244__(__NFUN_175__(float(__NFUN_146__(default.DrawRegionStack[i].Y, default.DrawRegionStack[i].H)), NewOrgY), NewClipY);
	return true;
	return;
}
