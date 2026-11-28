# Stonedlord's Tan Bag of Tricks

An unofficial Baldur's Gate 3 mod that adds a **Tan Bag of Tricks** to the game, letting players summon a random animal companion on demand, with a limited-use, short-duration "trickster" feel inspired by the classic D&D item.

## Overview

The Tan Bag of Tricks is a consumable-style magic item that, when used, summons a random friendly animal to aid the player. It's designed to feel like a quick, quirky "magic trick" rather than a permanent pet or a powerful combat summon.

**Core design rules:**
- **Action cost**: Summoning takes an Action, keeping it deliberate rather than spammable.
- **3 uses per long rest**: A clean, simple limit that matches classic Bag of Tricks homebrew.
- **10-round duration**: Summons are temporary, reinforcing the "fleeting trick" fantasy rather than a persistent companion.

## Features

- Summons a random friendly animal on use.
- Limited to 3 uses per long rest.
- Summons last 10 rounds before disappearing.
- Uses an Action to activate, fitting the "trickster item" theme.
- Integrates cleanly with the vanilla game via a treasure-table merge (no vanilla file overwrites).

## Installation

1. Download the latest `.pak` file from the Releases page (or build it yourself from source).
2. Install via your preferred mod manager (BG3 Mod Manager or the in-game Mod Manager).
3. Enable the mod and start/load a save.
4. The Tan Bag of Tricks can be found in the **Cartilaginous Chest** on the Nautiloid (the Tutorial Chest), alongside the standard starting potions.

## Usage

- Open your inventory and locate the **Tan Bag of Tricks**.
- Use the bag (Action) to summon a random animal.
- The animal will fight alongside you for up to 10 rounds, then vanish.
- The bag has 3 charges per long rest, resets on a genuine Long Rest (campfire), not the Nautiloid pods' simulated rest effects.

## How the Scripting Works

The mod uses **Osiris scripting** to handle summoning, use limits, and summon expiry.

- **INIT** seeds two databases: a use counter (`DB_SDL_TanBag_Uses`, starts at 0) and an 8-entry animal pool (`DB_SDL_TanBag_Animals`) mapping rolls 1–8 to animal templates.
- **Throwing the bag** triggers the summon: it checks uses < 3, increments the counter, rolls 1–8, spawns the matching animal at the throw location, adds it as a party follower, applies **Bless for 60 seconds** (10 turns), and returns the bag to the thrower's inventory.
- **Bless expiry** acts as the 10-turn timer: when Bless is removed, the summon is removed from the party, walks out of sight, and is fully despawned after a 5-second cleanup timer.
- **Long Rest** resets the use counter to 0, restoring all 3 charges.

## Project Structure

```text
StonedlordsTanBagOfTricks/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   └── design-notes.md        # Design decisions, balance rules, future ideas
├── mod/
│   ├── Stats/
│   │   └── Generated/
│   │       └── TreasureTable.txt
│   └── Scripts/               # (reserved for future Osiris/Lua scripting)
└── assets/                    # Screenshots, clips, icons (optional)
```

## Design Notes

- **Why 3 uses / 10 rounds?** This keeps the bag feeling like a "trick" rather than a core combat tool, it's useful but not something you spam every fight.
- **Why Action cost?** Makes summoning a deliberate choice, not a free action you trigger reflexively.
- **Why merge into `TUT_Chest_Potions`?** It's the cleanest way to place the item in the Tutorial Chest without touching vanilla files, avoiding conflicts with other mods.

## Roadmap / Future Ideas

- Add custom summon/unsummon VFX (smoke puff, aura flash).
- Add sound cues for summon/despawn.
- Add a subtle glow/shake animation on the bag itself when used.
- Expand into a **suite of different Bags of Tricks**, each as its own mod:
  - Standard Tan Bag (this one).
  - Other colour variants with different animal pools/effects.
  - A "Super Pot Luck" bag with a chance to summon hostile creatures too, leaning into the chaotic trickster theme.

## License & Legal

This mod is **unofficial Fan Content** permitted under the Wizards of the Coast Fan Content Policy. Not approved/endorsed by Wizards. Portions of the materials used are property of Wizards of the Coast. ©Wizards of the Coast LLC. [553]

This mod also complies with Larian's BG3 Fan Content Terms, which govern modding for Baldur's Gate 3 and incorporate the Wizards Fan Content Policy. [556]

Original mod code, scripts, and assets created by [Your Name] are released under the **MIT License** (see `LICENSE` file for full text).

## Credits

- Built using the **Baldur's Gate 3 Toolkit** (Larian's official modding tools). [43]
- Inspired by the classic D&D **Bag of Tricks** item and various homebrew interpretations.