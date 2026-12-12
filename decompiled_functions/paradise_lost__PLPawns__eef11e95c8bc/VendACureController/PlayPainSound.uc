Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.PlayPainSound'
function PlayPainSound()
{
	local @NULL PainDialog;

	PainDialog = PainSounds[__NFUN_167__(PainSounds.Length)];
	Pawn.__NFUN_264__(PainDialog, 5, 1.0000000, false, 300.0000000);
	bPlayPainSound = false;
	AddTimer(GetRangeValue(PainSoundInterval), 'EnablePainSound', false);
	return;
}
