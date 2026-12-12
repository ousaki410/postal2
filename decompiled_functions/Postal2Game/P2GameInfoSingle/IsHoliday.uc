Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.IsHoliday'
function IsHoliday()
{
	local name HolidayName;

	// End:0x0B
	if(bNoHolidays)
	{
		return false;
	}
	// End:0x1B
	if(IsHolidayOverridden(HolidayName))
	{
		return true;
	}
	i = 0;
	J0x22:

	// End:0x3AA [Loop If]
	if(__NFUN_150__(i, Holidays.Length))
	{
		// End:0x3A0
		if(__NFUN_132__(__NFUN_254__(Holidays[i].HolidayName, HolidayName), __NFUN_254__(HolidayName, 'ANY_HOLIDAY')))
		{
			j = 0;
			J0x64:

			// End:0x38F [Loop If]
			if(__NFUN_150__(j, Holidays[i].Dates.Length))
			{
				// End:0xD2
				if(__NFUN_181__(Holidays[i].Dates[j].Year.Min, float(0)))
				{
					YearMin = int(Holidays[i].Dates[j].Year.Min);					
				}
				else
				{
					YearMin = Level.Year;
				}
				// End:0x139
				if(__NFUN_181__(Holidays[i].Dates[j].Month.Min, float(0)))
				{
					MonthMin = int(Holidays[i].Dates[j].Month.Min);					
				}
				else
				{
					MonthMin = Level.Month;
				}
				// End:0x1A0
				if(__NFUN_181__(Holidays[i].Dates[j].Day.Min, float(0)))
				{
					DayMin = int(Holidays[i].Dates[j].Day.Min);					
				}
				else
				{
					DayMin = Level.Day;
				}
				// End:0x207
				if(__NFUN_181__(Holidays[i].Dates[j].Year.Max, float(0)))
				{
					YearMax = int(Holidays[i].Dates[j].Year.Max);					
				}
				else
				{
					YearMax = Level.Year;
				}
				// End:0x26E
				if(__NFUN_181__(Holidays[i].Dates[j].Month.Max, float(0)))
				{
					MonthMax = int(Holidays[i].Dates[j].Month.Max);					
				}
				else
				{
					MonthMax = Level.Month;
				}
				// End:0x2D5
				if(__NFUN_181__(Holidays[i].Dates[j].Day.Max, float(0)))
				{
					DayMax = int(Holidays[i].Dates[j].Day.Max);					
				}
				else
				{
					DayMax = Level.Day;
				}
				// End:0x385
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_153__(Level.Day, DayMin), __NFUN_153__(Level.Month, MonthMin)), __NFUN_153__(Level.Year, YearMin)), __NFUN_152__(Level.Day, DayMax)), __NFUN_152__(Level.Month, MonthMax)), __NFUN_152__(Level.Year, YearMax)))
				{
					return true;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x64;
			}
			// End:0x3A0
			if(__NFUN_255__(HolidayName, 'ANY_HOLIDAY'))
			{
				return false;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x22;
	}
	return false;
	return;
}
