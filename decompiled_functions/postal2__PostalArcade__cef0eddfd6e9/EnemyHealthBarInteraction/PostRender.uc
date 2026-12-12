Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.EnemyHealthBarInteraction.PostRender'
simulated function PostRender()
{
	local @NULL Canvas;

	// End:0x16
	if(__NFUN_114__(PlayerCanvas, none))
	{
		PlayerCanvas = Canvas;
	}
	Canvas.SetDrawColor(255, 255, 255, 255);
	Canvas.Style = 1;
	// End:0xA3
	if(__NFUN_119__(BackgroundTexture, none))
	{
		Canvas.SetPos(GetXDrawPosition(BackgroundPositionRatioX, BackgroundScale, BackgroundSize), GetYDrawPosition(BackgroundPositionRatioY, BackgroundScale, BackgroundSize));
		Canvas.DrawIcon(BackgroundTexture, __NFUN_171__(GetScale(), BackgroundScale));
	}
	// End:0x108
	if(__NFUN_119__(HeadTexture, none))
	{
		Canvas.SetPos(GetXDrawPosition(HeadPositionRatioX, HeadScale, HeadSize), GetYDrawPosition(HeadPositionRatioY, HeadScale, HeadSize));
		Canvas.DrawIcon(HeadTexture, __NFUN_171__(GetScale(), HeadScale));
	}
	// End:0x217
	if(__NFUN_119__(BarTexture, none))
	{
		Canvas.SetDrawColor(0, 0, 0, 255);
		Canvas.SetPos(GetXDrawPosition(BarBackgroundPositionRatioX, BarScale, BarSize), GetYDrawPosition(BarBackgroundPositionRatioY, BarScale, BarSize));
		Canvas.DrawRect(BarTexture, __NFUN_171__(BarBackgroundDrawLengthX, GetScale()), __NFUN_171__(BarBackgroundDrawLengthY, GetScale()));
		Canvas.SetDrawColor(255, 255, 255, 255);
		Canvas.SetPos(GetXDrawPosition(BarPositionRatioX, BarScale, BarSize), GetYDrawPosition(BarPositionRatioY, BarScale, BarSize));
		Canvas.DrawRect(BarTexture, __NFUN_171__(__NFUN_171__(BarDrawLengthX, GetXDrawLengthRatio()), GetScale()), __NFUN_171__(BarDrawLengthY, GetScale()));
	}
	return;
}
