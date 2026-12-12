Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.VRReduxInv.Activated.ExamineGame'
function ExamineGame()
{
	local float ReturnValue;

	// End:0x58
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		PlayerController(Instigator.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Instigator.Controller), 'June2016Mall');
	}
	PlayI = __NFUN_167__(DudeReduxVoice.Length);
	// End:0x98
	if(__NFUN_119__(Owner, none))
	{
		__NFUN_267__(Owner.Location);
		__NFUN_298__(Owner);
		__NFUN_264__(DudeReduxVoice[PlayI]);
	}
	return GetSoundDuration(DudeReduxVoice[PlayI]);
	return;
}
