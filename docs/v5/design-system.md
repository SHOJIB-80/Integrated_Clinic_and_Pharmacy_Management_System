# V5 design system

## Visual direction

V5 uses a Contemporary HealthTech blue enterprise identity. The public site is editorial and image-led, while authenticated pages use a restrained operations layout that prioritizes navigation, readable forms, and data tables. Public content describes the configured project only; it does not imply appointment booking, online ordering, live stock, or pharmacy operations that are not implemented.

## Color tokens

The public and authenticated styles keep separate token namespaces while sharing the same blue-and-navy identity.

| Use | Value |
|---|---|
| Midnight navigation / public navy | `#0B1528` |
| Raised navigation | `#14233C` |
| Primary blue | `#2563EB` |
| Deep blue | `#1D4ED8` |
| Healthcare cyan | `#0E8297` |
| Page background | `#F7F9FC` |
| Surface | `#FFFFFF` |
| Main text | `#14253D` |
| Muted text | `#5F6F83` (private), `#5D6B7D` (public) |
| Borders | `#DBE3EC` public/private |
| Success | `#16784A` |
| Danger | `#B42336` |
| Warning | `#8A5A09` |
| Information | `#1D5D93` |

Semantic status treatments pair color with labels and structure. They are not the sole signal for meaning.

## Typography and geometry

The interface uses Inter with local system fallbacks: `Segoe UI`, `Roboto`, `Helvetica`, and `Arial`. No remote font service is required. The private interface uses a 14px base size and 1.58 line height. Public content uses 16px and 1.62 line height. Headings use compact tracking and responsive `clamp()` sizing.

The primary radius token is 10px. The private navigation width is 264px on desktop. Public content is capped at 1,240px. Borders are light and shadows are restrained. Layout spacing uses CSS `clamp()`, grid gaps, and component-specific padding rather than a separate spacing framework.

## Components and page patterns

Shared presentation components include the public header, collapsible public navigation, footer, image captions, public page introduction, editorial split sections, directory search and doctor cards, contact details, and pharmacy media block. Staff pages use a role-aware sidebar, top bar, account and sign-out controls, page headings, form fields, search/filter controls, table wrappers, status labels, dashboard summaries, and schedule-specific break rows.

The public design gives more space to storytelling and selected imagery. The private design avoids decorative media and emphasizes task flow. Doctor schedule screens show working periods, breaks, status, leave, exceptions, and date-specific limits through existing data rather than invented availability.

## Responsive conventions

Public layout changes at 1,050px, 760px, and 380px. The management shell uses 900px and 600px breakpoints. Multi-column layouts become single-column on narrow screens; public navigation becomes a menu; search controls and schedule forms wrap; data tables are placed in horizontal-scroll containers where necessary. Images retain their aspect ratio and use `object-fit` for intentional crops.

Browser checks covered 390px and 1,440px viewports for the tested page set. Other widths in the master prompt were not run in this environment.

## Motion and accessibility

Public transitions use a 180ms token; management transitions use 170ms. Reduced-motion media queries disable smooth scrolling and reduce transition and animation duration. Keyboard focus has a visible outline. The mobile menus expose expanded state and can be closed with Escape. The public shell includes a skip link, and the video has native controls, a poster, and a fallback link.

These are targeted accessibility improvements, not a formal WCAG 2.2 AA certification. Contrast and every component state were not measured with a dedicated accessibility audit.
