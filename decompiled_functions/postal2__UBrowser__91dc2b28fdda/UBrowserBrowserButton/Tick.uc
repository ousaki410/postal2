Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBrowserButton.Tick'
function Tick()
{
	local float Delta;

	// End:0x76
	if(bSpin)
	{
		__NFUN_184__(CurrentTime, Delta);
		// End:0x73
		if(__NFUN_177__(CurrentTime, 0.0333300))
		{
			UpTexture = LogoImages[CurrentFrame];
			OverTexture = UpTexture;
			DownTexture = UpTexture;
			__NFUN_165__(CurrentFrame);
			// End:0x68
			if(__NFUN_153__(CurrentFrame, LogoCount))
			{
				CurrentFrame = 0;
			}
			CurrentTime = 0.0000000;
		}		
	}
	else
	{
		UpTexture = LogoImages[0];
		OverTexture = UpTexture;
		DownTexture = UpTexture;
	}
	return;
}
