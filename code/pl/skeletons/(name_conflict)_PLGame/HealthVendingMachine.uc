// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.HealthVendingMachine'
class HealthVendingMachine extends P2EVendingMachineTrigger
	hidecategories(Shadow,Force,Karma,Lighting,LightColor,Shadow,Sound);

	function ();

defaultproperties
{
		bDayInventoryStacks=true
		MondayItemList=/* Array type was not detected. */
		TuesdayItemList=/* Array type was not detected. */
		WednesdayItemList=/* Array type was not detected. */
		ThursdayItemList=/* Array type was not detected. */
		Background=Texture'PLVendingMenuTextures.Screens.HEALTH_screen_bg'
		MoneyBox=Texture'PLVendingMenuTextures.Screens.cash_bg'
		ItemButton=Texture'PLVendingMenuTextures.Buttons.button_bg'
		ItemBox=Texture'PLVendingMenuTextures.Buttons.button_bg256x256'
		Song="mall_muzak1.ogg"
		Message="Press %KEY_InventoryActivate% to buy health and powerups!"
		HUDIcon=Texture'PLHud.Icons.UseTrigger_HealthVendor'
		Texture=Texture'PL-KamekTex.Actors.Trigger_HealthVendor'
		DrawScale=0.2500000
	}
