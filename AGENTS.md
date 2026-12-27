## Design Implementation Rules

**IMPORTANT: FigCraft is the single source of truth for all UI/UX designs.**

All Flutter UI implementations MUST strictly follow the approved designs available in FigCraft.

### Mandatory Rules

1. NEVER invent, redesign, or reinterpret existing UI designs.
2. NEVER introduce different layouts, spacing, colors, typography, or component styles without explicit approval.
3. ALWAYS inspect the corresponding FigCraft design before implementing a screen.
4. ALWAYS use FigCraft MCP tools to inspect design structures, properties, components, and design context when available.
5. Match the original design as closely as technically possible, including:
   - Layout and positioning
   - Width and height
   - Padding and margins
   - Colors and gradients
   - Typography and font weights
   - Border radius
   - Borders and shadows
   - Icons and illustrations
   - Component sizes
   - Visual hierarchy
6. Do not replace custom-designed components with generic Flutter Material widgets if they differ visually from the reference.
7. Reuse existing design tokens and shared components.
8. Do not make visual changes simply because an alternative looks better.

### Implementation Workflow

For every screen:

1. Inspect the corresponding FigCraft frame.
2. Retrieve its design context and relevant properties.
3. Identify reusable components and design tokens.
4. Implement the screen in Flutter.
5. Run the application.
6. Capture a screenshot.
7. Compare the implementation against the FigCraft reference.
8. Fix all noticeable visual differences.
9. Repeat until the implementation closely matches the reference.

### Conflict Resolution

If a design cannot be implemented exactly due to Flutter or platform limitations:

- Preserve the original visual intent.
- Do not silently change the design.
- Document the limitation and proposed alternative.
- Ask for approval when a significant visual compromise is required.

### Priority

Design accuracy takes priority over personal design preferences or unnecessary visual improvements.