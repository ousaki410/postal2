# SetDay 函数反编译说明（仅列出逻辑，不展开整个类）

**来源**：`./game/POSTAL 2/System/Postal2Game.u` 通过 UELib `obj decompile` 提取。  
**函数名**：`exec function SetDay()`  
**仅读取**，未修改任何游戏文件。

---

## 1. 函数签名

```unrealscript
function SetDay()
```

- **局部变量**：`local int Day;` – 玩家在控制台/作弊命令中输入的天数。

---

## 2. 流程概述

1. **早期退出**  
   - 若 `GetPlayer().DebugEnabled()` 为真，则直接 `return`（仅作调试用）。

2. **作弊命令解析**  
   - 执行类似 `CHEAT: SetDay() day=<Day> URL=<URL>` 的字符串，提取 `Day`（整数）和可选的 `URL`（层级/地图路径）。  
   - 通过 `__NFUN_168__` / `__NFUN_112__` 系列宏拼接字符串并传递给下层处理。

3. **玩家与游戏状态取用**  
   - `p2p = GetPlayer();`  
   - `TheGameState.NextDay = __NFUN_147__(Day, 1);` – 将 `Day` 与最小值 `1` 取较大值（防止 0 或负数）。  
   - 随后通过 `__NFUN_249__` / `__NFUN_250__` 对 `NextDay` 进行进一步 clamping，确保其在 `Days` 数组的有效范围内。  
   - 设置标志位：  
     - `TheGameState.bChangeDayPostTravel = true;`  
     - `TheGameState.bChangeDayForDebug = true;`

4. **当前天数信息输出**  
   - 通过 `__NFUN_231__` / `__NFUN_112__` 打印类似 `"Current day <CurrentDay> new day <Day+1>"` 的提示。

5. **分支：当前天数 vs. 新天数**  

   - **向前（变大）**  
     ```unrealscript
     if (__NFUN_151__(TheGameState.CurrentDay, __NFUN_147__(Day, 1))) {
         // 当前天数 >= 新天数（即要回退或保持）
         __NFUN_231__(__NFUN_112__(string(self), " going back "));
         // 清理循环处理库存
         Inv = p2p.MyPawn.Inventory;
         J0x162:
         if (__NFUN_119__(Inv, none)) {
             oldinv = Inv.Inventory;
             p2p.MyPawn.DeleteInventory(Inv);
             Inv = Inv.Inventory;
             goto J0x162;
         }
         p2p.MyPawn.Inventory = none;
         startday = -1;
         SetAllErrandsUnComplete();
     }
     else {
         // 当前天数 < 新天数（即前进）
         __NFUN_231__(__NFUN_112__(string(self), " going forward "));
         startday = TheGameState.CurrentDay;
         SetTodaysErrandsComplete();
     }
     ```
     - 若条件为真（当前天数大或等于新天数），游戏会**回退**一天，清空玩家库存并调用 `SetAllErrandsUnComplete`。  
     - 否则（当前天数更小），游戏**前进**到新天数，调用 `SetTodaysErrandsComplete` 并记录 `startday = TheGameState.CurrentDay`。

6. **天数递进循环**  

   ```unrealscript
   Days[TheGameState.CurrentDay].TakeInventoryFromPlayer(p2p.MyPawn);
   i = __NFUN_146__(startday, 1);
   J0x299:
   if (__NFUN_150__(i, __NFUN_147__(Day, 1))) {
       __NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " intermediate day "), string(i)));
       Days[i].AddInStartingInventory(p2p.MyPawn);
       Days[i].TakeInventoryFromPlayer(p2p.MyPawn);
       SetThisDaysErrandsComplete(i);
       __NFUN_165__(i);
       goto J0x299;
   }
   ```
   - 从 `startday` 开始，逐日递增 `i`，对每一天调用 `SetThisDaysErrandsComplete(i)` 并将物品加入/移出起始库存。  
   - 循环在 `i` 达到目标 `Day`（经 `__NFUN_150__` 比较）时退出。

7. **层级/地图跳转**  

   ```unrealscript
   if (__NFUN_122__(URL, "")) {
       SendPlayerTo(p2p, ParseLevelName(Level.GetLocalURL()));
   }
   else {
       SendPlayerTo(p2p, URL);
   }
   ```
   - 若未提供 URL（作弊命令中未指定），则转向当前地图；否则转向玩家指定的 URL（可自定义地图或层级）。

8. **返回**  

   ```unrealscript
   return;
   ```

---

## 3. 主要函数调用（按出现顺序）

| 调用 | 作用 |
|------|------|
| `GetPlayer()` | 获得当前玩家对象 |
| `__NFUN_129__(GetPlayer().DebugEnabled)` | 检查调试标志 |
| `__NFUN_231__( … )` / `__NFUN_112__( … )` | 格式化并打印字符串（提示、调试信息） |
| `__NFUN_168__( … )` / `__NFUN_147__( … )` | 整数运算 / 比较与最小值取值 |
| `__NFUN_249__( … )` / `__NFUN_250__( … )` | `NextDay` 范围 clamping |
| `SetAllErrandsUnComplete()` | 标记所有 errand 为未完成（回退时使用） |
| `SetTodaysErrandsComplete()` | 标记当天 errand 为已完成（前进时使用） |
| `SetThisDaysErrandsComplete(i)` | 针对第 `i` 天的 errand 完成标记 |
| `SendPlayerTo(p2p, …)` | 玩家转向指定的层级/地图 |
| `ParseLevelName(Level.GetLocalURL())` | 从本地 URL 解析层级名称 |

---

## 4. 关键标志与状态

| 标志 | 含义 |
|------|------|
| `TheGameState.bChangeDayPostTravel` | 标记是否因 `SetDay` 而改变日间旅行状态 |
| `TheGameState.bChangeDayForDebug` | 调试用标记，便于日志追踪 |
| `TheGameState.NextDay` | 计算出的目标天数（已 clamp） |
| `TheGameState.CurrentDay` | 玩家当前所在的游戏天数 |
| `startday` | 循环起始天数（`-1` 表示从当前天数回退开始） |

---

## 5. 小结

`SetDay` 是一個**作弊/管理**函数，允许玩家或控制台直接指定想要的游戏天数。函数会：

1. 读取输入的 `Day` 与可选的 `URL`。  
2. 校验并 clamp `Day` 到有效范围。  
3. 根据当前天数与新天数的大小，决定**向前**或**向后**跳日，相应地调用 `SetTodaysErrandsComplete` 或 `SetAllErrandsUnComplete` 并进行库存重置。  
4. 通过循环对中间的每一天调用 `SetThisDaysErrandsComplete` 以保持 errand 状态一致。  
5. 最后依据 `URL` 是否为空，转向指定的层级或保持在当前地图。

所有上述步骤均基于 UELib 反编译出的字节码，未对 `.u` 二进制文件进行任何修改。  

---  

*该文件仅作学习与对比用，符合只读原则。*