// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u
// Performing command: 'obj decompile PLGame.PLGameInfo'
class PLGameInfo extends PLBaseGameInfo
	config
	hidecategories(Shadow,Movement,Collision,Lighting,LightColor,Karma,Force,Shadow);

	function ();

defaultproperties
{
		KennelGoalDefault=ErrandGoalTag'PLGame.ErrandGoalCheckKennels'
		KennelGoalAfterWiseWang=ErrandGoalTag'PLGame.ErrandGoalCheckKennelsAfterWang'
		WiseWangGoalDefault=ErrandGoalTag'PLGame.ErrandGoalTalkToWiseWang'
		WiseWangGoalAfterKennel=ErrandGoalTag'PLGame.ErrandGoalTalkToWiseWangAfterKennels'
		SuperChampClass=Class'PLPawns.PLSuperChamp'
		Days=/* Array type was not detected. */
		GameNameShort="Paradise Lost"
		GameDescription="An unfortunate sequence of events finds the Postal Dude in a mysterious town after awakening from an eleven-year radiation-induced coma."
		IntroURL="PL-intro"
		StartFirstDayURL="PL-highlands.fuk#PlayerStart"
		StartNextDayURL="PL-highlands"
		FinishedDayURL="PL-StartNextDay"
		JailURL="PL-Saloon.fuk#cell"
		ApocalypseTex="PLHud.Newspapers.Paper_6_Apoc"
		ApocalypseComment="PL-Dialog3.DudeNewspaper.Newspaper06-Apoc"
		MenuTitleTex="PL_Product.PL_title"
		GameStateClass=Class'PLGame.PLGameState'
		MainMenuName="PLShell.PLMenuMain"
		StartMenuName="PLShell.PLMenuMain"
		GameMenuName="PLShell.PLMenuGame"
		StatsScreenClassName="PLGame.PLStatsScreen"
		MapScreenClassName="PLGame.PLMapScreen"
		LoadoutDays=/* Array type was not detected. */
		ChameleonClass=Class'GameTypes.ChameleonPlus'
		DefaultPlayerClassName="PLGame.PLPostalDude"
		HUDType="PLGame.PLHud"
		DefaultPlayerName="TheDude"
		GameName="POSTAL 2: Paradise Lost"
		MutatorClass="PLGame.PLGameMod"
		PlayerControllerClassName="PLGame.PLDudePlayer"
	}
