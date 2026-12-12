Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.SceneManager.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x6F
	if(__NFUN_154__(int(Affect), int(0)))
	{
		// End:0x6E
		foreach __NFUN_313__(Class'Engine.PlayerController', PC)
		{
			// End:0x6D
			if(__NFUN_130__(__NFUN_114__(PC.GetCurrentSceneManager(), none), __NFUN_132__(__NFUN_114__(PC.Pawn, none), __NFUN_152__(PC.Pawn.Health, 0))))
			{				
				return;
			}			
		}		
	}
	bIsRunning = true;
	bIsSceneStarted = false;
	__NFUN_118__('Trigger');
	return;
}
