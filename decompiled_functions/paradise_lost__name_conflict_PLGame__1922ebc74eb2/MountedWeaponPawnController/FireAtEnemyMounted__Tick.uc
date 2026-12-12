Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.Tick'
event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.__NFUN_267__(GetMountedWeaponOffset());
	Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	return;
}
