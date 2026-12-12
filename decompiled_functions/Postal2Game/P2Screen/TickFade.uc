Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.TickFade'
function TickFade()
{
	local float Percent;

	// End:0xBF
	if(__NFUN_181__(FadeStartTime, float(0)))
	{
		// End:0x28
		if(__NFUN_178__(FadeDuration, float(0)))
		{
			Percent = 1.0000000;			
		}
		else
		{
			Percent = __NFUN_172__(__NFUN_175__(ViewportOwner.Actor.Level.TimeSecondsAlways, FadeStartTime), FadeDuration);
		}
		// End:0x81
		if(__NFUN_179__(Percent, 1.0000000))
		{
			Percent = 1.0000000;
			FadeStartTime = 0.0000000;
		}
		// End:0xA6
		if(bFadeIn)
		{
			FadeAlpha = __NFUN_174__(1.0000000, __NFUN_171__(Percent, 254.0000000));			
		}
		else
		{
			FadeAlpha = __NFUN_175__(255.0000000, __NFUN_171__(Percent, 254.0000000));
		}
	}
	return;
}
