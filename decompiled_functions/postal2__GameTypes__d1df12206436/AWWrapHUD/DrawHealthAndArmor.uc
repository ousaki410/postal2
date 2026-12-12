Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWWrapHUD.DrawHealthAndArmor'
simulated function DrawHealthAndArmor()
{
	local @NULL Canvas;

	super(P2HUD).DrawHealthAndArmor(Canvas, Scale);
	// End:0x145
	if(__NFUN_130__(__NFUN_119__(AWDude(PawnOwner), none), __NFUN_151__(AWDude(PawnOwner).GaryHeads, 0)))
	{
		UseHeads = AWDude(PawnOwner).GaryHeads;
		Canvas.Style = 2;
		Canvas.DrawColor = DefaultIconColor;
		Canvas.SetPos(__NFUN_171__(__NFUN_174__(IconPos[HealthIndex].X, 0.0450000), CanvasWidth), __NFUN_171__(__NFUN_174__(IconPos[HealthIndex].Y, -0.0600000), CanvasHeight));
		Canvas.DrawIcon(GaryHeadTex, __NFUN_171__(Scale, 0.6000000));
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_171__(__NFUN_174__(IconPos[HealthIndex].X, 0.0400000), CanvasWidth), __NFUN_171__(__NFUN_174__(IconPos[HealthIndex].Y, -0.0200000), CanvasHeight), __NFUN_112__("", string(UseHeads)), 1);
	}
	return;
}
