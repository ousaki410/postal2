Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.CheckToDoHit'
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
