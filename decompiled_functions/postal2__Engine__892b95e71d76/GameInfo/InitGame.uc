Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.InitGame'
event InitGame()
{
	local string Options;

	__NFUN_231__(__NFUN_168__("InitGame:", Options));
	MaxPlayers = __NFUN_251__(GetIntOption(Options, "MaxPlayers", MaxPlayers), 0, 16);
	MaxSpectators = __NFUN_251__(GetIntOption(Options, "MaxSpectators", MaxSpectators), 0, 16);
	GameDifficulty = __NFUN_245__(0.0000000, float(GetIntOption(Options, "Difficulty", int(GameDifficulty))));
	InOpt = ParseOption(Options, "GameSpeed");
	// End:0xDB
	if(__NFUN_123__(InOpt, ""))
	{
		__NFUN_231__(__NFUN_168__("GameSpeed", InOpt));
		SetGameSpeed(float(InOpt));
	}
	AddMutator(MutatorClass);
	BHClass = Class<BroadcastHandler>(DynamicLoadObject(BroadcastHandlerClass, Class'Core.Class'));
	BroadcastHandler = __NFUN_278__(BHClass);
	InOpt = ParseOption(Options, "AccessControl");
	// End:0x156
	if(__NFUN_123__(InOpt, ""))
	{
		ACClass = Class<AccessControl>(DynamicLoadObject(InOpt, Class'Core.Class'));
	}
	// End:0x192
	if(__NFUN_114__(ACClass, none))
	{
		ACClass = Class<AccessControl>(DynamicLoadObject(AccessControlClass, Class'Core.Class'));
		// End:0x192
		if(__NFUN_114__(ACClass, none))
		{
			ACClass = Class'Engine.AccessControl';
		}
	}
	InOpt = ParseOption(Options, "AdminPassword");
	AccessControl = __NFUN_278__(ACClass);
	// End:0x1ED
	if(__NFUN_130__(__NFUN_119__(AccessControl, none), __NFUN_123__(InOpt, "")))
	{
		AccessControl.SetAdminPassword(InOpt);
	}
	InOpt = ParseOption(Options, "GameRules");
	// End:0x30D
	if(__NFUN_123__(InOpt, ""))
	{
		__NFUN_231__(__NFUN_168__("Game Rules", InOpt));
		J0x22A:

		// End:0x30D [Loop If]
		if(__NFUN_123__(InOpt, ""))
		{
			pos = __NFUN_126__(InOpt, ",");
			// End:0x284
			if(__NFUN_151__(pos, 0))
			{
				LeftOpt = __NFUN_128__(InOpt, pos);
				InOpt = __NFUN_234__(InOpt, __NFUN_147__(__NFUN_147__(__NFUN_125__(InOpt), pos), 1));				
			}
			else
			{
				LeftOpt = InOpt;
				InOpt = "";
			}
			__NFUN_231__(__NFUN_112__("Add game rules ", LeftOpt));
			GRClass = Class<GameRules>(DynamicLoadObject(LeftOpt, Class'Core.Class'));
			// End:0x30A
			if(__NFUN_119__(GRClass, none))
			{
				// End:0x2F3
				if(__NFUN_114__(GameRulesModifiers, none))
				{
					GameRulesModifiers = __NFUN_278__(GRClass);					
				}
				else
				{
					GameRulesModifiers.AddGameRules(__NFUN_278__(GRClass));
				}
			}
			// [Loop Continue]
			goto J0x22A;
		}
	}
	__NFUN_231__(__NFUN_112__("Base Mutator is ", string(BaseMutator)));
	InOpt = ParseOption(Options, "Mutator");
	// End:0x3F6
	if(__NFUN_123__(InOpt, ""))
	{
		__NFUN_231__(__NFUN_168__("Mutators", InOpt));
		J0x363:

		// End:0x3F6 [Loop If]
		if(__NFUN_123__(InOpt, ""))
		{
			pos = __NFUN_126__(InOpt, ",");
			// End:0x3BD
			if(__NFUN_151__(pos, 0))
			{
				LeftOpt = __NFUN_128__(InOpt, pos);
				InOpt = __NFUN_234__(InOpt, __NFUN_147__(__NFUN_147__(__NFUN_125__(InOpt), pos), 1));				
			}
			else
			{
				LeftOpt = InOpt;
				InOpt = "";
			}
			__NFUN_231__(__NFUN_112__("Add mutator ", LeftOpt));
			AddMutator(LeftOpt, true);
			// [Loop Continue]
			goto J0x363;
		}
	}
	InOpt = ParseOption(Options, "GamePassword");
	// End:0x44C
	if(__NFUN_123__(InOpt, ""))
	{
		AccessControl.SetGamePassword(InOpt);
		__NFUN_231__(__NFUN_168__("GamePassword", InOpt));
	}
	InOpt = ParseOption(Options, "AllowBehindview");
	// End:0x488
	if(__NFUN_123__(InOpt, ""))
	{
		bAllowBehindView = bool(InOpt);
	}
	InOpt = ParseOption(Options, "GameStats");
	// End:0x4BE
	if(__NFUN_123__(InOpt, ""))
	{
		bEnableStatLogging = bool(InOpt);
	}
	__NFUN_231__(__NFUN_168__("GameInfo::InitGame : bEnableStatLogging", string(bEnableStatLogging)));
	return;
}
