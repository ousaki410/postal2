Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthCloud.Expanding.Tick'
simulated function Tick()
{
	local float DeltaTime;

	__NFUN_184__(DamageDistMag, __NFUN_171__(RadVel, DeltaTime));
	__NFUN_184__(Emitters[1].StartLocationRange.X.Max, __NFUN_171__(RadVel, DeltaTime));
	Emitters[1].StartLocationRange.X.Min = __NFUN_169__(Emitters[1].StartLocationRange.X.Max);
	Emitters[1].StartLocationRange.Y.Max = Emitters[1].StartLocationRange.X.Max;
	Emitters[1].StartLocationRange.Y.Min = Emitters[1].StartLocationRange.X.Min;
	Emitters[1].StartLocationRange.Z.Max = Emitters[1].StartLocationRange.X.Max;
	Emitters[1].StartLocationRange.Z.Min = Emitters[1].StartLocationRange.X.Min;
	Emitters[2].StartLocationRange = Emitters[1].StartLocationRange;
	Emitters[0].StartLocationRange.X.Max = __NFUN_172__(Emitters[1].StartLocationRange.X.Max, float(2));
	Emitters[0].StartLocationRange.X.Min = __NFUN_169__(Emitters[0].StartLocationRange.X.Max);
	Emitters[0].StartLocationRange.Y.Max = Emitters[0].StartLocationRange.X.Max;
	Emitters[0].StartLocationRange.Y.Min = Emitters[0].StartLocationRange.X.Min;
	Emitters[0].StartLocationRange.Z.Max = Emitters[0].StartLocationRange.X.Max;
	Emitters[0].StartLocationRange.Z.Min = Emitters[0].StartLocationRange.X.Min;
	CheckToHitActors(DeltaTime);
	CheckWalls();
	MoveCenter(DeltaTime);
	return;
}
