Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.SaveConfigs'
function SaveConfigs()
{
	local @NULL LI;

	super(UWindowWindow).SaveConfigs();
	i = 0;
	LI = xWeaponList(Include.Items.Next);
	J0x2F:

	// End:0xF8 [Loop If]
	if(__NFUN_119__(LI, none))
	{
		// End:0x70
		if(__NFUN_123__(LI.WeaponClass, ""))
		{
			TempExceptionsList[i] = LI.WeaponClass;
			__NFUN_165__(i);
		}
		// End:0xA6
		if(__NFUN_123__(LI.PickupClass, ""))
		{
			TempExceptionsList[i] = LI.PickupClass;
			__NFUN_165__(i);
		}
		// End:0xDC
		if(__NFUN_123__(LI.AmmoClass, ""))
		{
			TempExceptionsList[i] = LI.AmmoClass;
			__NFUN_165__(i);
		}
		LI = xWeaponList(LI.Next);
		// [Loop Continue]
		goto J0x2F;
	}
	GetGameSingle().xManager.ClassicModeExceptionList.Length = 0;
	GetGameSingle().xManager.ClassicModeExceptionList.Insert(0, TempExceptionsList.Length);
	i = 0;
	i = 0;
	J0x141:

	// End:0x185 [Loop If]
	if(__NFUN_150__(i, TempExceptionsList.Length))
	{
		GetGameSingle().xManager.ClassicModeExceptionList[i] = TempExceptionsList[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x141;
	}
	GetGameSingle().xManager.__NFUN_536__();
	return;
}
