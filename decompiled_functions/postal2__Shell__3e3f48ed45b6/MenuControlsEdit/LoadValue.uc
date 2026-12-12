Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.LoadValue'
function LoadValue()
{
	local @NULL ctrl;

	UnloadValue(bind);
	bind.ctrl = ctrl;
	iIter = 0;
	// End:0x9C
	if(ctrl.bIsAxis)
	{
		J0x30:

		iKey = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("FINDAXIS", ctrl.strAlias), string(iIter))));
		// End:0x87
		if(__NFUN_155__(iKey, 0))
		{
			SetKey(bind, iKey, -1);
		}
		__NFUN_165__(iIter);
		// End:0x30
		if(!(__NFUN_154__(iKey, 0)))
			goto J0x30;		
	}
	else
	{
		J0x9C:

		iKey = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_112__(__NFUN_112__("BINDING2KEYVAL \"", ctrl.strAlias), "\""), string(iIter))));
		// End:0x100
		if(__NFUN_155__(iKey, 0))
		{
			SetKey(bind, iKey, -1);
		}
		__NFUN_165__(iIter);
		// End:0x9C
		if(!(__NFUN_154__(iKey, 0)))
			goto J0x9C;
	}
	return;
}
