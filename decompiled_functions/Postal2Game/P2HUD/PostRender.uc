Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.PostRender'
simulated event PostRender()
{
	local @NULL Canvas;

	// End:0xD6
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.CurrentScreen.ShouldDrawHUD()), __NFUN_129__(AreAnyRootWindowsRunning())))
	{
		// End:0x90
		if(__NFUN_129__(PlayerOwner.bBehindView))
		{
			// End:0x90
			if(__NFUN_130__(__NFUN_119__(PawnOwner, none), __NFUN_119__(PawnOwner.MyFoot, none)))
			{
				PawnOwner.MyFoot.RenderOverlays(Canvas);
			}
		}
		super(HUD).PostRender(Canvas);
		// End:0xD6
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			P2GameInfoSingle(Level.Game).RenderOverlays(Canvas);
		}
	}
	DrawIssuedToText(Canvas);
	// End:0x168
	if(__NFUN_130__(__NFUN_119__(OurPlayer, none), __NFUN_132__(__NFUN_132__(OurPlayer.bHUDCrosshair, OurPlayer.bForceCrosshair), OurPlayer.ThirdPersonView)))
	{
		bForcedCrosshair = __NFUN_132__(OurPlayer.bForceCrosshair, OurPlayer.bNoCustomCrosshairs);
		DrawCrossHair(Canvas, Scale, bForcedCrosshair);
	}
	// End:0x1E5
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(AreAnyRootWindowsRunning(), __NFUN_119__(PawnOwner, none)), __NFUN_119__(P2Weapon(PawnOwner.Weapon), none)), OurPlayer.bForceViewmodel), __NFUN_129__(OurPlayer.bBehindView)))
	{
		P2Weapon(PawnOwner.Weapon).RenderOverlays(Canvas);
	}
	// End:0x257
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.bEnableSubtitles), __NFUN_177__(SubBoxSize, float(0))), __NFUN_132__(__NFUN_129__(bHideHUD), __NFUN_119__(OurPlayer.ViewTarget, OurPlayer.Pawn))))
	{
		DrawSubtitles(Canvas);
	}
	// End:0x43E
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(P2GameInfoSingle(Level.Game).bNeverDrawTime)))
	{
		// End:0x379
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(P2GameInfoSingle(Level.Game).bStrictTime), __NFUN_132__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.CurrentScreen.ShouldDrawHUD())), __NFUN_129__(AreAnyRootWindowsRunning())), __NFUN_119__(PawnOwner, none)), __NFUN_151__(PawnOwner.Health, 0)), __NFUN_114__(Level.Pauser, none)), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(PlayerOwner.__NFUN_281__('PlayerPrepSave'))))
		{
			DrawTimeOnScreen(Canvas);			
		}
		else
		{
			// End:0x3D8
			if(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).bStrictTime, __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(IsMainMenuRunning())))
			{
				DrawTimeOnScreen(Canvas);				
			}
			else
			{
				// End:0x43E
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none), __NFUN_218__(P2GameInfoSingle(Level.Game).TheGameState.TimeStop, vect(0.0000000, 0.0000000, 0.0000000))))
				{
					DrawTimeOnScreen(Canvas);
				}
			}
		}
	}
	return;
}
