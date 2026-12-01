// Mirrors the color tokens in src/styles/global.css and the .wipe-* classes in src/styles/wipe.css.
export const colors = [
	"primary",
	"silver",
	"tertiary",
	"secondary",
	"green",
	"muted",
	"accent",
	"black",
] as const;

export type Color = (typeof colors)[number];
