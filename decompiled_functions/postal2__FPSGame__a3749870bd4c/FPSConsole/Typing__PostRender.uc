Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsole.Typing.PostRender'
function PostRender()
{
	local @NULL Canvas;

	Canvas.Font = Font'Engine.ConsoleFont';
	OutStr = __NFUN_112__(__NFUN_168__(">", TypedStr), "_");
	Canvas.__NFUN_464__(OutStr, XL, YL);
	Height = __NFUN_174__(YL, float(6));
	// End:0x6F
	if(__NFUN_176__(SlideUp, Height))
	{
		__NFUN_184__(SlideUp, float(2));
	}
	Canvas.Style = 5;
	Canvas.SetDrawColor(0, 0, 0, 100);
	Canvas.SetPos(0.0000000, __NFUN_175__(Canvas.ClipY, SlideUp));
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBK', Canvas.ClipX, SlideUp, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.Style = 5;
	Canvas.SetDrawColor(220, 0, 0, 100);
	Canvas.SetPos(0.0000000, __NFUN_175__(__NFUN_175__(Canvas.ClipY, SlideUp), float(1)));
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBdr', Canvas.ClipX, 1.0000000, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.Style = 1;
	Canvas.SetDrawColor(220, 220, 220);
	Canvas.SetPos(10.0000000, __NFUN_174__(__NFUN_175__(Canvas.ClipY, SlideUp), float(3)));
	Canvas.bCenter = false;
	Canvas.__NFUN_465__(OutStr, false);
	return;
}
