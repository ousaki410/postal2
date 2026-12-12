Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeaponSelectionMenu.UpdateSlots'
simulated function UpdateSlots()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0xF9 [Loop If]
	if(__NFUN_150__(i, 5))
	{
		ScrollDelta = __NFUN_175__(WeaponSlots[i].DesScrollRadian, WeaponSlots[i].ScrollRadian);
		ScrollAccel = __NFUN_171__(ScrollSpringConstant, ScrollDelta);
		ScrollVel = __NFUN_171__(ScrollAccel, DeltaTime);
		__NFUN_184__(WeaponSlots[i].ScrollRadian, __NFUN_171__(ScrollVel, DeltaTime));
		// End:0xC0
		if(__NFUN_154__(i, int(SelectedSlot)))
		{
			WeaponSlots[i].SelectedCurTime = __NFUN_244__(__NFUN_174__(WeaponSlots[i].SelectedCurTime, DeltaTime), SelectedInterpTime);
			// [Explicit Continue]
			goto J0xEF;
		}
		WeaponSlots[i].SelectedCurTime = __NFUN_245__(__NFUN_175__(WeaponSlots[i].SelectedCurTime, DeltaTime), 0.0000000);
		J0xEF:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
