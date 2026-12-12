Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.CheckToDoHit'
function CheckToDoHit()
{
	local float DeltaTime;

	__NFUN_184__(CurrentDeltaTimeForHit, DeltaTime);
	// End:0x55
	if(__NFUN_130__(__NFUN_179__(CurrentDeltaTimeForHit, DeltaTimeForHit), AmmoType.HasAmmo()))
	{
		DoHit(TraceAccuracy, 0.0000000, 0.0000000);
		__NFUN_185__(CurrentDeltaTimeForHit, DeltaTimeForHit);
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
