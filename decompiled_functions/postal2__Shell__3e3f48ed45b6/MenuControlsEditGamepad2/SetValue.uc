Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.SetValue'
function SetValue()
{
	local @NULL bind;

	iIter = 0;
	J0x07:

	// End:0x43B [Loop If]
	if(__NFUN_150__(iIter, bind.astrKeys.Length))
	{
		// End:0x431
		if(__NFUN_151__(__NFUN_125__(bind.astrKeys[iIter]), 0))
		{
			strAliases = aBaselines[bind.aiKeys[iIter]];
			// End:0x97
			if(bind.ctrl.bNoClear)
			{
				strAliases = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", bind.astrKeys[iIter]));
			}
			aStrAliases = Split(strAliases, "|");
			strAliases = "";
			bFound = false;
			i = 0;
			J0xC2:

			// End:0x13C [Loop If]
			if(__NFUN_150__(i, aStrAliases.Length))
			{
				// End:0x132
				if(__NFUN_129__(IsBinding(aStrAliases[i], bind.ctrl)))
				{
					// End:0x108
					if(__NFUN_129__(bFound))
					{
						bFound = true;						
					}
					else
					{
						strAliases = __NFUN_112__(strAliases, " | ");
					}
					strAliases = __NFUN_112__(strAliases, aStrAliases[i]);
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xC2;
			}
			// End:0x15B
			if(__NFUN_151__(__NFUN_125__(strAliases), 0))
			{
				strAliases = __NFUN_112__(strAliases, " | ");
			}
			useAlias = __NFUN_168__("AXIS", bind.ctrl.strAlias);
			// End:0x214
			if(bind == aBindings[0])
			{
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "SPEEDBASE="), string(MoveSpeedSlider.GetValue()));
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "DEADZONE="), string(__NFUN_172__(MoveDeadZoneSlider.GetValue(), 10.0000000)));
				// End:0x214
				if(MoveInvertCheckbox.GetValue())
				{
					useAlias = __NFUN_168__(useAlias, "INVERT=-1");
				}
			}
			// End:0x2B0
			if(bind == aBindings[1])
			{
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "SPEEDBASE="), string(StrafeSpeedSlider.GetValue()));
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "DEADZONE="), string(__NFUN_172__(StrafeDeadZoneSlider.GetValue(), 10.0000000)));
				// End:0x2B0
				if(StrafeInvertCheckbox.GetValue())
				{
					useAlias = __NFUN_168__(useAlias, "INVERT=-1");
				}
			}
			// End:0x34D
			if(bind == aBindings[2])
			{
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "SPEEDBASE="), string(LookYSpeedSlider.GetValue()));
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "DEADZONE="), string(__NFUN_172__(LookYDeadZoneSlider.GetValue(), 10.0000000)));
				// End:0x34D
				if(LookYInvertCheckbox.GetValue())
				{
					useAlias = __NFUN_168__(useAlias, "INVERT=-1");
				}
			}
			// End:0x3EA
			if(bind == aBindings[3])
			{
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "SPEEDBASE="), string(LookXSpeedSlider.GetValue()));
				useAlias = __NFUN_112__(__NFUN_168__(useAlias, "DEADZONE="), string(__NFUN_172__(LookXDeadZoneSlider.GetValue(), 10.0000000)));
				// End:0x3EA
				if(LookXInvertCheckbox.GetValue())
				{
					useAlias = __NFUN_168__(useAlias, "INVERT=-1");
				}
			}
			strAliases = __NFUN_112__(strAliases, useAlias);
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET Input", bind.astrKeys[iIter]), strAliases));
		}
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
