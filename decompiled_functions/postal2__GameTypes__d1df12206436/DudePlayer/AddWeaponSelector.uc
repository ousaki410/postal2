Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.AddWeaponSelector'
function AddWeaponSelector()
{
	local int i;

	// End:0x33
	if(__NFUN_130__(__NFUN_123__(CustomWeaponSelectorClassName, ""), __NFUN_255__(CustomWeaponSelectorName, 'None')))
	{
		WeaponSelectorClassName = CustomWeaponSelectorClassName;
		WeaponSelectorName = CustomWeaponSelectorName;
	}
	assert(__NFUN_119__(DynamicLoadObject(WeaponSelectorClassName, Class'Core.Class'), none));
	i = 0;
	J0x50:

	// End:0xC6 [Loop If]
	if(__NFUN_150__(i, Player.LocalInteractions.Length))
	{
		// End:0xBC
		if(Player.LocalInteractions[i].__NFUN_303__(WeaponSelectorName))
		{
			WeaponSelector = P2WeaponSelector(Player.LocalInteractions[i]);
			WeaponSelector.RefreshSelector();
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x50;
	}
	// End:0xFE
	if(__NFUN_114__(WeaponSelector, none))
	{
		WeaponSelector = P2WeaponSelector(Player.InteractionMaster.AddInteraction(WeaponSelectorClassName, Player));
	}
	return;
}
