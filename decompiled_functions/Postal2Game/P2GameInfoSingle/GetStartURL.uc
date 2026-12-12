Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.GetStartURL'
static function GetStartURL()
{
	local bool bIntroMap;

	// End:0x3B
	if(bIntroMap)
	{
		// End:0x30
		if(__NFUN_130__(__NFUN_123__(default.IntroURL, ""), __NFUN_129__(bIntroSkip)))
		{
			StartURL = default.IntroURL;			
		}
		else
		{
			StartURL = default.StartFirstDayURL;
		}
	}
	StartURL = __NFUN_112__(__NFUN_112__(StartURL, "?Game="), string(default.Class));
	return StartURL;
	return;
}
