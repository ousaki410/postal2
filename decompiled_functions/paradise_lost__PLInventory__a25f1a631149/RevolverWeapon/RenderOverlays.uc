Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	super(P2DualWieldWeapon).RenderOverlays(Canvas);
	// End:0x88
	if(__NFUN_129__(bModeChecked))
	{
		// End:0x80
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none)))
		{
			ExecutionDisplayMode = int(P2GameInfoSingle(Level.Game).xManager.iRevolverMode);
		}
		bModeChecked = true;
	}
	ScreenX = float(__NFUN_145__(Canvas.SizeX, 2));
	// End:0xCE
	if(__NFUN_154__(ExecutionDisplayMode, 1))
	{
		ScreenY = float(__NFUN_145__(__NFUN_144__(Canvas.SizeY, 4), 5));		
	}
	else
	{
		ScreenY = __NFUN_172__(float(__NFUN_144__(Canvas.SizeY, 4)), 4.5000000);
	}
	// End:0x131
	if(__NFUN_154__(ExecutionDisplayMode, 1))
	{
		width = float(__NFUN_145__(Canvas.SizeX, 4));
		Height = float(__NFUN_145__(Canvas.SizeY, 20));		
	}
	else
	{
		width = float(__NFUN_145__(Canvas.SizeX, 8));
		Height = float(__NFUN_145__(Canvas.SizeY, 40));
	}
	Border = 2.0000000;
	perc = __NFUN_172__(float(ExecutionLevel), float(MaxExecutionLevel));
	CanvasScale = __NFUN_172__(Canvas.ClipY, float(768));
	Canvas.Style = 5;
	// End:0x399
	if(__NFUN_130__(__NFUN_155__(ExecutionDisplayMode, 2), __NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime())))
	{
		// End:0x26A
		if(__NFUN_154__(ExecutionDisplayMode, 1))
		{
			// End:0x26A
			if(__NFUN_119__(ExecutionBarIcon, none))
			{
				Canvas.SetDrawColor(255, 255, 255, 255);
				Canvas.SetPos(__NFUN_175__(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), __NFUN_171__(float(64), CanvasScale)), __NFUN_175__(ScreenY, __NFUN_171__(float(40), CanvasScale)));
				Canvas.DrawIcon(ExecutionBarIcon, CanvasScale);
			}
		}
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), ScreenY);
		Canvas.SetDrawColor(0, 0, 0, ExecutionBarColor.A);
		// End:0x2E8
		if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
		{
			Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, Height);
		}
		InnerWidth = __NFUN_175__(width, __NFUN_171__(float(2), Border));
		InnerHeight = __NFUN_175__(Height, __NFUN_171__(float(2), Border));
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(InnerWidth, float(2))), __NFUN_174__(ScreenY, Border));
		Canvas.DrawColor = ExecutionBarColor;
		// End:0x399
		if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
		{
			Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_171__(InnerWidth, perc), InnerHeight);
		}
	}
	// End:0x4A7
	if(__NFUN_119__(ExecutionReticle, none))
	{
		i = 0;
		J0x3AB:

		// End:0x4A7 [Loop If]
		if(__NFUN_150__(i, MarkedTargets.Length))
		{
			// End:0x49D
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MarkedTargets[i], none), __NFUN_119__(MarkedTargets[i].myHead, none)), IsInFieldOfVision(MarkedTargets[i])))
			{
				HeadDrawPos = Canvas.WorldToScreen(MarkedTargets[i].myHead.Location);
				Canvas.SetDrawColor(255, 255, 255, 200);
				Canvas.SetPos(__NFUN_175__(HeadDrawPos.X, __NFUN_171__(float(32), CanvasScale)), __NFUN_175__(HeadDrawPos.Y, __NFUN_171__(float(32), CanvasScale)));
				Canvas.DrawIcon(ExecutionReticle, CanvasScale);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3AB;
		}
	}
	return;
}
