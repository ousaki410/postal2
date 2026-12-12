Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Console.Typing.PostRender'
function PostRender()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.Font = Font'Engine.ConsoleFont';
	OutStr = __NFUN_112__(__NFUN_168__("(>", TypedStr), "_");
	Canvas.__NFUN_464__(OutStr, XL, YL);
	Canvas.SetPos(0.0000000, __NFUN_175__(__NFUN_175__(Canvas.ClipY, float(6)), YL));
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBK', Canvas.ClipX, __NFUN_174__(YL, float(6)), 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.SetPos(0.0000000, __NFUN_175__(__NFUN_175__(Canvas.ClipY, float(8)), YL));
	Canvas.SetDrawColor(0, 255, 0);
	Canvas.__NFUN_466__(Texture'Engine.ConsoleBdr', Canvas.ClipX, 2.0000000, 0.0000000, 0.0000000, 32.0000000, 32.0000000);
	Canvas.SetPos(0.0000000, __NFUN_175__(__NFUN_175__(Canvas.ClipY, float(3)), YL));
	Canvas.bCenter = false;
	Canvas.__NFUN_465__(OutStr, false);
	return;
}
