Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowButton.Paint'
function Paint()
{
	local @NULL C;

	C.Font = Root.Fonts[Font];
	// End:0xAF
	if(bDisabled)
	{
		// End:0xAC
		if(__NFUN_119__(DisabledTexture, none))
		{
			// End:0x62
			if(bUseRegion)
			{
				DrawRegion(C, ImageX, ImageY, DisabledRegion, DisabledTexture);				
			}
			else
			{
				// End:0x92
				if(bStretched)
				{
					DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, DisabledTexture);					
				}
				else
				{
					DrawClippedTexture(C, ImageX, ImageY, DisabledTexture);
				}
			}
		}		
	}
	else
	{
		// End:0x13B
		if(bMouseDown)
		{
			// End:0x138
			if(__NFUN_119__(DownTexture, none))
			{
				// End:0xEE
				if(bUseRegion)
				{
					DrawRegion(C, ImageX, ImageY, DownRegion, DownTexture);					
				}
				else
				{
					// End:0x11E
					if(bStretched)
					{
						DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, DownTexture);						
					}
					else
					{
						DrawClippedTexture(C, ImageX, ImageY, DownTexture);
					}
				}
			}			
		}
		else
		{
			// End:0x1C7
			if(MouseIsOver())
			{
				// End:0x1C4
				if(__NFUN_119__(OverTexture, none))
				{
					// End:0x17A
					if(bUseRegion)
					{
						DrawRegion(C, ImageX, ImageY, OverRegion, OverTexture);						
					}
					else
					{
						// End:0x1AA
						if(bStretched)
						{
							DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, OverTexture);							
						}
						else
						{
							DrawClippedTexture(C, ImageX, ImageY, OverTexture);
						}
					}
				}				
			}
			else
			{
				// End:0x247
				if(__NFUN_119__(UpTexture, none))
				{
					// End:0x1FD
					if(bUseRegion)
					{
						DrawRegion(C, ImageX, ImageY, UpRegion, UpTexture);						
					}
					else
					{
						// End:0x22D
						if(bStretched)
						{
							DrawStretchedTexture(C, ImageX, ImageY, WinWidth, WinHeight, UpTexture);							
						}
						else
						{
							DrawClippedTexture(C, ImageX, ImageY, UpTexture);
						}
					}
				}
			}
		}
	}
	// End:0x268
	if(__NFUN_123__(Text, ""))
	{
		LookAndFeel.Control_DrawText(self, C);
	}
	return;
}
