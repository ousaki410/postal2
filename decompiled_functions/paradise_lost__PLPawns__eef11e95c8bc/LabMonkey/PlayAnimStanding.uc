Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.PlayAnimStanding'
simulated function PlayAnimStanding()
{
	// End:0x2C
	if(__NFUN_130__(__NFUN_119__(LabMonkeyController, none), LabMonkeyController.__NFUN_281__('Idle')))
	{
		__NFUN_260__('stand');		
	}
	else
	{
		// End:0x41
		if(__NFUN_154__(__NFUN_167__(2), 0))
		{
			__NFUN_260__('Shoot1');			
		}
		else
		{
			__NFUN_260__('Shoot2');
		}
	}
	return;
}
