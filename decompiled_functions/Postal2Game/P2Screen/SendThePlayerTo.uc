Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.ShowScreen.SendThePlayerTo'
function SendThePlayerTo()
{
	local string URL;

	SendPlayerURL = URL;
	PostSendState = NextState;
	// End:0x4D
	if(__NFUN_155__(SongHandle, 0))
	{
		GetGameSingle().StopMusicExt(SongHandle, FadeOutSongTime);
		SongHandle = 0;
		Duration = FadeOutSongTime;
	}
	DelayedGotoState(Duration, 'ShowScreenTravel');
	return;
}
