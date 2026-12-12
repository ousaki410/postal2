Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.ClipText'
function ClipText()
{
	local @NULL Canvas;

	// End:0x16
	if(__NFUN_114__(myHUD, none))
	{
		FindMyHudFIX(Canvas);
	}
	// End:0x36
	if(__NFUN_114__(myHUD, none))
	{
		// End:0x35
		foreach __NFUN_313__(Class'FPSGame.FPSHUD', myHUD)
		{
			// End:0x35
			break;			
		}		
	}
	// End:0xC7
	if(__NFUN_119__(Canvas.Font, none))
	{
		SaveX = Canvas.CurX;
		SaveY = Canvas.CurY;
		Str = ParseForKeys(Str, Canvas);
		Canvas.__NFUN_469__(Str, bCheckHotkey);
		Canvas.SetPos(SaveX, SaveY);
		DrawIconsOverText(Canvas,,,, true);
	}
	return;
}
