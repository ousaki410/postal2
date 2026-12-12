Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.TorsoGuts.Moving.Tick'
function Tick()
{
	local float DeltaTime;

	bDone = true;
	__NFUN_184__(SplitTime, DeltaTime);
	__NFUN_184__(TotalTime, DeltaTime);
	// End:0x6A
	if(__NFUN_176__(DrawScale3D.X, ScaleMax))
	{
		newv = DrawScale3D;
		__NFUN_184__(newv.X, __NFUN_171__(ScaleSpeed, DeltaTime));
		SetDrawScale3D(newv);
		bDone = false;
	}
	// End:0xB4
	if(__NFUN_177__(RelativeLocation.X, PosMax))
	{
		newv = RelativeLocation;
		__NFUN_184__(newv.X, __NFUN_171__(PosSpeed, DeltaTime));
		SetRelativeLocation(newv);
		bDone = false;
	}
	// End:0xE7
	if(__NFUN_177__(SplitTime, 0.5000000))
	{
		__NFUN_182__(ScaleSpeed, 0.9000000);
		__NFUN_182__(PosSpeed, 0.9500000);
		__NFUN_185__(SplitTime, 0.5000000);
	}
	// End:0x108
	if(__NFUN_132__(bDone, __NFUN_177__(TotalTime, 25.0000000)))
	{
		__NFUN_113__('None');
	}
	return;
}
