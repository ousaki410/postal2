Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.SetupController'
function SetupController()
{
	local @NULL A;

	// End:0x26
	if(__NFUN_130__(__NFUN_119__(ControllerClass, none), __NFUN_114__(Controller, none)))
	{
		Controller = __NFUN_278__(ControllerClass);
	}
	// End:0x5B
	if(__NFUN_119__(Controller, none))
	{
		Controller.Possess(self);
		__NFUN_184__(AIController(Controller).Skill, SkillModifier);
	}
	// End:0xB0
	if(__NFUN_130__(__NFUN_255__(AIScriptTag, 'None'), __NFUN_255__(AIScriptTag, 'None')))
	{
		// End:0x94
		foreach __NFUN_304__(Class'Engine.AIScript', A, AIScriptTag)
		{
			// End:0x94
			break;			
		}		
		// End:0xB0
		if(__NFUN_119__(A, none))
		{
			A.TakeOver(self);
		}
	}
	return;
}
