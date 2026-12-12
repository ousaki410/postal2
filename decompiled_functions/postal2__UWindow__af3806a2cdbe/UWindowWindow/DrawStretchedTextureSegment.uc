Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawStretchedTextureSegment'
final function DrawStretchedTextureSegment()
{
	local @NULL C;

	OrgX = C.OrgX;
	OrgY = C.OrgY;
	ClipX = C.ClipX;
	ClipY = C.ClipY;
	C.SetOrigin(__NFUN_174__(OrgX, __NFUN_171__(float(ClippingRegion.X), Root.GUIScale)), __NFUN_174__(OrgY, __NFUN_171__(float(ClippingRegion.Y), Root.GUIScale)));
	C.SetClip(__NFUN_171__(float(ClippingRegion.W), Root.GUIScale), __NFUN_171__(float(ClippingRegion.H), Root.GUIScale));
	C.SetPos(__NFUN_171__(__NFUN_175__(X, float(ClippingRegion.X)), Root.GUIScale), __NFUN_171__(__NFUN_175__(Y, float(ClippingRegion.Y)), Root.GUIScale));
	C.__NFUN_468__(Tex, __NFUN_171__(W, Root.GUIScale), __NFUN_171__(H, Root.GUIScale), tX, tY, tW, tH);
	C.SetClip(ClipX, ClipY);
	C.SetOrigin(OrgX, OrgY);
	return;
}
