Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.ShowErrands'
function ShowErrands()
{
	local string SendToURL;

	MapInit();
	// End:0xC1
	if(__NFUN_155__(FindUnrevealedErrand(-1), -1))
	{
		Mode = 1;
		PostRevealSendToURL = SendToURL;
		// End:0xAC
		if(__NFUN_132__(__NFUN_123__(SendToURL, ""), bWantFancyFadeIn))
		{
			bUnpauseAfterReaveal = bWantFancyFadeIn;
			bFadeGameInOut = false;
			FadeInGameTime = 0.0000000;
			FadeOutGameTime = 0.0000000;
			bFadeScreenInOut = false;
			FadeInScreenTime = 0.0000000;
			FadeOutScreenTime = 0.0000000;
			bFancyMapFade = true;
			AfterFadeInScreen = 'RevealErrandsAlphaIn';
			MapStart(false, true);			
		}
		else
		{
			AfterFadeInScreen = 'RevealErrands';
			MapStart(false);
		}		
	}
	else
	{
		Show();
	}
	return;
}
