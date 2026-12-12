Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLMountedWeaponPawn.SetupAnims'
simulated function SetupAnims()
{
	LinkAnims();
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	MovementAnims[0] = 's_walk1';
	MovementAnims[1] = 's_walk1';
	MovementAnims[2] = 's_strafel';
	MovementAnims[3] = 's_strafer';
	return;
}
