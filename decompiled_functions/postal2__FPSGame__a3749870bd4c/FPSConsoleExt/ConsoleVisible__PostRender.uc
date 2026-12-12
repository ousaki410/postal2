Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsoleExt.ConsoleVisible.PostRender'
function PostRender()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	Canvas.Font = Font'Engine.ConsoleFont';
	Canvas.bCenter = false;
	yclip = __NFUN_171__(Canvas.ClipY, 0.5000000);
	Canvas.__NFUN_464__("X", fw, fh);
	Canvas.SetPos(0.0000000, 0.0000000);
	Canvas.SetDrawColor(255, 255, 255, 100);
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBK', Canvas.ClipX, yclip, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.SetPos(0.0000000, __NFUN_175__(yclip, float(1)));
	Canvas.SetDrawColor(220, 0, 0, 100);
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBdr', Canvas.ClipX, 1.0000000, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.Style = 1;
	Canvas.SetPos(0.0000000, __NFUN_175__(__NFUN_175__(yclip, float(5)), fh));
	Canvas.SetDrawColor(255, 255, 255, 255);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_168__(">", TypedStr), "_"));
	idx = __NFUN_147__(SBHead, SBPos);
	Y = __NFUN_175__(__NFUN_175__(__NFUN_175__(yclip, Y), float(5)), __NFUN_171__(fh, float(2)));
	// End:0x1ED
	if(__NFUN_154__(Scrollback.Length, 0))
	{
		return;
	}
	J0x1ED:

	// End:0x250 [Loop If]
	if(__NFUN_130__(__NFUN_177__(Y, fh), __NFUN_153__(idx, 0)))
	{
		Canvas.SetPos(0.0000000, Y);
		Canvas.__NFUN_465__(Scrollback[idx], false);
		__NFUN_166__(idx);
		__NFUN_185__(Y, fh);
		// [Loop Continue]
		goto J0x1ED;
	}
	return;
}
