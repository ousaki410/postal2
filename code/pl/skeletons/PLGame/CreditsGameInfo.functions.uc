// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.CreditsGameInfo.EndOfGame

function EndOfGame()
	{
		local @NULL Player;

		P2RootWindow(Player.Player.InteractionMaster.BaseMenu).EndingGame();
		ForcedLoadTex = BlackBackground;
		Player.ConsoleCommand(__NFUN_168__("open", MainMenuURL));
		return;
	}

// obj decompile PLGame.CreditsGameInfo.IsPreGame

function IsPreGame()
	{
		local bool ReturnValue;

		return false;
		return;
	}

// obj decompile PLGame.CreditsGameInfo.QuitGame

function QuitGame()
	{
		local @NULL PCon;

		PCon = GetPlayer();
		P2RootWindow(PCon.Player.InteractionMaster.BaseMenu).EndingGame();
		bQuitting = true;
		ForcedLoadTex = BlackBackground;
		PCon.ConsoleCommand(__NFUN_168__("open", MainMenuURL));
		return;
	}
