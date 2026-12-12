Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.SuicideBomber.PostBeginPlay'
event PostBeginPlay()
{
	TimedMarkerMade.static.NotifyControllersStatic(Level, TimedMarkerMade, self, self, TimedMarkerMade.default.CollisionRadius, Location);
	super(AWPerson).PostBeginPlay();
	return;
}
