Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuHolidays.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xCC
		case 1:
			i = 0;
			J0x23:

			// End:0xC9 [Loop If]
			if(__NFUN_150__(i, HolidayCheckbox.Length))
			{
				// End:0xBF
				if(__NFUN_114__(C, HolidayCheckbox[i]))
				{
					UseGame = GetGameSingle();
					// End:0x97
					if(HolidayCheckbox[i].bChecked)
					{
						UseGame.AddHolidayOverride(UseGame.Holidays[i].HolidayName);
						// [Explicit Continue]
						goto J0xBF;
					}
					UseGame.DelHolidayOverride(UseGame.Holidays[i].HolidayName);
				}
				J0xBF:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x23;
			}
			// End:0xF2
			break;
		// End:0xEF
		case 2:
			switch(C)
			{
				// End:0xE9
				case BackChoice:
					GoBack();
					// End:0xEC
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xF2
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
