Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.DrawStatusMessage'
function DrawStatusMessage()
{
	local @NULL Canvas;

	Canvas.Font = Fonts[7];
	Canvas.bCenter = false;
	Canvas.__NFUN_464__(StatusMessage, XL, YL);
	Canvas.SetPos(__NFUN_174__(__NFUN_171__(0.5000000, __NFUN_175__(Canvas.ClipX, XL)), float(2)), __NFUN_174__(__NFUN_171__(0.5000000, __NFUN_175__(Canvas.ClipY, YL)), float(2)));
	Canvas.SetDrawColor(0, 0, 0);
	Canvas.__NFUN_465__(StatusMessage, false);
	Canvas.SetPos(__NFUN_171__(0.5000000, __NFUN_175__(Canvas.ClipX, XL)), __NFUN_171__(0.5000000, __NFUN_175__(Canvas.ClipY, YL)));
	Canvas.SetDrawColor(200, 0, 0);
	Canvas.__NFUN_465__(StatusMessage, false);
	return;
}
