// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PartnerRadioWeapon.AllowNextWeapon

simulated function AllowNextWeapon()
{
	local bool ReturnValue;

	return false;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.AllowPrevWeapon

simulated function AllowPrevWeapon()
{
	local bool ReturnValue;

	return false;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.BringUp

simulated function BringUp()
{
	super.BringUp();
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.Destroyed

function Destroyed()
{
	// End:0x1E
	if(__NFUN_119__(RadioBoltOn, none))
	{
		RadioBoltOn.__NFUN_279__();
		RadioBoltOn = none;
	}
	super(Weapon).Destroyed();
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.GetOffset

function GetOffset()
{
	local @NULL Dir;

	__NFUN_229__(Dir, X, Y, Z);
	return __NFUN_215__(__NFUN_215__(__NFUN_212__(X, offset.X), __NFUN_212__(Y, offset.Y)), __NFUN_212__(Z, offset.Z));
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.GetPartnerSpawnLocation

function GetPartnerSpawnLocation()
{
	local @NULL ReturnValue;

	// End:0x3E
	foreach __NFUN_304__(Class'Engine.PathNode', SpawnNode)
	{
		// End:0x3D
		if(__NFUN_119__(SpawnNode, none))
		{
			SpawnNodeList.Insert(SpawnNodeList.Length, 1);
			SpawnNodeList[__NFUN_147__(SpawnNodeList.Length, 1)] = SpawnNode;
		}		
	}	
	// End:0x75
	if(__NFUN_154__(SpawnNodeList.Length, 0))
	{
		return __NFUN_215__(Owner.Location, GetOffset(Owner.Rotation, PartnerSpawnOffset));
	}
	ClosestIndex = 0;
	ClosestDistance = __NFUN_225__(__NFUN_216__(SpawnNodeList[0].Location, Owner.Location));
	i = 1;
	J0xAB:

	// End:0x15E [Loop If]
	if(__NFUN_150__(i, SpawnNodeList.Length))
	{
		// End:0x154
		if(__NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location)), ClosestDistance), __NFUN_177__(__NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location)), PartnerSpawnRadius)))
		{
			ClosestIndex = i;
			ClosestDistance = __NFUN_225__(__NFUN_216__(SpawnNodeList[i].Location, Owner.Location));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAB;
	}
	StartTrace = SpawnNodeList[ClosestIndex].Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1024.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x1D5
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(HitLocation.Z, 72.0000000);
		return HitLocation;		
	}
	else
	{
		return StartTrace;
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.IsZoomed

simulated function IsZoomed()
{
	local bool ReturnValue;

	return true;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.MakeCommand

function MakeCommand()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), 16384.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x60
	if(__NFUN_119__(Other, none))
	{
		__NFUN_184__(HitLocation.Z, 72.0000000);
	}
	// End:0x89
	if(__NFUN_119__(PartnerController, none))
	{
		PartnerController.ReceiveCommand(CurrentCommand, Other, HitLocation);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_155__(int(CurrentCommand), int(3)), __NFUN_155__(int(CurrentCommand), int(4))))
	{
		CommandMenuIndex = 0;
		CurrentCommand = 0;
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.NotifyPartnerPickup

function NotifyPartnerPickup()
{
	local @NULL PartnerPickup;

	// End:0x1B
	if(__NFUN_119__(PistolPickup(PartnerPickup), none))
	{
		bHasPistol = true;		
	}
	else
	{
		// End:0x36
		if(__NFUN_119__(ShotGunPickup(PartnerPickup), none))
		{
			bHasShotgun = true;			
		}
		else
		{
			// End:0x51
			if(__NFUN_119__(MachineGunPickup(PartnerPickup), none))
			{
				bHasMachineGun = true;				
			}
			else
			{
				// End:0x69
				if(__NFUN_119__(RiflePickup(PartnerPickup), none))
				{
					bHasSniperRifle = true;
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	PartnerSpawnCurTime = 0.0000000;
	SetBoneScale(0, 0.0000000, 'MESH_Grenade');
	RadioBoltOn = __NFUN_278__(Class'PLPawns.PartnerRadioBoltOn');
	// End:0x4B
	if(__NFUN_119__(RadioBoltOn, none))
	{
		AttachToBone(RadioBoltOn, RadioBoltonBone);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.RenderCommandList

simulated function RenderCommandList()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale.X = __NFUN_172__(Canvas.ClipX, float(1024));
	CanvasScale.Y = __NFUN_172__(Canvas.ClipY, float(768));
	// End:0x183
	if(__NFUN_119__(CommandMenuBox, none))
	{
		MenuBoxPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuRendering.pos.X);
		MenuBoxPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuRendering.pos.Y);
		Canvas.SetPos(MenuBoxPos.X, MenuBoxPos.Y);
		Canvas.__NFUN_466__(CommandMenuBox, __NFUN_171__(__NFUN_171__(float(CommandMenuBox.USize), CanvasScale.Y), CommandMenuRendering.Scale.X), __NFUN_171__(__NFUN_171__(float(CommandMenuBox.VSize), CanvasScale.Y), CommandMenuRendering.Scale.Y), 0.0000000, 0.0000000, float(CommandMenuBox.USize), float(CommandMenuBox.VSize));
	}
	Canvas.Font = CommandMenuItemFont;
	OrigFontScale.X = Canvas.FontScaleX;
	OrigFontScale.Y = Canvas.FontScaleY;
	Canvas.FontScaleX = __NFUN_171__(CommandMenuItemRendering.Scale.X, CanvasScale.Y);
	Canvas.FontScaleY = __NFUN_171__(CommandMenuItemRendering.Scale.Y, CanvasScale.Y);
	MenuItemPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuItemRendering.pos.X);
	MenuItemPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuItemRendering.pos.Y);
	i = 0;
	J0x278:

	// End:0x331 [Loop If]
	if(__NFUN_150__(i, CommandList.Length))
	{
		// End:0x2B1
		if(__NFUN_154__(i, CommandMenuIndex))
		{
			Canvas.SetDrawColor(255, 0, 0, 255);			
		}
		else
		{
			Canvas.SetDrawColor(255, 255, 255, 255);
		}
		Canvas.SetPos(MenuItemPos.X, __NFUN_174__(MenuItemPos.Y, __NFUN_171__(__NFUN_171__(float(i), CommandMenuItemPosOffset), Canvas.ClipY)));
		Canvas.__NFUN_465__(CommandList[i].Label);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x278;
	}
	Canvas.FontScaleX = OrigFontScale.X;
	Canvas.FontScaleY = OrigFontScale.Y;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.RenderCurrentCommand

simulated function RenderCurrentCommand()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 255, 255, 255);
	CanvasScale.X = __NFUN_172__(Canvas.ClipX, float(1024));
	CanvasScale.Y = __NFUN_172__(Canvas.ClipY, float(768));
	// End:0x183
	if(__NFUN_119__(CommandMenuBox, none))
	{
		MenuBoxPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuRendering.pos.X);
		MenuBoxPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuRendering.pos.Y);
		Canvas.SetPos(MenuBoxPos.X, MenuBoxPos.Y);
		Canvas.__NFUN_466__(CommandMenuBox, __NFUN_171__(__NFUN_171__(float(CommandMenuBox.USize), CanvasScale.Y), SelectedMenuRendering.Scale.X), __NFUN_171__(__NFUN_171__(float(CommandMenuBox.VSize), CanvasScale.Y), SelectedMenuRendering.Scale.Y), 0.0000000, 0.0000000, float(CommandMenuBox.USize), float(CommandMenuBox.VSize));
	}
	Canvas.Font = CommandMenuItemFont;
	OrigFontScale.X = Canvas.FontScaleX;
	OrigFontScale.Y = Canvas.FontScaleY;
	Canvas.FontScaleX = __NFUN_171__(CommandMenuItemRendering.Scale.X, CanvasScale.Y);
	Canvas.FontScaleY = __NFUN_171__(CommandMenuItemRendering.Scale.Y, CanvasScale.Y);
	MenuItemPos.X = __NFUN_171__(Canvas.ClipX, CommandMenuItemRendering.pos.X);
	MenuItemPos.Y = __NFUN_171__(Canvas.ClipY, CommandMenuItemRendering.pos.Y);
	Canvas.SetPos(MenuItemPos.X, MenuItemPos.Y);
	// End:0x346
	if(__NFUN_130__(__NFUN_154__(int(CommandList[CommandMenuIndex].CommandType), int(4)), __NFUN_119__(PartnerController, none)))
	{
		// End:0x30A
		if(PartnerController.bInHostileTerritory)
		{
			Canvas.SetDrawColor(255, 0, 0, 255);
			Canvas.__NFUN_465__("Fire On Anyone Armed");			
		}
		else
		{
			Canvas.SetDrawColor(0, 255, 0, 255);
			Canvas.__NFUN_465__("Fire On Threats Only");
		}		
	}
	else
	{
		Canvas.__NFUN_465__(CommandList[CommandMenuIndex].Label);
	}
	Canvas.SetDrawColor(255, 255, 255, 255);
	Canvas.FontScaleX = OrigFontScale.X;
	Canvas.FontScaleY = OrigFontScale.Y;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.RenderDebug

