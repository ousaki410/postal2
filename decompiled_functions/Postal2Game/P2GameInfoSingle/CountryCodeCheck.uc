Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CountryCodeCheck'
function CountryCodeCheck()
{
	local string CountryCode;

	xPatchManagerCheck();
	// End:0xD2
	if(__NFUN_122__(SavedCountryCode, ""))
	{
		GetPlayer().ConsoleCommand("set input MiddleMouse Reload");
		GetPlayer().ConsoleCommand("set input G MiddleFinger");
		GetPlayer().ConsoleCommand("set input Y GetDown");
		// End:0xD2
		if(__NFUN_153__(BodiesSliderMax, 15))
		{
			GetPlayer().ConsoleCommand("set P2GameInfo BodiesSliderMax 15");
		}
	}
	// End:0x178
	if(__NFUN_123__(SavedCountryCode, CountryCode))
	{
		// End:0x11A
		if(__NFUN_132__(__NFUN_132__(__NFUN_122__(CountryCode, "RU"), __NFUN_122__(CountryCode, "ZH")), __NFUN_122__(CountryCode, "PL")))
		{
			bLocalize = true;			
		}
		else
		{
			bLocalize = false;
		}
		GetPlayer().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLocalizedDialog"), string(bLocalize)));
		SavedCountryCode = CountryCode;
	}
	return;
}
