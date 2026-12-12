Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.FadeOutScreen.BeginState'
function BeginState()
{
	MaybeLog("P2Screen.FadeOutScreen.BeginState()");
	// End:0x57
	if(__NFUN_155__(SongHandle, 0))
	{
		GetGameSingle().StopMusicExt(SongHandle, FadeOutSongTime);
		SongHandle = 0;
	}
	// End:0x7C
	if(__NFUN_119__(FadeOutScreenSound, none))
	{
		GetSoundActor().__NFUN_264__(FadeOutScreenSound, 1,,,,,, false);
	}
	// End:0x91
	if(bFadeScreenInOut)
	{
		SetFadeOut(FadeOutScreenTime, true);
	}
	DelayedGotoState(FadeOutScreenTime, 'FadeInGame');
	return;
}
