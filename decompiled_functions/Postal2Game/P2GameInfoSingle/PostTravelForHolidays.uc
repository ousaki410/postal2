Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PostTravelForHolidays'
function PostTravelForHolidays()
{
	local @NULL PlayerPawn;

	i = 0;
	J0x07:

	// End:0x138 [Loop If]
	if(__NFUN_150__(i, Holidays.Length))
	{
		// End:0x12E
		if(IsHoliday(Holidays[i].HolidayName))
		{
			// End:0xC1
			if(__NFUN_254__(Holidays[i].HolidayName, 'SeasonalStPatricks'))
			{
				// End:0xC0
				foreach __NFUN_304__(Class'Engine.ZoneInfo', Zone)
				{
					// End:0xBF
					if(__NFUN_130__(__NFUN_119__(Zone.Class, Class'Engine.SkyZoneInfo'), Zone.bUseGlobalFog))
					{
						Zone.bUseGlobalFog = false;
						Zone.DistanceFogStart = 50000.0000000;
						Zone.DistanceFogEnd = 50000.0000000;
					}					
				}				
			}
			// End:0x12E
			if(__NFUN_130__(__NFUN_123__(ParseLevelName(Level.GetLocalURL()), MainMenuURL), __NFUN_254__(Holidays[i].HolidayName, 'SeasonalHalloween')))
			{
				default.MainMenuURL = "Startup-Halloween";
				MainMenuURL = "Startup-Halloween";
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
