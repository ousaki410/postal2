Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.PlayEnterSound'
function PlayEnterSound()
{
	local @NULL W;

	Now = W.Root.ViewportOwner.Actor.Level.TimeSecondsAlways;
	// End:0x52
	if(__NFUN_176__(Now, LastSoundTime))
	{
		LastSoundTime = 0.0000000;
	}
	// End:0x88
	if(__NFUN_177__(__NFUN_175__(Now, LastSoundTime), 0.0500000))
	{
		PlayThisLocalSound(W, MouseEnterSound, MouseEnterVolume);
		LastSoundTime = Now;
	}
	return;
}
