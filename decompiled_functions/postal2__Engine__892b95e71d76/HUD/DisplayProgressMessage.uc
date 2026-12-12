Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.DisplayProgressMessage'
simulated function DisplayProgressMessage()
{
	local @NULL Canvas;

	PlayerOwner.ProgressTimeOut = __NFUN_244__(PlayerOwner.ProgressTimeOut, __NFUN_174__(Level.TimeSeconds, float(8)));
	Canvas.Style = 1;
	UseLargeFont(Canvas);
	YOffset = __NFUN_171__(0.3000000, Canvas.ClipY);
	i = 0;
	J0x71:

	// End:0x136 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		Canvas.DrawColor = PlayerOwner.ProgressColor[i];
		Canvas.__NFUN_464__(PlayerOwner.ProgressMessage[i], XL, YL);
		Canvas.SetPos(__NFUN_171__(0.5000000, __NFUN_175__(Canvas.ClipX, XL)), YOffset);
		Canvas.__NFUN_465__(PlayerOwner.ProgressMessage[i], false);
		__NFUN_184__(YOffset, __NFUN_174__(YL, float(1)));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x71;
	}
	Canvas.SetDrawColor(255, 255, 255);
	return;
}
