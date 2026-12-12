Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.DelHolidayOverride'
function DelHolidayOverride()
{
	local name HolidayName;

	J0x00:
	// End:0x56 [Loop If]
	if(IsHolidayOverridden(HolidayName))
	{
		i = 0;
		J0x15:

		// End:0x53 [Loop If]
		if(__NFUN_150__(i, HolidayOverrides.Length))
		{
			// End:0x49
			if(__NFUN_254__(HolidayOverrides[i], HolidayName))
			{
				HolidayOverrides.Remove(i, 1);
				// [Explicit Break]
				goto J0x53;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x15;
		}
		J0x53:

		// [Loop Continue]
		goto J0x00;
	}
	__NFUN_536__();
	return;
}
