Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SetupScreens'
function SetupScreens()
{
	local int i;

	// End:0x52A
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		i = 0;
		J0x20:

		// End:0x1FD [Loop If]
		if(__NFUN_150__(i, Player.LocalInteractions.Length))
		{
			Map = MapScreen(Player.LocalInteractions[i]);
			// End:0x6E
			if(__NFUN_119__(Map, none))
			{
				MyMapScreen = Map;
			}
			news = NewsScreen(Player.LocalInteractions[i]);
			// End:0xA3
			if(__NFUN_119__(news, none))
			{
				MyNewsScreen = news;
			}
			vote = VoteScreen(Player.LocalInteractions[i]);
			// End:0xD8
			if(__NFUN_119__(vote, none))
			{
				MyVoteScreen = vote;
			}
			pick = PickScreen(Player.LocalInteractions[i]);
			// End:0x10D
			if(__NFUN_119__(pick, none))
			{
				MyPickScreen = pick;
			}
			Load = LoadScreen(Player.LocalInteractions[i]);
			// End:0x154
			if(__NFUN_130__(__NFUN_119__(Load, none), __NFUN_114__(LoadScreenNoFade(Load), none)))
			{
				MyLoadScreen = Load;
			}
			fastload = LoadScreenNoFade(Player.LocalInteractions[i]);
			// End:0x189
			if(__NFUN_119__(fastload, none))
			{
				MyFastLoadScreen = fastload;
			}
			clothes = ClothesScreen(Player.LocalInteractions[i]);
			// End:0x1BE
			if(__NFUN_119__(clothes, none))
			{
				MyClothesScreen = clothes;
			}
			Stats = StatsScreen(Player.LocalInteractions[i]);
			// End:0x1F3
			if(__NFUN_119__(Stats, none))
			{
				MyStatsScreen = Stats;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x20;
		}
		// End:0x25F
		if(__NFUN_130__(__NFUN_119__(MyStatsScreen, none), __NFUN_123__(string(MyStatsScreen.Class), P2GameInfoSingle(Level.Game).StatsScreenClassName)))
		{
			Player.InteractionMaster.RemoveInteraction(MyStatsScreen);
			MyStatsScreen = none;
		}
		// End:0x2C1
		if(__NFUN_130__(__NFUN_119__(MyMapScreen, none), __NFUN_123__(string(MyMapScreen.Class), P2GameInfoSingle(Level.Game).MapScreenClassName)))
		{
			Player.InteractionMaster.RemoveInteraction(MyMapScreen);
			MyMapScreen = none;
		}
		// End:0x310
		if(__NFUN_114__(MyMapScreen, none))
		{
			MyMapScreen = MapScreen(Player.InteractionMaster.AddInteraction(P2GameInfoSingle(Level.Game).MapScreenClassName, Player));
		}
		// End:0x35B
		if(__NFUN_114__(MyNewsScreen, none))
		{
			MyNewsScreen = NewsScreen(Player.InteractionMaster.AddInteraction("Postal2Game.NewsScreen", Player));
		}
		// End:0x3A6
		if(__NFUN_114__(MyVoteScreen, none))
		{
			MyVoteScreen = VoteScreen(Player.InteractionMaster.AddInteraction("Postal2Game.VoteScreen", Player));
		}
		// End:0x3F1
		if(__NFUN_114__(MyPickScreen, none))
		{
			MyPickScreen = PickScreen(Player.InteractionMaster.AddInteraction("Postal2Game.PickScreen", Player));
		}
		// End:0x43C
		if(__NFUN_114__(MyLoadScreen, none))
		{
			MyLoadScreen = LoadScreen(Player.InteractionMaster.AddInteraction("Postal2Game.LoadScreen", Player));
		}
		// End:0x48D
		if(__NFUN_114__(MyFastLoadScreen, none))
		{
			MyFastLoadScreen = LoadScreen(Player.InteractionMaster.AddInteraction("Postal2Game.LoadScreenNoFade", Player));
		}
		// End:0x4DB
		if(__NFUN_114__(MyClothesScreen, none))
		{
			MyClothesScreen = ClothesScreen(Player.InteractionMaster.AddInteraction("Postal2Game.ClothesScreen", Player));
		}
		// End:0x52A
		if(__NFUN_114__(MyStatsScreen, none))
		{
			MyStatsScreen = StatsScreen(Player.InteractionMaster.AddInteraction(P2GameInfoSingle(Level.Game).StatsScreenClassName, Player));
		}
	}
	return;
}
