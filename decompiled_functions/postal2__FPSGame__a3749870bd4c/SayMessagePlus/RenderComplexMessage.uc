Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SayMessagePlus.RenderComplexMessage'
static function RenderComplexMessage()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(RelatedPRI_1, none))
	{
		return;
	}
	Canvas.SetDrawColor(0, 255, 0);
	Canvas.__NFUN_465__(__NFUN_112__(RelatedPRI_1.PlayerName, ": "), false);
	Canvas.SetPos(Canvas.CurX, __NFUN_175__(Canvas.CurY, YL));
	Canvas.SetDrawColor(0, 128, 0);
	Canvas.__NFUN_465__(MessageString, false);
	return;
}
