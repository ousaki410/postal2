Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserScreenshotCW.Paint'
function Paint()
{
	local @NULL C;

	L = UBrowserInfoClientWindow(GetParent(Class'UBrowser.UBrowserInfoClientWindow')).Server;
	// End:0x16E
	if(__NFUN_119__(L, none))
	{
		M = L.MapName;
		// End:0x16B
		if(__NFUN_123__(M, MapName))
		{
			MapName = M;
			// End:0x7E
			if(__NFUN_122__(MapName, ""))
			{
				Screenshot = none;
				MapTitle = "";
				MapAuthor = "";				
			}
			else
			{
				i = __NFUN_126__(__NFUN_235__(MapName), ".FUK");
				// End:0xB4
				if(__NFUN_155__(i, -1))
				{
					MapName = __NFUN_128__(MapName, i);
				}
				LevSumObject = DynamicLoadObject(__NFUN_112__(MapName, ".LevelSummary"), Class'Engine.LevelSummary', true);
				// End:0x154
				if(__NFUN_130__(__NFUN_119__(LevSumObject, none), __NFUN_119__(LevelSummary(LevSumObject), none)))
				{
					LevSum = LevelSummary(LevSumObject);
					MapTitle = LevSum.Title;
					MapAuthor = __NFUN_168__(AuthorByText, LevSum.Author);
					Screenshot = Texture(LevSum.Screenshot);					
				}
				else
				{
					Screenshot = none;
					MapTitle = "";
					MapAuthor = "";
				}
			}
		}		
	}
	else
	{
		Screenshot = none;
		MapName = "";
		MapTitle = "";
		MapAuthor = "";
	}
	super(UWindowWindow).Paint(C, X, Y);
	// End:0x372
	if(__NFUN_119__(Screenshot, none))
	{
		W = float(__NFUN_249__(int(WinWidth), Screenshot.USize));
		H = float(__NFUN_249__(int(WinHeight), Screenshot.VSize));
		// End:0x205
		if(__NFUN_177__(W, H))
		{
			W = H;
		}
		// End:0x21F
		if(__NFUN_177__(H, W))
		{
			H = W;
		}
		X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
		Y = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
		DrawStretchedTexture(C, X, Y, W, H, Screenshot);
		C.Font = Root.Fonts[0];
		// End:0x302
		if(__NFUN_123__(MapAuthor, ""))
		{
			TextSize(C, MapAuthor, W, H);
			X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			Y = __NFUN_175__(WinHeight, __NFUN_171__(H, float(2)));
			ClipText(C, X, Y, MapAuthor);
		}
		// End:0x372
		if(__NFUN_123__(MapTitle, ""))
		{
			TextSize(C, MapTitle, W, H);
			X = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			Y = __NFUN_175__(WinHeight, __NFUN_171__(H, float(3)));
			ClipText(C, X, Y, MapTitle);
		}
	}
	return;
}
