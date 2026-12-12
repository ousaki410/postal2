Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.ShowHaters'
function ShowHaters()
{
	local string SendToURL;

	MapInit();
	// End:0x64
	if(__NFUN_155__(FindNewHaters(-1), -1))
	{
		Mode = 3;
		PostRevealSendToURL = SendToURL;
		// End:0x4F
		if(__NFUN_123__(SendToURL, ""))
		{
			AfterFadeInScreen = 'NewHaters';
			MapStart(false);			
		}
		else
		{
			AfterFadeInScreen = 'NewHaters';
			MapStart(false);
		}		
	}
	else
	{
		Show();
	}
	return;
}
