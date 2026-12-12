Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.UpdateRes'
private function UpdateRes()
{
	local float CanvasWidth;

	// End:0x1F
	if(__NFUN_178__(CanvasWidth, float(320)))
	{
		ResAdjustment = 0.0000000;		
	}
	else
	{
		// End:0x3E
		if(__NFUN_178__(CanvasWidth, float(512)))
		{
			ResAdjustment = 2.0000000;			
		}
		else
		{
			// End:0x5D
			if(__NFUN_178__(CanvasWidth, float(640)))
			{
				ResAdjustment = 3.0000000;				
			}
			else
			{
				// End:0x7C
				if(__NFUN_178__(CanvasWidth, float(800)))
				{
					ResAdjustment = 4.0000000;					
				}
				else
				{
					// End:0x9B
					if(__NFUN_178__(CanvasWidth, float(1024)))
					{
						ResAdjustment = 5.0000000;						
					}
					else
					{
						// End:0xBA
						if(__NFUN_179__(CanvasWidth, float(1280)))
						{
							ResAdjustment = 6.0000000;							
						}
						else
						{
							// End:0xD6
							if(__NFUN_179__(CanvasWidth, float(1600)))
							{
								ResAdjustment = 7.0000000;
							}
						}
					}
				}
			}
		}
	}
	FontSize = 0;
	J0xDD:

	// End:0x186 [Loop If]
	if(__NFUN_150__(FontSize, 4))
	{
		FontIndex = int(__NFUN_174__(float(FontSize), ResAdjustment));
		// End:0x139
		if(__NFUN_114__(CachedFonts[FontIndex], none))
		{
			CachedFonts[FontIndex] = Font(DynamicLoadObject(string(FontNames[FontIndex]), Class'Engine.Font'));
		}
		__NFUN_161__(FontIndex, 11);
		// End:0x17C
		if(__NFUN_114__(CachedFonts[FontIndex], none))
		{
			CachedFonts[FontIndex] = Font(DynamicLoadObject(string(FontNames[FontIndex]), Class'Engine.Font'));
		}
		__NFUN_165__(FontSize);
		// [Loop Continue]
		goto J0xDD;
	}
	// End:0x1C2
	if(__NFUN_176__(CanvasWidth, float(320)))
	{
		__NFUN_232__(__NFUN_112__("Stupid canvas width specified:", string(CanvasWidth)));
	}
	ResWidth = CanvasWidth;
	return;
}
