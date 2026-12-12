Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.PostLoadGame'
event PostLoadGame()
{
	super(Actor).PostLoadGame();
	// End:0x3D
	if(__NFUN_114__(LabMonkey, none))
	{
		LogDebug("ERROR: LabMonkey reference is null");
		return;
	}
	switch(__NFUN_284__())
	{
		// End:0x4A
		case 'Idle':
		// End:0x64
		case 'AttackEnemy':
			LabMonkey.PlayWaiting();
			// End:0x91
			break;
		// End:0x6C
		case 'MoveToGunRack':
		// End:0x74
		case 'MoveToPostalDude':
		// End:0x8E
		case 'MoveToEnemy':
			LabMonkey.PlayMoving();
			// End:0x91
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
