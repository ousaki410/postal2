Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSliderControl.KeyDown'
function KeyDown()
{
	local int Key;

	C = GetPlayerOwner().Player.Console;
	switch(Key)
	{
		// End:0x6A
		case int(C.37):
			// End:0x57
			if(__NFUN_155__(Step, 0))
			{
				SetValue(__NFUN_175__(Value, float(Step)));				
			}
			else
			{
				SetValue(__NFUN_175__(Value, float(1)));
			}
			// End:0x106
			break;
		// End:0xAF
		case int(C.39):
			// End:0x9C
			if(__NFUN_155__(Step, 0))
			{
				SetValue(__NFUN_174__(Value, float(Step)));				
			}
			else
			{
				SetValue(__NFUN_174__(Value, float(1)));
			}
			// End:0x106
			break;
		// End:0xCD
		case int(C.36):
			SetValue(MinValue);
			// End:0x106
			break;
		// End:0xEB
		case int(C.35):
			SetValue(MaxValue);
			// End:0x106
			break;
		// End:0xFFFF
		default:
			super.KeyDown(Key, X, Y);
			// End:0x106
			break;
			break;
	}
	return;
}
