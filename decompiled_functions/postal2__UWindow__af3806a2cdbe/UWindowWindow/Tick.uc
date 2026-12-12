Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.Tick'
function Tick()
{
	local float Delta;

	// End:0x96
	if(__NFUN_155__(int(JoyRepeatKey), int(0)))
	{
		// End:0x2C
		if(__NFUN_177__(JoyRepeatStart, float(0)))
		{
			__NFUN_185__(JoyRepeatStart, Delta);			
		}
		else
		{
			// End:0x48
			if(__NFUN_177__(JoyRepeatLast, float(0)))
			{
				__NFUN_185__(JoyRepeatLast, Delta);				
			}
			else
			{
				__NFUN_185__(JoyRepeatDelay, 0.0100000);
				// End:0x6E
				if(__NFUN_176__(JoyRepeatDelay, 0.0500000))
				{
					JoyRepeatDelay = 0.0500000;
				}
				JoyRepeatLast = JoyRepeatDelay;
				Action = 1;
				HandleJoystick(JoyRepeatKey, Action, Delta);
			}
		}
	}
	return;
}
