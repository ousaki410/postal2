Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.GetDayNumber'
function GetDayNumber()
{
	local int ReturnValue;

	// End:0x5B
	if(__NFUN_119__(DayCombo, none))
	{
		SelectedDay = DayCombo.GetValue();
		i = 0;
		J0x27:

		// End:0x5B [Loop If]
		if(__NFUN_150__(i, MaxDays))
		{
			// End:0x51
			if(__NFUN_122__(SelectedDay, Days[i]))
			{
				return i;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x27;
		}
	}
	return 0;
	return;
}
