Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowURLTextArea.TextAreaClipText'
function TextAreaClipText()
{
	local @NULL C;

	Text = S;
	X = DrawX;
	Y = DrawY;
	J0x21:

	// End:0x36E [Loop If]
	if(__NFUN_123__(Text, ""))
	{
		ProcessText(C, Text, NextBlock, W, H, bLink);
		// End:0x76
		if(__NFUN_155__(int(bLink), 0))
		{
			C.SetDrawColor(0, 0, 255);			
		}
		else
		{
			C.SetDrawColor(255, 255, 255);
		}
		GetMouseXY(ClickX, ClickY);
		bOverLink = __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(bLink), 0), __NFUN_176__(DrawX, ClickX)), __NFUN_177__(__NFUN_174__(DrawX, W), ClickX)), __NFUN_176__(DrawY, ClickY)), __NFUN_177__(__NFUN_174__(DrawY, H), ClickY));
		// End:0x11B
		if(bOverLink)
		{
			Cursor = Root.HandCursor;
		}
		// End:0x308
		if(__NFUN_130__(bOverLink, __NFUN_132__(bMouseDown, bReleased)))
		{
			// End:0x2E2
			if(bReleased)
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__("Clicked URL: >>", NextBlock), "<<"));
				// End:0x19A
				if(__NFUN_124__(__NFUN_128__(NextBlock, 7), "http://"))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", NextBlock));
				}
				// End:0x1D0
				if(__NFUN_124__(__NFUN_128__(NextBlock, 6), "ftp://"))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", NextBlock));
				}
				// End:0x209
				if(__NFUN_124__(__NFUN_128__(NextBlock, 9), "telnet://"))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", NextBlock));
				}
				// End:0x242
				if(__NFUN_124__(__NFUN_128__(NextBlock, 9), "gopher://"))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ", NextBlock));
				}
				// End:0x27D
				if(__NFUN_124__(__NFUN_128__(NextBlock, 4), "www."))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start http://", NextBlock));
				}
				// End:0x2BA
				if(__NFUN_124__(__NFUN_128__(NextBlock, 4), "ftp."))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_112__("start ftp://", NextBlock));					
				}
				else
				{
					// End:0x2DF
					if(__NFUN_124__(__NFUN_128__(NextBlock, 9), "postal2://"))
					{
						LaunchUnrealURL(NextBlock);
					}
				}				
			}
			else
			{
				C.SetDrawColor(255, 0, 0);
			}
			// End:0x308
			if(bReleased)
			{
				bReleased = false;
			}
		}
		// End:0x345
		if(__NFUN_155__(int(bLink), 0))
		{
			DrawStretchedTexture(C, DrawX, __NFUN_175__(__NFUN_174__(DrawY, H), float(1)), W, 1.0000000, Texture'UWindow.WhiteTexture');
		}
		ClipText(C, DrawX, DrawY, NextBlock);
		__NFUN_184__(DrawX, W);
		// [Loop Continue]
		goto J0x21;
	}
	return;
}
