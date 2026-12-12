Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Wind.PostBeginPlay'
function PostBeginPlay()
{
	__NFUN_280__(float(UpdateFreqTime), true);
	angle = float(__NFUN_167__(int(6.2800002)));
	OldAcc.X = 0.0000000;
	OldAcc.Y = 0.0000000;
	angle = __NFUN_171__(float(StartAngle), 0.0174600);
	super(Actor).PostBeginPlay();
	return;
}
