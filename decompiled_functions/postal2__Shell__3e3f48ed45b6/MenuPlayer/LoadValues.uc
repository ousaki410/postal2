Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.LoadValues'
function LoadValues()
{
	local string CharacterClassName;

	P = GetPlayerOwner();
	CurrentLevel = ShellRootWindow(Root).ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0x6B
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0xC1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MpPlayer(P), none), __NFUN_114__(GetGameSingle(), none)), __NFUN_123__(__NFUN_235__(CurrentLevel), __NFUN_235__(ShellRootWindow(Root).GetStartupMap()))))
	{
		MpPlayer(P).WriteTeam();
	}
	CharacterIndex = 0;
	DefaultTeam = int(P.GetDefaultURL("Team"));
	InitTeam = string(DefaultTeam);
	DefaultClassName = P.ConsoleCommand(__NFUN_168__("get", "Shell.MenuMulti MultiPlayerClass"));
	InitClass = DefaultClassName;
	CharacterCombo.Clear();
	// End:0x1E4
	if(P.GameReplicationInfo.bTeamGame)
	{
		LoadTeamCharacters(P.GameReplicationInfo.Teams[DefaultTeam], DefaultClassName);
		Teams[0] = P.GameReplicationInfo.Teams[0].TeamName;
		Teams[1] = P.GameReplicationInfo.Teams[1].TeamName;		
	}
	else
	{
		// End:0x24B
		if(__NFUN_130__(__NFUN_119__(MPGameReplicationInfo(P.GameReplicationInfo), none), __NFUN_119__(MPGameReplicationInfo(P.GameReplicationInfo).DMRoster, none)))
		{
			LoadTeamCharacters(MPGameReplicationInfo(P.GameReplicationInfo).DMRoster, DefaultClassName);			
		}
		else
		{
			DefaultRoster = P.__NFUN_278__(Class<DMRoster>(DynamicLoadObject("MultiGame.xDMRoster", Class'Core.Class')));
			LoadTeamCharacters(DefaultRoster, DefaultClassName);
		}
	}
	CharacterWindow.SetCharacter(CharacterCombo.GetValue2());
	NameDefault = P.PlayerReplicationInfo.PlayerName;
	InitName = NameDefault;
	NameBox.SetValue(NameDefault);
	// End:0x37D
	if(__NFUN_119__(TeamCombo, none))
	{
		TeamCombo.AddItem(Teams[0], "0");
		TeamCombo.AddItem(Teams[1], "1");
		// End:0x352
		if(__NFUN_154__(DefaultTeam, 255))
		{
			TeamCombo.SetValue("None", "255");			
		}
		else
		{
			TeamCombo.SetSelectedIndex(DefaultTeam);
		}
		CurrentTeam = int(TeamCombo.GetValue2());
	}
	ConnectionCombo.Clear();
	ConnectionCombo.AddItem(ConnectionSpeeds[0]);
	ConnectionCombo.AddItem(ConnectionSpeeds[1]);
	ConnectionCombo.AddItem(ConnectionSpeeds[2]);
	ConnectionCombo.AddItem(ConnectionSpeeds[3]);
	i = Class'Engine.Player'.default.ConfiguredInternetSpeed;
	// End:0x41C
	if(__NFUN_152__(i, 2600))
	{
		ConnectionCombo.SetSelectedIndex(0);		
	}
	else
	{
		// End:0x43E
		if(__NFUN_152__(i, 5000))
		{
			ConnectionCombo.SetSelectedIndex(1);			
		}
		else
		{
			// End:0x461
			if(__NFUN_152__(i, 10000))
			{
				ConnectionCombo.SetSelectedIndex(2);				
			}
			else
			{
				ConnectionCombo.SetSelectedIndex(3);
			}
		}
	}
	return;
}
