Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x58
	if(__NFUN_154__(int(Action), int(1)))
	{
		i = 0;
		J0x17:

		// End:0x58 [Loop If]
		if(__NFUN_150__(i, EndKeys.Length))
		{
			// End:0x4E
			if(__NFUN_154__(int(Key), EndKeys[i]))
			{
				bPlayerWantsToEnd = true;
				bHandled = true;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17;
		}
	}
	return bHandled;
	return;
}
