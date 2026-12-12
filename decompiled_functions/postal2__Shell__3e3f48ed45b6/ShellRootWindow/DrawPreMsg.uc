Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.DrawPreMsg'
function DrawPreMsg()
{
	local @NULL Canvas;

	Line1 = "BETA TEST";
	Line2 = "NOT FOR PUBLIC RELEASE";
	Canvas.Font = MyFont.GetFont(3, false, Canvas.ClipX);
	Canvas.__NFUN_470__(Line1, w1, h1);
	SpacingY = __NFUN_171__(h1, 0.2500000);
	Canvas.Font = MyFont.GetFont(2, false, Canvas.ClipX);
	Canvas.__NFUN_470__(Line2, W2, h2);
	__NFUN_184__(W, float(__NFUN_250__(int(w1), int(W2))));
	__NFUN_184__(H, __NFUN_174__(__NFUN_174__(h1, h2), SpacingY));
	Canvas.Style = 5;
	Canvas.SetDrawColor(255, 255, 0, 128);
	Canvas.SetPos(__NFUN_174__(PreMsgX, __NFUN_172__(__NFUN_175__(W, w1), float(2))), PreMsgY);
	Canvas.__NFUN_465__(Line1);
	Canvas.SetPos(__NFUN_174__(PreMsgX, __NFUN_172__(__NFUN_175__(W, W2), float(2))), __NFUN_174__(__NFUN_174__(PreMsgY, h1), SpacingY));
	Canvas.__NFUN_465__(Line2);
	Canvas.Style = OldStyle;
	__NFUN_184__(PreMsgX, PreMsgDX);
	// End:0x215
	if(__NFUN_132__(__NFUN_176__(PreMsgX, float(0)), __NFUN_179__(__NFUN_174__(PreMsgX, W), Canvas.ClipX)))
	{
		PreMsgDX = __NFUN_169__(PreMsgDX);
	}
	__NFUN_184__(PreMsgY, PreMsgDY);
	// End:0x25C
	if(__NFUN_132__(__NFUN_176__(PreMsgY, float(0)), __NFUN_179__(__NFUN_174__(PreMsgY, H), Canvas.ClipY)))
	{
		PreMsgDY = __NFUN_169__(PreMsgDY);
	}
	return;
}
