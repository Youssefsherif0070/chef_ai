# ChefAI Visual Identity — "Warm Cookbook"

Direction: an editorial cooking identity instead of the previous generic
dark-blue + cyan "AI app" look. Principles adapted to mobile from
recipe-app design systems and the Arabic anti-"AI slop" guidance the
project owner shared (clear hierarchy, real Arabic typography, no generic
gradients-for-gradients'-sake).

## References that shaped the tokens

- Mise recipe-app design system — cream paper surfaces, paprika primary
  (#C2410C), olive secondary, serif display + Inter body:
  https://designmd.ai/duanhdan/mise
- Plattora Flutter recipe UI kit — terracotta primary, herb-green accent,
  buttery-cream background, serif masthead:
  https://codecanyon.net/item/plattora-flutter-recipe-app-ui-kit/64136027
- Cookpedia Figma UI kit — light & dark recipe-app design system:
  https://www.figma.com/community/file/1218595816525738690/cookpedia-food-recipe-app-ui-kit
- Owner-supplied Arabic design guidance (web-oriented; principles adapted
  to mobile, not copied literally): Cairo / IBM Plex Sans Arabic for
  Arabic text, avoid the generic "AI look":
  https://github.com/Vidaaieg/ai-design-skills-arabic

## Color tokens (lib/core/constants/app_colors.dart)

| Token | Dark (warm charcoal UI) | Light (cream paper UI) |
|---|---|---|
| background | #171210 | #FBF5EC |
| surface | #211A16 | #FFFFFF |
| elevatedSurface | #2C231D | #F4EBDD |
| border | #3D322B | #E8DCC9 |
| textPrimary | #F6EFE7 | #211812 |
| textSecondary | #B9AA9B | #6E5F50 |
| foodAccent (paprika, actions) | #E8633A | #C2410C |
| aiAccent (honey, AI features) | #F2A93B | #B45309 |
| warmAccent (saffron, ratings) | #F0C04E | #F0C04E |
| success (olive) | #84A93D | #5F7A1F |
| error | #E5484D | #E5484D |

Rules of use:
- Paprika is the only action color (buttons, active tabs, bookmarks).
- Honey marks AI features only; never use it for generic actions.
- Olive means success/fresh; do not swap it with paprika.
- Accents are theme-aware through `context.colors` — prefer that over
  `AppColors.` constants in widgets so light-theme contrast stays correct.

## Typography

- Display tier (wordmark, auth headers): DM Serif Display — the editorial
  cookbook voice. Arabic text falls back to Cairo.
- Everything else: Inter (Latin) with locale-aware Cairo for the Arabic UI
  (handled in AppTheme via the active locale).

## Shape

- Cards and sheets: 20px radius, 1px border, no elevation.
- Inputs and buttons: 16px radius, 54px minimum button height.
