Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.SceneManager.Cleanup'
function Cleanup()
{
	local int SanityCheck;

	__NFUN_231__(__NFUN_168__(string(self), "Cleanup()"));
	// End:0xFA
	if(__NFUN_154__(int(Affect), int(0)))
	{
		// End:0xFA
		if(__NFUN_119__(PlayerController(Viewer), none))
		{
			// End:0xBC
			if(__NFUN_119__(OldPawn, none))
			{
				J0x3D:

				// End:0x8B [Loop If]
				if(__NFUN_130__(__NFUN_119__(AIController(OldPawn.Controller), none), __NFUN_150__(SanityCheck, 10)))
				{
					AIController(OldPawn.Controller).LeaveScripting();
					__NFUN_165__(SanityCheck);
					// [Loop Continue]
					goto J0x3D;
				}
				OldPawn.bDoTorsoTwist = true;
				PlayerController(Viewer).Possess(OldPawn);
				OldPawn = none;
			}
			PlayerController(Viewer).myHUD.bHideHUD = false;
			PlayerController(Viewer).myHUD.bCinematicView = false;
		}
	}
	Viewer.FinishedInterpolation();
	return;
}
