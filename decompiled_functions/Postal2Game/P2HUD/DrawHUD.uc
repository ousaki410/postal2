Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawHUD'
simulated function DrawHUD()
{
	local @NULL Canvas;

	HUDSetup(Canvas);
	DrawHudMsgs(Canvas);
	// End:0x75
	if(__NFUN_129__(bHideHUD))
	{
		// End:0x75
		if(DrawPlayerDeath(Canvas))
		{
			// End:0x75
			if(DrawPlayerStatus(Canvas))
			{
				DrawLocalMessages(Canvas);
				// End:0x75
				if(__NFUN_154__(0, 1))
				{
					// End:0x74
					foreach __NFUN_304__(Class'Engine.Emitter', checkem)
					{
						checkem.RenderOverlays(Canvas);						
					}					
				}
			}
		}
	}
	return;
}
