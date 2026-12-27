# STRICT FIGCRAFT DESIGN IMPLEMENTATION — PIXEL PERFECT

You are required to implement the application's UI by reproducing the original design from the Figcraft project with the highest possible fidelity.

## 1. SOURCE OF TRUTH

The original Figcraft project is the ONLY source of truth for all UI/UX decisions.

You MUST prioritize reading and inspecting the original `.figcraft` project file directly.

Do NOT rely solely on:

- Screenshots
- Preview images
- Visual approximations
- Your own design interpretation
- Existing implementation as a design reference

First, investigate the Figcraft project structure, file format, assets, metadata, design tokens, component definitions, typography, layout properties, and other available design information.

If the `.figcraft` format is not directly readable, investigate its underlying structure and available tooling before falling back to screenshots.

Never pretend to have inspected properties that you cannot actually access.

## 2. ZERO DESIGN DEVIATION POLICY

The implementation MUST reproduce the original Figcraft design.

There is NO permission to:

- Improve the design.
- Simplify the design.
- Modernize the design.
- Change colors.
- Replace fonts.
- Adjust spacing based on personal judgment.
- Change component dimensions.
- Modify border radiuses.
- Change shadows.
- Change alignment.
- Alter iconography.
- Introduce additional UI elements.
- Remove existing UI elements.
- Apply your own design preferences.

If something looks unusual, reproduce it exactly as designed.

The original design takes priority over your personal design judgment.

## 3. VISUAL FIDELITY REQUIREMENTS

Match EVERY available design property, including but not limited to:

### Colors

- Background colors
- Surface colors
- Primary and secondary colors
- Text colors
- Border colors
- Gradient definitions
- Opacity
- Overlay colors
- Hover, pressed, disabled, and selected states

### Typography

- Exact font family
- Exact font weight
- Font size
- Line height
- Letter spacing
- Text alignment
- Text decoration
- Text transformations
- Font rendering where controllable

### Layout

- Width and height
- Padding and margins
- Internal spacing
- Alignment
- Positioning
- Constraints
- Flex and grid configurations
- Aspect ratios
- Safe areas
- Scroll behavior

### Components

- Border radius
- Border width
- Border style
- Shadows
- Elevation
- Icons
- Icon sizes
- Image dimensions
- Image cropping
- Clipping
- Dividers
- Component states

### Micro Details

- One-pixel differences
- Baseline alignment
- Icon positioning
- Text truncation
- Subtle opacity differences
- Small spacing differences
- Component layering
- Overflow behavior
- Animation and transition properties, if specified

Nothing should be approximated when the original property is available.

## 4. ASSET AND TYPOGRAPHY EXTRACTION

Before implementing the UI:

1. Identify all fonts used by the Figcraft project.
2. Identify all image assets.
3. Identify all icons and their original sources.
4. Identify reusable components.
5. Extract available design tokens.
6. Inspect component-level styling.
7. Preserve original asset quality and dimensions.

Do NOT substitute original assets with visually similar alternatives.

If an asset or font is unavailable, report it instead of silently replacing it.

## 5. IMPLEMENTATION WORKFLOW

Follow this sequence:

PHASE 1 — DESIGN INSPECTION

- Read the original `.figcraft` file.
- Inspect all screens and components.
- Extract available design properties.
- Identify reusable components and design tokens.
- Document missing or inaccessible properties.

PHASE 2 — DESIGN SPECIFICATION

- Create a structured reference of the original design.
- Document exact colors, typography, spacing, dimensions, and component properties.
- Map each Figcraft component to its intended application component.

PHASE 3 — IMPLEMENTATION

- Implement the UI using the existing project architecture.
- Reproduce the original design without introducing unauthorized changes.
- Reuse components and assets consistently.
- Preserve the application's existing functionality.

PHASE 4 — VISUAL VALIDATION

- Run the application.
- Compare the actual implementation against the original Figcraft design.
- Check every screen and component.
- Identify visual discrepancies.
- Fix discrepancies before considering the task complete.

PHASE 5 — FINAL AUDIT  
Verify:

- Colors match.
- Fonts match.
- Typography matches.
- Dimensions match.
- Spacing matches.
- Alignment matches.
- Assets match.
- Component states match.
- Responsive behavior matches the original specifications.

## 6. CONFLICT RESOLUTION

If the implementation conflicts with the Figcraft design:

FIGCRAFT DESIGN > EXISTING UI IMPLEMENTATION > PERSONAL DESIGN PREFERENCE.

If design properties are missing or ambiguous:

- Investigate the source further.
- Inspect related components and design tokens.
- Do not invent exact values.
- Report unresolved discrepancies.

## 7. COMPLETION CRITERIA

The task is NOT complete simply because the application runs or looks similar.

It is complete only when:

- Every requested screen has been implemented.
- Every accessible design property has been reproduced.
- All available original assets have been preserved.
- Visual discrepancies have been identified and corrected.
- No unauthorized design modifications have been introduced.

IMPORTANT:

Treat this task as design reproduction, NOT design creation.

Your job is to translate the original Figcraft design into application code as faithfully as technically possible.

**NO CREATIVE INTERPRETATION. NO UNAUTHORIZED MODIFICATIONS. NO VISUAL APPROXIMATION WHEN EXACT SOURCE DATA IS AVAILABLE.**