Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.LocalizedMessage'
simulated function LocalizedMessage()
{
	local Class Message;

	// End:0x0D
	if(__NFUN_114__(Message, none))
	{
		return;
	}
	// End:0x47
	if(__NFUN_122__(CriticalString, ""))
	{
		CriticalString = Message.static.GetString(PlayerOwner, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	}
	// End:0x73
	if(__NFUN_130__(bMessageBeep, Message.default.bBeep))
	{
		PlayerOwner.PlayBeepSound();
	}
	// End:0xA9
	if(__NFUN_129__(Message.default.bIsSpecial))
	{
		AddTextMessageEx(CriticalString, float(Message.default.Lifetime), Message);
		return;
	}
	i = 8;
	// End:0x118
	if(Message.default.bIsUnique)
	{
		i = 0;
		J0xCA:

		// End:0x115 [Loop If]
		if(__NFUN_150__(i, 8))
		{
			// End:0x10B
			if(__NFUN_130__(__NFUN_119__(LocalMessages[i].Message, none), __NFUN_114__(LocalMessages[i].Message, Message)))
			{
				// [Explicit Break]
				goto J0x115;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xCA;
		}
		J0x115:
		
	}
	else
	{
		// End:0x198
		if(Message.default.bIsPartiallyUnique)
		{
			i = 0;
			J0x131:

			// End:0x198 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x18E
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LocalMessages[i].Message, none), __NFUN_114__(LocalMessages[i].Message, Message)), __NFUN_154__(LocalMessages[i].Switch, Switch)))
				{
					// [Explicit Break]
					goto J0x198;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x131;
			}
		}
	}
	J0x198:

	// End:0x1DA
	if(__NFUN_154__(i, 8))
	{
		i = 0;
		J0x1AB:

		// End:0x1DA [Loop If]
		if(__NFUN_150__(i, 8))
		{
			// End:0x1D0
			if(__NFUN_114__(LocalMessages[i].Message, none))
			{
				// [Explicit Break]
				goto J0x1DA;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1AB;
		}
	}
	J0x1DA:

	// End:0x220
	if(__NFUN_154__(i, 8))
	{
		i = 0;
		J0x1ED:

		// End:0x220 [Loop If]
		if(__NFUN_150__(i, __NFUN_147__(8, 1)))
		{
			LocalMessages[i] = LocalMessages[__NFUN_146__(i, 1)];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1ED;
		}
	}
	// End:0x264
	if(__NFUN_129__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		GameIndex = 1;
	}
	ClearLocalMessage(LocalMessages[i]);
	LocalMessages[i].Message = Message;
	LocalMessages[i].Switch = Switch;
	LocalMessages[i].RelatedPRI_1 = RelatedPRI_1;
	LocalMessages[i].RelatedPRI_2 = RelatedPRI_2;
	LocalMessages[i].OptionalObject = OptionalObject;
	LocalMessages[i].StringMessage = CriticalString;
	LocalMessages[i].Lifetime = float(LocalMessages[i].Message.default.Lifetime);
	LocalMessages[i].EndOfLife = __NFUN_174__(float(LocalMessages[i].Message.default.Lifetime), Level.TimeSeconds);
	LocalMessages[i].DrawColor = LocalMessages[i].Message.static.GetColor(Switch, GameIndex, RelatedPRI_1, RelatedPRI_2);
	return;
}
