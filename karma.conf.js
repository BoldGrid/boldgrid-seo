// PhantomJS cannot read the OpenSSL 3 system configuration, so point it at an empty one.
process.env.OPENSSL_CONF = process.env.OPENSSL_CONF || '/dev/null';

module.exports = function( config ) {
	config.set({
		frameworks: ['jasmine'],
		browsers: ['PhantomJS'],
		colors: true,

		// Which plugins to enable.
		reporters: ['spec', 'coverage'],
		files: [
			'node_modules/jquery/dist/jquery.min.js',
			'node_modules/underscore/underscore-min.js',
			'tests/test-helpers.js',
			'assets/js/bgseo/boldgrid-seo-util.js',
			'assets/js/bgseo/boldgrid-seo-title.js',
			'assets/js/bgseo/boldgrid-seo-description.js',
			'assets/js/bgseo/boldgrid-seo-robots.js',
			'assets/js/bgseo/boldgrid-seo-tooltips.js',
			'assets/js/bgseo/boldgrid-seo-keywords.js',
			'assets/js/bgseo/boldgrid-seo-init.js',
			'tests/bgseo/*.js'
		],
		preprocessors: {
			'assets/js/bgseo/*.js': [ 'coverage' ],
			'assets/js/control/*.js': [ 'coverage' ]
		},
		coverageReporter: {
			type: 'html',
			dir: 'coverage/',
			reporters: [

				// Reporters not supporting the `file` property.
				{ type: 'html', subdir: 'report-html' },
				{ type: 'lcovonly', subdir: '.', file: 'report-lcovonly.txt' },
				{ type: 'lcov', subdir: 'report-lcov' }
			]
		}
	});
};
