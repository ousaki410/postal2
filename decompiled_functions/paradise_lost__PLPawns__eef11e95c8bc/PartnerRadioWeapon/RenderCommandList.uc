Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.RenderCommandList'
simulated function RenderCommandList()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale.X = __NFUN_172__(Canvas.ClipX, float(1024));
	CanvasScale.Y = __NFUN_172__(Canvas.ClipY, float(768));
	// End:0x183
	if(__NFUN_119__(CommandMenuBox, none))
	{
		MenuBoxPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuRendering.pos.X);
		MenuBoxPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuRendering.pos.Y);
		Canvas.SetPos(MenuBoxPos.X, MenuBoxPos.Y);
		Canvas.__NFUN_466__(CommandMenuBox, __NFUN_171__(__NFUN_171__(float(CommandMenuBox.USize), CanvasScale.Y), CommandMenuRendering.Scale.X), __NFUN_171__(__NFUN_171__(float(CommandMenuBox.VSize), CanvasScale.Y), CommandMenuRendering.Scale.Y), 0.0000000, 0.0000000, float(CommandMenuBox.USize), float(CommandMenuBox.VSize));
	}
	Canvas.Font = CommandMenuItemFont;
	OrigFontScale.X = Canvas.FontScaleX;
	OrigFontScale.Y = Canvas.FontScaleY;
	Canvas.FontScaleX = __NFUN_171__(CommandMenuItemRendering.Scale.X, CanvasScale.Y);
	Canvas.FontScaleY = __NFUN_171__(CommandMenuItemRendering.Scale.Y, CanvasScale.Y);
	MenuItemPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuItemRendering.pos.X);
	MenuItemPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuItemRendering.pos.Y);
	i = 0;
	J0x278:

	// End:0x331 [Loop If]
	if(__NFUN_150__(i, CommandList.Length))
	{
		// End:0x2B1
		if(__NFUN_154__(i, CommandMenuIndex))
		{
			Canvas.SetDrawColor(255, 0, 0, 255);			
		}
		else
		{
			Canvas.SetDrawColor(255, 255, 255, 255);
		}
		Canvas.SetPos(MenuItemPos.X, __NFUN_174__(MenuItemPos.Y, __NFUN_171__(__NFUN_171__(float(i), CommandMenuItemPosOffset), Canvas.ClipY)));
		Canvas.__NFUN_465__(CommandList[i].Label);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x278;
	}
	Canvas.FontScaleX = OrigFontScale.X;
	Canvas.FontScaleY = OrigFontScale.Y;
	return;
}
