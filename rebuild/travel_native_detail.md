# travel 变量清单（活跃声明，不含注释）

| 包 | 类 | 行 | 声明 |
|---|---|---:|---|
| AWInventory | MacheteWeapon | 11 | `var travel bool bShowHint1;` |
| AWInventory | ScytheWeapon | 12 | `var travel bool bShowHint1;` |
| AWInventory | SledgeWeapon | 13 | `var travel bool bShowHint1;` |
| AWPStuff | AWPGrenadeLauncherWeapon | 14 | `var travel bool bShowAltHints;` |
| AWPStuff | AWPGrenadeLauncherWeapon | 24 | `var travel GLFireMode FireMode;` |
| AWPStuff | CatLauncherWeapon | 28 | `var travel CFireMode CatMode;` |
| AWPStuff | ChainsawWeapon | 41 | `var travel int BloodTextureIndex;			// index into following array` |
| AWPStuff | ChainsawWeapon | 42 | `var travel int BloodTextureIndex2;			// index into following array` |
| BasePeople | AWDude | 33 | `var travel int			HasHeadInjury;	// if you have head injury effects occuring, 1 if true` |
| BasePeople | AWDude | 34 | `var travel int			P2BloodWeaponTextureIndex;	// Index into blood this current weapon` |
| BasePeople | AWDude | 36 | `var	travel int			GaryHeads;` |
| BasePeople | AWDude | 41 | `var travel bool bLeprechaunMode;` |
| BasePeople | BloodWeapon | 10 | `var travel bool bShowHint1;` |
| EDStuff | EDWeapon | 69 | `var travel EFireMode FireMode;` |
| EDStuff | GrenadeLauncherWeapon | 14 | `var travel bool bShowHint1;` |
| Engine | Ammunition | 12 | `var travel int MaxAmmo;						// Max amount of ammo` |
| Engine | Ammunition | 13 | `var travel int AmmoAmount;					// Amount of Ammo current available` |
| Engine | Ammunition | 14 | `var travel int PickupAmmo;					// Amount of Ammo to give when this is picked up for the first time` |
| Engine | Inventory | 25 | `var() travel int	Charge;				// Charge (for example, armor remaining if an armor)` |
| Engine | Pawn | 113 | `var travel Weapon	Weapon;			// The pawn's current weapon.` |
| Engine | Pawn | 115 | `var travel Powerups	SelectedItem;	// currently selected inventory item` |
| Engine | Pawn | 124 | `var travel int      Health;         // Health: 100 = normal maximum` |
| Engine | Powerups | 9 | `var travel int NumCopies;` |
| Engine | Powerups | 11 | `var travel bool bAutoActivate;		  // automatically activated when picked up` |
| Engine | Powerups | 13 | `var	travel bool   bActive;			  // Whether item is currently activated.` |
| Engine | Weapon | 16 | `var		travel ammunition	AmmoType;	// Inventory Ammo being used.` |
| Engine | Weapon | 17 | `var		travel byte    ReloadCount;			// Amount of ammo depletion before reloading. 0 if no reloading is done.` |
| FPSGame | ACTION_ChangeLevel | 3 | `var(Action) string URL;	// URL to travel to.` |
| FPSGame | FPSGameState | 28 | `var Material    Skin;				// My own skin that I was placed with in the level and must save as I travel` |
| FPSGame | FPSGameState | 56 | `var StaticMesh  StaticMesh;			// My own mesh that I was placed with in the level and must save as I travel` |
| GameTypes | AWGameState | 13 | `var travel int BryanSurvived;			// If RWS Bryan doesn't get killed in the Vince House level` |
| GameTypes | AWGameState | 18 | `var travel int KillElephantsScythe;	// If all the elephants were killed with the scythe` |
| GameTypes | AWGameState | 23 | `var travel int LostSledgeInCow;		// Number of sledges lost in the butts of cows` |
| Inventory | BoxLauncherWeapon | 6 | `var travel bool bCommentedOnFire, bCommentedOnHit;` |
| Inventory | CatInv | 16 | `var travel array<Material> UniqueSkins;		// Keep all the unique skins for each cat in this` |
| Inventory | CatInv | 18 | `var travel array<int> bWasCrazy;	// true if they huffed catnip and are crazy now` |
| Inventory | CatableWeapon | 28 | `var travel int  CatOnGun;		// A cat is stuck on the end of this gun, to act as silencer` |
| Inventory | CatableWeapon | 32 | `var travel Texture CatSkin;		// Texture the cat on the gun has` |
| Inventory | CatableWeapon | 33 | `var travel int CatAmmoLeft;		// How many shots we've taken with the cat, when this reaches` |
| Inventory | CatableWeapon | 51 | `var travel byte RepeatCatGun;	// Cheat that has this gun continually shoot off cats once it gets started` |
| Inventory | CatableWeapon | 52 | `var travel byte BounceCat;		// Cheat that makes cats bounce off walls (not people) after they shoot off` |
| Inventory | CatableWeapon | 66 | `var travel int  CrazyCatOnGun;		// A cat is stuck on the end of this gun, and it's not a normal cat!` |
| Inventory | DonutInv | 21 | `var /*travel*/ array<StaticMesh> DonutMeshes;` |
| Inventory | DonutInv | 22 | `var travel array<int> TaintedOnes;` |
| Inventory | DualCatableWeapon | 21 | `var travel int  CatOnGun;		// A cat is stuck on the end of this gun, to act as silencer` |
| Inventory | DualCatableWeapon | 25 | `var travel Texture CatSkin;		// Texture the cat on the gun has` |
| Inventory | DualCatableWeapon | 26 | `var travel int CatAmmoLeft;		// How many shots we've taken with the cat, when this reaches` |
| Inventory | DualCatableWeapon | 44 | `var travel byte RepeatCatGun;	// Cheat that has this gun continually shoot off cats once it gets started` |
| Inventory | DualCatableWeapon | 45 | `var travel byte BounceCat;		// Cheat that makes cats bounce off walls (not people) after they shoot off` |
| Inventory | DualCatableWeapon | 60 | `var travel int  CrazyCatOnGun;		// A cat is stuck on the end of this gun, and it's not a normal cat!` |
| Inventory | DualGrenadeWeapon | 34 | `var travel bool bShowMainHints;		// Show the main hints` |
| Inventory | FistsWeapon | 9 | `var travel int FistsBloodTextureIndex;			   // index into following array` |
| Inventory | GrenadeWeapon | 31 | `var travel bool bShowMainHints;		// Show the main hints` |
| Inventory | LauncherWeapon | 38 | `var travel bool	bShootTradSeeker;// Shoot out a traditional seeking rocket (defaults to new seeker style)` |
| Inventory | MachineGunWeapon | 21 | `var travel byte ShootScissors;		// Cheat that makes you shoot bouncing scissors instead` |
| Inventory | NPCUrethraWeapon | 15 | `var travel bool	bMentionedPee;		// Save if you need to say how you need to pee. This is` |
| Inventory | NapalmWeapon | 14 | `var travel bool bShowHint1;` |
| Inventory | ProtestSignWeaponBase | 3 | `var travel Material ProtestSkin;` |
| Inventory | RadarInv | 25 | `var travel bool bOperating;	// Use this to know if, after a level transition, we should` |
| Inventory | RifleWeapon | 42 | `var travel bool bShowHint1;` |
| Inventory | ShotGunBulletAmmoInv | 21 | `var travel int CatAmmoLeft;		// How many shots we've taken with the cat, when this reaches` |
| Inventory | UrethraWeapon | 44 | `var travel bool bElephantMode;` |
| Inventory | UrethraWeapon | 47 | `var travel float CensorBarScale;` |
| Inventory | UrethraWeapon | 53 | `var travel bool	bMentionedPee;		// Save if you need to say how you need to pee. This is` |
| Inventory | UrethraWeapon | 72 | `var travel int CurrentUrineType;	// Starts at 0, increments each time the player hits alt-fire.` |
| P2R | ProtestSignPickup | 3 | `var travel Material SaveProtestSkin;` |
| Postal2Extras | P2EHandsWeapon | 66 | `var travel bool bShowHint1;` |
| Postal2Game | DoorTravelInv | 14 | `var travel array<GameState.PersistentDoorInfo> info;` |
| Postal2Game | GameState | 92 | `var travel private bool bCheated;		// if player used any cheat codes` |
| Postal2Game | GameState | 93 | `var travel private bool bActuallyCheated;	// xPatch: Since bCheated is set true by workshop I need this one to tell if player used actual cheat codes.` |
| Postal2Game | GameState | 94 | `var travel private bool bMultiSegment;	// Speed runs only: set to true if PostLoadGame is ever called` |
| Postal2Game | GameState | 95 | `var travel int PeopleKilled;		// total people player killed in game` |
| Postal2Game | GameState | 96 | `var travel int ZombiesKilledOverall;` |
| Postal2Game | GameState | 97 | `var travel int HeadsLopped;` |
| Postal2Game | GameState | 98 | `var travel int LimbsHacked;` |
| Postal2Game | GameState | 99 | `var travel int ZombiesResurrected;` |
| Postal2Game | GameState | 100 | `var travel int CopsKilled;			// total cops player killed in game` |
| Postal2Game | GameState | 101 | `var travel int ElephantsKilled;		// total elephants player killed in game` |
| Postal2Game | GameState | 102 | `var travel int DogsKilled;			// total dogs player killed in game` |
| Postal2Game | GameState | 103 | `var travel int CatsKilled;			// total cats player killed in game (includes ones used on guns)` |
| Postal2Game | GameState | 104 | `var travel int PistolHeadShot;		// people that you snuck up behind to get a silent pistol head shot on` |
| Postal2Game | GameState | 105 | `var travel int ShotgunHeadShot;		// people you shotgunned in the face, blowing up their heads` |
| Postal2Game | GameState | 106 | `var travel int RifleHeadShot;		// people you got a one-shot rifle kill on` |
| Postal2Game | GameState | 107 | `var travel int CatsUsed;			// cats you violated with your gun` |
| Postal2Game | GameState | 108 | `var travel int MoneySpent;			// money the player spent` |
| Postal2Game | GameState | 109 | `var travel int PeeTotal;			// 'gallons' of piss you peed. (divide by 10-ish)` |
| Postal2Game | GameState | 110 | `var travel int DoorsKicked;			// number of times you kicked a door in a game` |
| Postal2Game | GameState | 111 | `var travel int TimesArrested;		// number of times you've been arrested` |
| Postal2Game | GameState | 112 | `var travel int DressedAsCop;		// number of times you impersonated a cop (dressed like him)` |
| Postal2Game | GameState | 113 | `var travel int DogsTrained;			// number of dogs (non-unique) you trained` |
| Postal2Game | GameState | 114 | `var travel int PeopleRoasted;		// number of people killed by fire` |
| Postal2Game | GameState | 115 | `var travel int CopsLuredByDonuts;	// Number of cops you've lured by dropping donuts` |
| Postal2Game | GameState | 116 | `var travel int BaseballHeads;` |
| Postal2Game | GameState | 117 | `var travel int FanaticsKilled;` |
| Postal2Game | GameState | 118 | `var travel int ArmyKilled;` |
| Postal2Game | GameState | 119 | `var travel int ChainsawKills;` |
| Postal2Game | GameState | 120 | `var travel bool bNightMode;			// If true, game is in "night mode", nighttime maps will be loaded if present (ngt-XXXXX.fuk)` |
| Postal2Game | GameState | 121 | `var travel int BirdsFlipped;` |
| Postal2Game | GameState | 123 | `var travel int BaliStabs;` |
| Postal2Game | GameState | 124 | `var travel int CheatCodesUsed;		// Record how many too, let them be ashamed >:D` |
| Postal2Game | GameState | 176 | `var travel array<TeleportedPawnInfo> TeleportedPawns;` |
| Postal2Game | GameState | 179 | `var travel array<PersistentVendorInfo> VendorInfo;` |
| Postal2Game | GameState | 189 | `var travel array<SErrand> CompletedErrands;` |
| Postal2Game | GameState | 192 | `var travel array<SErrand> ActivatedErrands;` |
| Postal2Game | GameState | 193 | `var travel array<SErrand> DeActivatedErrands;` |
| Postal2Game | GameState | 196 | `var travel array<SErrand> RevealedErrands;` |
| Postal2Game | GameState | 197 | `var travel array<SErrand> RevealedLocationTex;` |
| Postal2Game | GameState | 200 | `var travel array<SErrand> LocationTexActivatedErrands;` |
| Postal2Game | GameState | 201 | `var travel array<SErrand> LocationTexDeActivatedErrands;` |
| Postal2Game | GameState | 212 | `var travel array<SHater> CurrentHaters;` |
| Postal2Game | GameState | 217 | `var travel bool bAddedNewHaters;` |
| Postal2Game | GameState | 220 | `var travel int CurrentDay;` |
| Postal2Game | GameState | 225 | `var travel bool bChangeDayPostTravel;` |
| Postal2Game | GameState | 226 | `var travel bool bChangeDayForDebug;` |
| Postal2Game | GameState | 227 | `var travel int NextDay;` |
| Postal2Game | GameState | 230 | `var travel int ErrandsCompletedToday;` |
| Postal2Game | GameState | 235 | `var travel bool bFirstLevelOfGame;` |
| Postal2Game | GameState | 240 | `var travel bool bFirstLevelOfDay;` |
| Postal2Game | GameState | 244 | `var travel int JailCellNumber;` |
| Postal2Game | GameState | 245 | `var travel int LastJailCellNumber;` |
| Postal2Game | GameState | 249 | `var travel bool bLastLevelExitWasReal;` |
| Postal2Game | GameState | 252 | `var travel bool bShowGameInfo;` |
| Postal2Game | GameState | 260 | `var travel float CopRadioTime;` |
| Postal2Game | GameState | 295 | `var travel bool bPlayerInCell;` |
| Postal2Game | GameState | 308 | `var travel bool bTakePlayerInventory;` |
| Postal2Game | GameState | 312 | `var travel bool bNiceDude;` |
| Postal2Game | GameState | 318 | `var travel int LastWeaponGroupPee;		// Last weapon group we had before changing to the urethra.` |
| Postal2Game | GameState | 319 | `var travel int LastWeaponOffsetPee;		// specific weapon in the LastWeaponGroupPee we were using` |
| Postal2Game | GameState | 320 | `var travel int LastWeaponGroupHands;		// Last weapon group we had before swapping to the hands.` |
| Postal2Game | GameState | 321 | `var travel int LastWeaponOffsetHands;		// specific weapon in the LastWeaponGroupHands we were using` |
| Postal2Game | GameState | 324 | `var travel int LastSelectedInventoryGroup;` |
| Postal2Game | GameState | 325 | `var travel int LastSelectedInventoryOffset;` |
| Postal2Game | GameState | 328 | `var travel float CatnipUseTime;` |
| Postal2Game | GameState | 331 | `var travel float DualWieldUseTime;` |
| Postal2Game | GameState | 335 | `var travel class<Inventory> HudArmorClass;` |
| Postal2Game | GameState | 338 | `var travel bool bCheatGod;` |
| Postal2Game | GameState | 339 | `var travel bool bTheQuick;` |
| Postal2Game | GameState | 340 | `var travel float CheatGameSpeed;` |
| Postal2Game | GameState | 341 | `var travel bool bMightyFoot;` |
| Postal2Game | GameState | 342 | `var travel bool bCopKilla;` |
| Postal2Game | GameState | 343 | `var travel bool bCharisma;` |
| Postal2Game | GameState | 344 | `var travel bool bSuperMario;` |
| Postal2Game | GameState | 345 | `var travel bool bSonicBoom;` |
| Postal2Game | GameState | 346 | `var travel bool bMoonMan;` |
| Postal2Game | GameState | 347 | `var travel bool bDualWield;` |
| Postal2Game | GameState | 350 | `var travel bool bEGameStart;` |
| Postal2Game | GameState | 353 | `var travel bool bNoHolidays;` |
| Postal2Game | GameState | 356 | `var travel bool bNoEDWeapons;	// Classic Game` |
| Postal2Game | GameState | 357 | `var travel bool bForceMap;		// for intro skip` |
| Postal2Game | GameState | 358 | `var travel bool bStartDayPostTravel;	// for starting new game from the selected day.` |
| Postal2Game | GameState | 359 | `var travel int StartDay;				// keeps number of the day we started the game on (after we used day select option)` |
| Postal2Game | GameState | 364 | `var travel bool bPreGameMode;` |
| Postal2Game | GameState | 367 | `var travel class<Inventory> CurrentClothes;` |
| Postal2Game | GameState | 380 | `var travel array<int> InactiveInvHints;	// Numbers in here represent the inventory ranking` |
| Postal2Game | GameState | 384 | `var travel float TimeSinceErrandCheck;// Stored in P2Player--This is how long since the last time the player did something` |
| Postal2Game | GameState | 388 | `var travel int	 MapReminderCount;	// Stored in P2Player--Number of times you've had to tell him about checking the map` |
| Postal2Game | GameState | 390 | `var travel bool  bIsApocalypse;		// It's the Apocalypse! If this is set that is.. happens after last errand` |
| Postal2Game | GameState | 395 | `var travel int	MostRecentGameSlot;	// Remembers the most recent slot` |
| Postal2Game | GameState | 397 | `var travel float DemoTime;			// How much longer the demo can be played for (this play session)` |
| Postal2Game | GameState | 399 | `var travel bool bGetsHeadShots;		// If true, bullets from the player pistol or machinegun will instantly kill people` |
| Postal2Game | GameState | 402 | `var travel int  GameDifficulty;		// New Game difficulty. To be saved with each saved game seperately. Added in the` |
| Postal2Game | GameState | 406 | `var travel bool bLieberMode;		// 1 if in Liebermode - NPCs won't get guns, just melee.` |
| Postal2Game | GameState | 407 | `var travel bool bHestonMode;		// 1 if in Hestonmode - ALL NPC's get pistols, machine guns, or shotguns.` |
| Postal2Game | GameState | 408 | `var travel bool bTheyHateMeMode;	// 1 if in They Hate Me. All armed NPC's hate you.` |
| Postal2Game | GameState | 409 | `var travel bool bInsaneoMode;		// 1 if in Insaneo Mode. All NPC's get weapons of all varieties.` |
| Postal2Game | GameState | 410 | `var travel bool bLudicrousMode;		// 1 if in Ludicrous Mode. Same as Insaneo but adds a fuckton of guns` |
| Postal2Game | GameState | 411 | `var travel bool bExpertMode;		// 1 if in Expert Mode. Only one autosave and one normal save allowed per level, and health pickups cannot be saved. Crack pickups turn into medkits.` |
| Postal2Game | GameState | 412 | `var travel bool bCustomMode;		// 1 if using a Custom Difficulty. Player chooses NPC difficulty plus any of the above flags.` |
| Postal2Game | GameState | 415 | `var travel bool bMeeleMode;			// for Custom Difficulty` |
| Postal2Game | GameState | 416 | `var travel bool bHardLieberMode;	// for Custom Difficulty` |
| Postal2Game | GameState | 417 | `var travel bool bNukeMode;			// for Custom Difficulty` |
| Postal2Game | GameState | 418 | `var travel bool bVeteranMode;		// Ludicrous Difficulty` |
| Postal2Game | GameState | 419 | `var travel bool bMasochistMode;		// Ludicrous Difficulty` |
| Postal2Game | GameState | 486 | `var travel float TimeElapsed;			// time elapsed in current game` |
| Postal2Game | GameState | 487 | `var travel Vector TimeStart;			// real-world time start` |
| Postal2Game | GameState | 488 | `var travel Vector PreTravelTime;		// real-world time where we entered a loading zone` |
| Postal2Game | GameState | 489 | `var travel Vector TimeStop;				// real-world time stop` |
| Postal2Game | GameState | 491 | `var travel private bool bUsedCheats;	// Using cheats at any time disqualifies this save from unlocking achievements.` |
| Postal2Game | GameState | 492 | `var travel bool bShovelEndingDQ;		// shovel ending disqualified? (if the dude fires any weapon other than the shovel or urethra)` |
| Postal2Game | GameState | 495 | `var travel bool bReadMondayPaper;` |
| Postal2Game | GameState | 496 | `var travel bool bReadTuesdayPaper;` |
| Postal2Game | GameState | 497 | `var travel bool bReadWednesdayPaper;` |
| Postal2Game | GameState | 498 | `var travel bool bReadThursdayPaper;` |
| Postal2Game | GameState | 499 | `var travel bool bReadFridayPaper;` |
| Postal2Game | GameState | 504 | `var travel int DressedAsGimp;	// for "fabulous" achievement` |
| Postal2Game | GameState | 507 | `var travel int CrackSmoked;		// for Fear and Loathing` |
| Postal2Game | GameState | 508 | `var travel int CatnipSmoked;	// for Fear and Loathing` |
| Postal2Game | GameState | 511 | `var travel int RandSeed;				// Chameleon randomizer for this game` |
| Postal2Game | GameState | 555 | `var travel array<DynamicGameStateVariable> GameStateVariables;	// Various gamestate variables that can be defined dynamically by level designers.` |
| Postal2Game | OwnedInv | 13 | `var travel bool bPaidFor;// This item has been paid for to the appropriate person and` |
| Postal2Game | OwnedInv | 15 | `var travel int  Price;	// How much it costs (in money)` |
| Postal2Game | OwnedInv | 18 | `var travel Name LegalOwnerTag;// Tag for who really owns me` |
| Postal2Game | P2AmmoInv | 24 | `var travel bool	bReadyForUse;			// Defaults to true, for most weapons, but some use it as follows:` |
| Postal2Game | P2BloodWeapon | 11 | `var travel bool bShowHint1;` |
| Postal2Game | P2BloodWeapon | 19 | `var travel int BloodTextureIndex;			// index into following array` |
| Postal2Game | P2BloodWeaponPickup | 10 | `var() travel int SavedBloodTextureIndex;	// 0 none; 1 bloody; 2 more bloody etc` |
| Postal2Game | P2DualWieldWeapon | 17 | `var travel bool bAllowDualWielding;` |
| Postal2Game | P2DualWieldWeapon | 18 | `var travel bool bDualWielding;` |
| Postal2Game | P2DualWieldWeapon | 19 | `var travel byte WeaponCount;` |
| Postal2Game | P2GameInfoSingle | 182 | `var bool 		bGameIsOver;					// Set true before the final travel to the Main Menu.` |
| Postal2Game | P2Pawn | 52 | `var (PawnAttributes) travel float Armor;	// How much armor you have.` |
| Postal2Game | P2Pawn | 142 | `var travel float CrackAddictionTime;// When this reaches 0, we'll be hurt by the crack addiction if we don't` |
| Postal2Game | P2PowerupInv | 21 | `var travel float	Amount;				// How much of whatever we have` |
| Postal2Game | P2PowerupInv | 25 | `var travel int		Tainted;			// been pissed on or something.` |
| Postal2Game | P2PowerupInv | 27 | `var travel int		UseForErrands;		// needs this for an errand` |
| Postal2Game | P2Screen | 41 | `var bool		bTraveling;			// whether screen was active during travel` |
| Postal2Game | P2Weapon | 226 | `var travel bool	bLastSelected;				// Most recently selected weapon in subgroup.` |
| Postal2Game | P2Weapon | 300 | `var travel bool bShowReloadHints;	// This will show reload hint for all weapons extending this class.` |
| Postal2Game | PawnTravelInv | 14 | `var travel FPSGameState.PersistentPawnInfo info;` |
| Postal2Game | PickupTravelInv | 18 | `var travel array<FPSGameState.RecordedPickupInfo> info;` |
| Postal2Game | PowerupTravelInv | 13 | `var travel FPSGameState.PersistentPowerupInfo info;` |
| Postal2Game | RobbedInv | 23 | `var travel array<StolenWeapon> StolenWeapons;	// Array of stolen weapons.` |
| Postal2Game | RobbedInv | 24 | `var travel array<StolenPowerup> StolenPowerups;	// Array of stolen powerups.` |
| Postal2Game | Telepad | 26 | `var(Teleporter) float TravelRadius;		// All pawns within this radius will travel with the player` |
| Postal2Game | TriggerTravelInv | 14 | `var travel array<GameState.PersistentTriggerInfo> info;` |
| Postal2Game | WeaponTravelInv | 13 | `var travel FPSGameState.PersistentWeaponInfo info;` |
| Postal2Game | WindowTravelInv | 14 | `var travel array<GameState.PersistentWindowInfo> info;` |
| Postal2Holidays | LeprechaunGaryInv | 28 | `var travel EWishType WishType;` |
| Postal2Holidays | LeprechaunGaryInv | 30 | `var travel float WishTimeRemaining;` |
| Postal2Holidays | LeprechaunGaryInv | 38 | `var travel float DickGrowElapsedTime;` |
| Postal2Holidays | LeprechaunGaryInv | 42 | `var travel UrethraWeapon Dick;` |
| Postal2Holidays | LeprechaunGaryInv | 52 | `var travel float InfernoElapsedTime;` |
| Postal2Holidays | LeprechaunGaryInv | 72 | `var travel float MiniDudeElapsedTime;` |

# native 声明清单（按包计数）

| 包 | native 声明数 |
|---|---:|
| BaseFX | 13 |
| Core | 94 |
| Editor | 14 |
| Engine | 217 |
| FPSGame | 6 |
| IpDrv | 23 |
| UWeb | 11 |
| **合计** | **378** |

## 源码声明 native 但原版 .u 导出表无此函数（3 条）

| 包 | 类 | 行 | 声明 |
|---|---|---:|---|
| Core | Locale | 25 | `native function string GetLanguage();` |
| Core | Locale | 28 | `native function string GetDisplayLanguage( string Language );` |
| Core | Locale | 31 | `native function bool SetLanguage( string NewLanguage );` |