simulated function RenderDebug()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(PartnerController, none))
	{
		return;
	}
	Canvas.Font = CommandMenuItemFont;
	Canvas.Style = 1;
	Canvas.SetDrawColor(0, 255, 0, 255);
	CanvasScale.X = __NFUN_172__(Canvas.ClipX, float(1024));
	CanvasScale.Y = __NFUN_172__(Canvas.ClipY, float(768));
	OrigFontScale.X = Canvas.FontScaleX;
	OrigFontScale.Y = Canvas.FontScaleY;
	Canvas.FontScaleX = __NFUN_171__(DebugTextRendering.Scale.X, CanvasScale.Y);
	Canvas.FontScaleY = __NFUN_171__(DebugTextRendering.Scale.Y, CanvasScale.Y);
	DebugFontPos.X = __NFUN_171__(Canvas.ClipX, DebugTextRendering.pos.X);
	DebugFontPos.Y = __NFUN_171__(Canvas.ClipY, DebugTextRendering.pos.Y);
	Canvas.FontScaleX = OrigFontScale.X;
	Canvas.FontScaleY = OrigFontScale.Y;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.RenderOverlays

simulated event RenderOverlays()
{
	local @NULL Canvas;

	super.RenderOverlays(Canvas);
	// End:0x29
	if(__NFUN_154__(int(CurrentCommand), int(0)))
	{
		RenderCommandList(Canvas);		
	}
	else
	{
		RenderCurrentCommand(Canvas);
	}
	// End:0x48
	if(bShowAIDebugInfo)
	{
		RenderDebug(Canvas);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.SelectCommand

function SelectCommand()
{
	CurrentCommand = CommandList[CommandMenuIndex].CommandType;
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.ServerAltFire

function ServerAltFire()
{
	// End:0x1F
	if(__NFUN_155__(int(CurrentCommand), int(0)))
	{
		CommandMenuIndex = 0;
		CurrentCommand = 0;
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.ServerFire

function ServerFire()
{
	// End:0x19
	if(__NFUN_154__(int(CurrentCommand), int(0)))
	{
		SelectCommand();		
	}
	else
	{
		MakeCommand();
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.SpawnPartner

function SpawnPartner()
{
	local @NULL SpawnLocation;

	Partner = __NFUN_278__(PartnerClass,,, SpawnLocation);
	// End:0x11A
	if(__NFUN_119__(Partner, none))
	{
		PartnerController = PartnerController(__NFUN_278__(Partner.ControllerClass));
		// End:0xA6
		if(__NFUN_119__(PartnerController, none))
		{
			PartnerController.Possess(Partner);
			PartnerController.Player = Pawn(Owner);
			PartnerController.PlayerController = Pawn(Owner).Controller;
			PartnerController.PlayerRadio = self;
		}
		// End:0xC3
		if(bHasPistol)
		{
			Partner.CreateInventoryByClass(Class'Inventory.PistolWeapon');
		}
		// End:0xE0
		if(bHasShotgun)
		{
			Partner.CreateInventoryByClass(Class'Inventory.ShotGunWeapon');
		}
		// End:0xFD
		if(bHasMachineGun)
		{
			Partner.CreateInventoryByClass(Class'Inventory.MachineGunWeapon');
		}
		// End:0x11A
		if(bHasSniperRifle)
		{
			Partner.CreateInventoryByClass(Class'Inventory.RifleWeapon');
		}
	}
	Partner.__NFUN_3970__(2);
	CurrentCommand = 1;
	MakeCommand();
	CurrentCommand = 5;
	MakeCommand();
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.Tick

event Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	// End:0x4E
	if(__NFUN_176__(PartnerSpawnCurTime, PartnerSpawnDelay))
	{
		PartnerSpawnCurTime = __NFUN_244__(__NFUN_174__(PartnerSpawnCurTime, DeltaTime), PartnerSpawnDelay);
		// End:0x4E
		if(__NFUN_180__(PartnerSpawnCurTime, PartnerSpawnDelay))
		{
			SpawnPartner(GetPartnerSpawnLocation());
		}
	}
	// End:0x6A
	if(__NFUN_119__(RadioBoltOn, none))
	{
		RadioBoltOn.__NFUN_299__(Rotation);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.TweenDown

simulated function TweenDown()
{
	super.TweenDown();
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.ZoomIn

simulated function ZoomIn()
{
	// End:0x12
	if(__NFUN_155__(int(CurrentCommand), int(0)))
	{
		return;
	}
	__NFUN_166__(CommandMenuIndex);
	// End:0x33
	if(__NFUN_150__(CommandMenuIndex, 0))
	{
		CommandMenuIndex = __NFUN_147__(CommandList.Length, 1);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioWeapon.ZoomOut

simulated function ZoomOut()
{
	// End:0x12
	if(__NFUN_155__(int(CurrentCommand), int(0)))
	{
		return;
	}
	__NFUN_165__(CommandMenuIndex);
	// End:0x30
	if(__NFUN_154__(CommandMenuIndex, CommandList.Length))
	{
		CommandMenuIndex = 0;
	}
	return;
}
