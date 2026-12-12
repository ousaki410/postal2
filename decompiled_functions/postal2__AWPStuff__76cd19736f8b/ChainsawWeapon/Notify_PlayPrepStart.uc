Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.Notify_PlayPrepStart'
function Notify_PlayPrepStart()
{
	// End:0x2D
	if(__NFUN_114__(Instigator.Weapon, self))
	{
		Instigator.__NFUN_264__(PrepStartSound, 0, 1.0000000, true);
	}
	return;
}
