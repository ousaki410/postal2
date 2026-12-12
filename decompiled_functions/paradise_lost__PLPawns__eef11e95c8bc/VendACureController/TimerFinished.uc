Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'InitialStateAttackPlayer':
			InitialStateAttackPlayer();
			// End:0xC8
			break;
		// End:0x29
		case 'InitialStateAttackTag':
			InitialStateAttackTag();
			// End:0xC8
			break;
		// End:0x3B
		case 'WatchPlayer':
			__NFUN_113__('WatchPlayer');
			// End:0xC8
			break;
		// End:0x4C
		case 'IdleWaitFinished':
			IdleWaitFinished();
			// End:0xC8
			break;
		// End:0x5D
		case 'SwitchToRanged':
			SwitchToRanged();
			// End:0xC8
			break;
		// End:0x6E
		case 'RangedTargetWaitFinished':
			RangedTargetWaitFinished();
			// End:0xC8
			break;
		// End:0x7F
		case 'PlayIdleSound':
			PlayIdleSound();
			// End:0xC8
			break;
		// End:0x90
		case 'PlayCombatTauntSound':
			PlayCombatTauntSound();
			// End:0xC8
			break;
		// End:0xA1
		case 'ExitDazedState':
			ExitDazedState();
			// End:0xC8
			break;
		// End:0xB2
		case 'CraptrapGotIgnored':
			IdleWaitFinished();
			// End:0xC8
			break;
		// End:0xC5
		case 'EnablePainSound':
			bPlayPainSound = true;
			// End:0xC8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
