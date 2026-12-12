Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.DebugLocalMessages'
simulated function DebugLocalMessages()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0x11D [Loop If]
	if(__NFUN_150__(i, 8))
	{
		Canvas.Style = 1;
		Canvas.SetDrawColor(255, 255, 255, 255);
		Canvas.Font = MyFont.GetFont(1, true, CanvasWidth);
		// End:0x8F
		if(__NFUN_119__(LocalMessages[i].Message, none))
		{
			Str = LocalMessages[i].StringMessage;			
		}
		else
		{
			Str = "-empty-";
		}
		Canvas.__NFUN_464__(Str, XL, YL);
		Canvas.SetPos(__NFUN_172__(__NFUN_175__(CanvasWidth, XL), float(2)), __NFUN_174__(__NFUN_172__(__NFUN_175__(CanvasHeight, __NFUN_171__(YL, float(8))), float(2)), __NFUN_171__(float(i), YL)));
		Canvas.__NFUN_465__(Str);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
