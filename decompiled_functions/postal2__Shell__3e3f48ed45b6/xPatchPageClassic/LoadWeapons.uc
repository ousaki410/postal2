Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.LoadWeapons'
function LoadWeapons()
{
	local @NULL List;

	i = 0;
	J0x07:

	// End:0x13C [Loop If]
	if(__NFUN_150__(i, NewWeaponsList.Length))
	{
		WClass = NewWeaponsList[i].WeaponClass;
		pclass = NewWeaponsList[i].PickupClass;
		aClass = NewWeaponsList[i].AmmoClass;
		// End:0x132
		if(__NFUN_123__(WClass, ""))
		{
			p2weap = Class<P2Weapon>(DynamicLoadObject(WClass, Class'Core.Class'));
			// End:0x10F
			if(__NFUN_119__(p2weap, none))
			{
				List = xWeaponList(Exclude.Items.Append(Class'Shell.xWeaponList'));
				List.WeaponName = p2weap.default.ItemName;
				List.WeaponClass = WClass;
				List.PickupClass = pclass;
				List.AmmoClass = aClass;
				// [Explicit Continue]
				goto J0x132;
			}
			__NFUN_232__(__NFUN_168__("Bad weapon pickup entry:", WClass));
		}
		J0x132:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	j = 0;
	J0x143:

	// End:0x230 [Loop If]
	if(__NFUN_150__(j, GetGameSingle().xManager.ClassicModeExceptionList.Length))
	{
		ExceptionClass = GetGameSingle().xManager.ClassicModeExceptionList[j];
		// End:0x226
		if(__NFUN_123__(ExceptionClass, ""))
		{
			List = xWeaponList(Exclude.Items).FindWeapon(ExceptionClass);
			// End:0x1F8
			if(__NFUN_119__(List, none))
			{
				List.Remove();
				Include.Items.AppendItem(List);
				// [Explicit Continue]
				goto J0x226;
			}
			__NFUN_231__(__NFUN_112__("Unknown weapon in exceptions list: ", ExceptionClass));
		}
		J0x226:

		__NFUN_165__(j);
		// [Loop Continue]
		goto J0x143;
	}
	Exclude.Sort();
	// End:0x28A
	if(__NFUN_119__(Include.Items.Next, none))
	{
		Include.SetSelectedItem(xWeaponList(Include.Items.Next));		
	}
	else
	{
		// End:0x2D2
		if(__NFUN_119__(Exclude.Items.Next, none))
		{
			Exclude.SetSelectedItem(xWeaponList(Exclude.Items.Next));
		}
	}
	return;
}
