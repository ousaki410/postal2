Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTStartGameCW.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x1AC
		case 2:
			switch(C)
			{
				// End:0x197
				case StartButton:
					UTMenuStartMatchCW(UTMenuStartMatchSC(StartTab.Page).ClientArea).MapWindow.SaveConfigs();
					ML = Class<MapList>(DynamicLoadObject(GameClass.default.MapListType, Class'Core.Class'));
					// End:0xB3
					if(__NFUN_122__(ML.default.Maps[0], ""))
					{
						EmptyMap = MessageBox(EmptyMapListTitle, EmptyMapListText, 2, 3, 3);
						MessageBoxWindow = EmptyMap;
						return;
					}
					Map = ML.default.Maps[0];
					// End:0x100
					if(UTServerSetupPage(UTServerSetupSC(ServerTab.Page).ClientArea).bDedicated)
					{
						DedicatedPressed();						
					}
					else
					{
						// End:0x18F
						if(__NFUN_130__(__NFUN_119__(GetLevel().Game, none), GetLevel().Game.default.bEnableStatLogging))
						{
							ShowModal(Root.CreateWindow(Class<UWindowWindow>(DynamicLoadObject("UTBrowser.ngWorldSecretWindow", Class'Core.Class')), 100.0000000, 100.0000000, 200.0000000, 200.0000000, self));							
						}
						else
						{
							StartPressed();
						}
					}
					return;
				// End:0xFFFF
				default:
					super(UMenuBotmatchClientWindow).Notify(C, E);
					return;
					break;
			}
		// End:0xFFFF
		default:
			super(UMenuBotmatchClientWindow).Notify(C, E);
			return;
			break;
	}
	return;
}
