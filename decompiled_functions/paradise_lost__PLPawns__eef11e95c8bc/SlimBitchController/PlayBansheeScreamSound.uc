Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.PlayBansheeScreamSound'
function PlayBansheeScreamSound()
{
	local float SoundDuration;

	BansheeScreamSound = BansheeScreamSounds[__NFUN_167__(BansheeScreamSounds.Length)];
	SoundDuration = GetSoundDuration(BansheeScreamSound);
	Pawn.__NFUN_264__(BansheeScreamSound, 5, 2.0000000, false, 500.0000000);
	bPlayPainSound = false;
	AddTimer(SoundDuration, 'EnablePainSound', false);
	return;
}
