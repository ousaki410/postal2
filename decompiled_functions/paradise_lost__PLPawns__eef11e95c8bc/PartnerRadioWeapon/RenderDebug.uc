Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.RenderDebug'
simulated function RenderDebug()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(PartnerController, none))
	{
		return;
	}
	Canvas.Font = CommandMenuItemFont;
	Canvas.Style = 1;
	Canvas.SetDrawColor(0, 255, 0, 255);
	CanvasScale.X = __NFUN_172__(Canvas.ClipX, float(1024));
	CanvasScale.Y = __NFUN_172__(Canvas.ClipY, float(768));
	OrigFontScale.X = Canvas.FontScaleX;
	OrigFontScale.Y = Canvas.FontScaleY;
	Canvas.FontScaleX = __NFUN_171__(DebugTextRendering.Scale.X, CanvasScale.Y);
	Canvas.FontScaleY = __NFUN_171__(DebugTextRendering.Scale.Y, CanvasScale.Y);
	DebugFontPos.X = __NFUN_171__(Canvas.ClipX, DebugTextRendering.pos.X);
	DebugFontPos.Y = __NFUN_171__(Canvas.ClipY, DebugTextRendering.pos.Y);
	Canvas.FontScaleX = OrigFontScale.X;
	Canvas.FontScaleY = OrigFontScale.Y;
	return;
}
