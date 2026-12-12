Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.WaitForFrameRate.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	CurrentTime = ViewportOwner.Actor.Level.TimeSecondsAlways;
	// End:0xCB
	if(__NFUN_180__(FirstFrameTime, float(-1)))
	{
		FirstFrameTime = CurrentTime;
		MaybeLog(__NFUN_112__(__NFUN_112__("P2Screen.WaitForFrameRate.RenderScreen(): First frame after ", string(__NFUN_175__(CurrentTime, LastFrameTime))), " sec travel, now waiting for stable frame rate"));		
	}
	else
	{
		// End:0xEB
		if(__NFUN_178__(__NFUN_175__(CurrentTime, LastFrameTime), 0.5000000))
		{
			__NFUN_165__(ConsecGoodFrames);			
		}
		else
		{
			MaybeLog(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("P2Screen.WaitForFrameRate.RenderScreen(): Slow frame (", string(__NFUN_175__(CurrentTime, LastFrameTime))), " sec) after "), string(ConsecGoodFrames)), " good frames, resetting count"));
			ConsecGoodFrames = 0;
		}
	}
	LastFrameTime = CurrentTime;
	// End:0x218
	if(__NFUN_154__(ConsecGoodFrames, 10))
	{
		MaybeLog(__NFUN_112__(__NFUN_112__(__NFUN_112__("P2Screen.WaitForFrameRate.RenderScreen(): Frame rate is stable after ", string(__NFUN_175__(CurrentTime, FirstFrameTime))), " sec, going to state "), string(PostSendState)));
		bDone = true;
	}
	// End:0x2B5
	if(__NFUN_177__(__NFUN_175__(CurrentTime, FirstFrameTime), 5.0000000))
	{
		MaybeLog(__NFUN_112__(__NFUN_112__(__NFUN_112__("P2Screen.WaitForFrameRate.RenderScreen(): No stable frame rate after ", string(__NFUN_175__(CurrentTime, FirstFrameTime))), " sec, going to state "), string(PostSendState)));
		bDone = true;
	}
	global.RenderScreen(Canvas);
	// End:0x2D0
	if(bDone)
	{
		__NFUN_113__(PostSendState);
	}
	return;
}
