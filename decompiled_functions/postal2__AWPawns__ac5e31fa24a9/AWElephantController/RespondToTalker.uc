Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantController.RespondToTalker'
function RespondToTalker()
{
	local @NULL Talker;

	// End:0x38
	if(__NFUN_114__(Attacker, none))
	{
		// End:0x25
		if(__NFUN_178__(__NFUN_195__(), 0.5000000))
		{
			GotoStateSave('Rearup');			
		}
		else
		{
			GotoStateSave('Trumpet');
		}
		StateChange = 1;
	}
	return;
}
