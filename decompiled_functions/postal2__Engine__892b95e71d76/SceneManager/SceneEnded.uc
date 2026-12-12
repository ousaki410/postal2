Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.SceneManager.SceneEnded'
event SceneEnded()
{
	local @NULL NextScene;

	bIsSceneStarted = false;
	// End:0x65
	if(__NFUN_154__(int(Affect), int(0)))
	{
		// End:0x2B
		if(bLooping)
		{
			NextScene = self;			
		}
		else
		{
			// End:0x65
			if(__NFUN_130__(__NFUN_255__(NextSceneTag, 'None'), __NFUN_255__(NextSceneTag, 'None')))
			{
				// End:0x64
				foreach __NFUN_313__(Class'Engine.SceneManager', NextScene, NextSceneTag)
				{
					// End:0x64
					break;					
				}				
			}
		}
	}
	// End:0x87
	if(__NFUN_119__(NextScene, none))
	{
		NextScene.PrecedingScenesPawn = OldPawn;		
	}
	else
	{
		Cleanup();
	}
	__NFUN_117__('Trigger');
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "SceneEnded(): Tag='"), string(Tag)), "' NextSceneTag='"), string(NextSceneTag)), "'"));
	return;
}
