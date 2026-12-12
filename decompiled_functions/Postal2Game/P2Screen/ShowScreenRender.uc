Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.ShowScreenRender'
function ShowScreenRender()
{
	local @NULL Canvas;

	Canvas.Reset();
	RenderScreen(Canvas);
	RenderMsg(Canvas);
	RenderFadeScreen(Canvas, FadeAlpha);
	// End:0x100
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bShowSubtitles, __NFUN_119__(ViewportOwner.Actor, none)), __NFUN_119__(ViewportOwner.Actor.myHUD, none)), __NFUN_119__(P2HUD(ViewportOwner.Actor.myHUD), none)))
	{
		H = P2HUD(ViewportOwner.Actor.myHUD);
		// End:0x100
		if(__NFUN_130__(H.OurPlayer.bEnableSubtitles, __NFUN_177__(H.SubBoxSize, float(0))))
		{
			H.DrawSubtitles(Canvas);
		}
	}
	return;
}
