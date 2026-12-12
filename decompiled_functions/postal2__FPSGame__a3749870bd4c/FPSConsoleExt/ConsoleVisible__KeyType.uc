Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsoleExt.ConsoleVisible.KeyType'
function KeyType()
{
	local byte Key;

	// End:0x16
	if(__NFUN_132__(bIgnoreKeys, bConsoleKey))
	{
		return true;
	}
	// End:0x35
	if(__NFUN_119__(ViewportOwner, none))
	{
		PC = ViewportOwner.Actor;
	}
	// End:0xCD
	if(__NFUN_130__(bCtrl, __NFUN_119__(PC, none)))
	{
		// End:0x72
		if(__NFUN_154__(int(Key), 3))
		{
			PC.CopyToClipboard(TypedStr);
			return true;			
		}
		else
		{
			// End:0xA1
			if(__NFUN_154__(int(Key), 22))
			{
				TypedStr = __NFUN_112__(TypedStr, PC.PasteFromClipboard());
				return true;				
			}
			else
			{
				// End:0xCD
				if(__NFUN_154__(int(Key), 24))
				{
					PC.CopyToClipboard(TypedStr);
					TypedStr = "";
					return true;
				}
			}
		}
	}
	// End:0x114
	if(__NFUN_153__(int(Key), 32))
	{
		// End:0xFC
		if(__NFUN_123__(Unicode, ""))
		{
			TypedStr = __NFUN_112__(TypedStr, Unicode);			
		}
		else
		{
			TypedStr = __NFUN_112__(TypedStr, __NFUN_236__(int(Key)));
		}
		return true;
	}
	return true;
	return;
}
