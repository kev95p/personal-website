// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

// https://astro.build/config
export default defineConfig({
	// Primary domain: canonical URLs, hreflang, Open Graph and the sitemap all point here.
	// The site is served by the VPS nginx container.
	site: 'https://me.kpleitez.dev',
	// One canonical form per URL (static hosts serve directories with a trailing slash).
	trailingSlash: 'always',
	i18n: {
		locales: ['en', 'es'],
		defaultLocale: 'en',
		routing: {
			prefixDefaultLocale: false,
		},
	},
	integrations: [
		sitemap({
			// Adds <xhtml:link hreflang> alternates between /path/ and /es/path/.
			i18n: {
				defaultLocale: 'en',
				locales: { en: 'en', es: 'es' },
			},
			filter: (page) => !page.includes('/404'),
		}),
	],
});
