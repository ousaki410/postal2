Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.FadeInScreen.BeginState'
function BeginState()
{
	MaybeLog("P2Screen.FadeInScreen.BeginState()");
	// End:0x4E
	if(__NFUN_119__(FadeInScreenSound, none))
	{
		GetSoundActor().__NFUN_264__(FadeInScreenSound,,,,,,, false);
	}
	// End:0x7C
	if(__NFUN_123__(Song, ""))
	{
		SongHandle = GetGameSingle().PlayMusicExt(Song, FadeInSongTime,, false);
	}
	// End:0x91
	if(bFadeScreenInOut)
	{
		SetFadeIn(FadeInScreenTime, true);
	}
	// End:0xBC
	if(__NFUN_132__(__NFUN_254__(AfterFadeInScreen, 'None'), __NFUN_254__(AfterFadeInScreen, 'None')))
	{
		AfterFadeInScreen = 'FadeOutScreen';
	}
	OldPlayerFOV = ViewportOwner.Actor.DesiredFOV;
	ViewportOwner.Actor.ResetFOV();
	DelayedGotoState(FadeInScreenTime, AfterFadeInScreen);
	return;
}
