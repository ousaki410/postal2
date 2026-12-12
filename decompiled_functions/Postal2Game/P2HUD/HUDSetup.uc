Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.HUDSetup'
simulated function HUDSetup()
{
	local @NULL Canvas;

	super.HUDSetup(Canvas);
	// End:0x20
	if(__NFUN_114__(OurPlayer, none))
	{
		PawnOwner = none;		
	}
	else
	{
		// End:0x54
		if(__NFUN_114__(OurPlayer.ViewTarget, OurPlayer))
		{
			PawnOwner = P2Pawn(OurPlayer.Pawn);			
		}
		else
		{
			// End:0xB1
			if(__NFUN_130__(OurPlayer.ViewTarget.__NFUN_303__('Pawn'), __NFUN_119__(Pawn(OurPlayer.ViewTarget).Controller, none)))
			{
				PawnOwner = P2Pawn(OurPlayer.ViewTarget);				
			}
			else
			{
				// End:0xE1
				if(__NFUN_119__(OurPlayer.Pawn, none))
				{
					PawnOwner = P2Pawn(OurPlayer.Pawn);					
				}
				else
				{
					PawnOwner = none;
				}
			}
		}
	}
	UltraWideOffsetX = 0.0000000;
	Canvas.Reset();
	Canvas.SpaceX = 0.0000000;
	Canvas.bNoSmooth = true;
	Style = 3;
	Canvas.Style = Style;
	Canvas.DrawColor = WhiteColor;
	AspectRatio = __NFUN_172__(CanvasHeight, CanvasWidth);
	Canvas.Font = MyFont.GetFont(2, false, CanvasWidth);
	// End:0x1DB
	if(__NFUN_178__(AspectRatio, 0.5900000))
	{
		Nearest16By10 = OurPlayer.GetSixteenByTenResolution(Canvas);
		UltraWideOffsetX = __NFUN_172__(__NFUN_175__(CanvasWidth, Nearest16By10), float(2));
		CanvasWidth = Nearest16By10;
	}
	HudBackgroundXOffset = -0.0650000;
	Scale = __NFUN_172__(OurPlayer.GetFourByThreeResolution(Canvas), float(1024));
	return;
}
