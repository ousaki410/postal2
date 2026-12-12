Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.LoadValues'
function LoadValues()
{
	local array<@NULL> aControls;

	GetControls(aControls, aControlsLabel);
	aBaselines.Length = 255;
	iIter = 0;
	J0x20:

	// End:0x1E5 [Loop If]
	if(__NFUN_150__(iIter, aBaselines.Length))
	{
		aBaselines[iIter] = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", GetKeyName(iIter)));
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aActionControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aDisplayControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aInvControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aMiscControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aMultiControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aMovementControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aWeaponControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aWeaponControls2);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aSayControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aTeamSayControls);
		aBaselines[iIter] = RemoveKnownInputs(aBaselines[iIter], aGamepadControls);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x20;
	}
	iIter = 0;
	J0x1EC:

	// End:0x244 [Loop If]
	if(__NFUN_150__(iIter, aControls.Length))
	{
		LoadValue(aControls[iIter], aBindings[iIter]);
		SortKeysByDefaults(aBindings[iIter]);
		ShowKeyStrs(aBindings[iIter]);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x1EC;
	}
	return;
}
