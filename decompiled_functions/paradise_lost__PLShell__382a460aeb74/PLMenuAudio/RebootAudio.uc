Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.RebootAudio'
function RebootAudio()
{
	GetPlayerOwner().ConsoleCommand("SOUND_REBOOT");
	FPSGameInfo(GetPlayerOwner().Level.Game).RestoreMusicAfterAudioReboot();
	// End:0xB4
	if(__NFUN_130__(__NFUN_123__(GetPlayerOwner().Level.Song, ""), __NFUN_123__(GetPlayerOwner().Level.Song, "None")))
	{
		GetPlayerOwner().ClientSetMusic(GetPlayerOwner().Level.Song, 1);
	}
	return;
}
