/// Curated dictionary of technical skills grouped by category.
///
/// Used by [KeywordExtractor] to classify extracted keywords as
/// technical (hard skills) vs. general. Technical keywords receive
/// 2× weight in the ATS score calculation.
///
/// Total: ~220+ skills across 10 categories.

// ── Programming Languages ─────────────────────────────────────
const Set<String> programmingLanguages = {
  'python', 'java', 'javascript', 'typescript', 'c', 'cpp', 'csharp',
  'go', 'golang', 'rust', 'swift', 'kotlin', 'dart', 'ruby', 'php',
  'scala', 'perl', 'r', 'matlab', 'lua', 'elixir', 'haskell',
  'objective-c', 'objectivec', 'groovy', 'clojure', 'erlang',
  'fortran', 'cobol', 'assembly', 'bash', 'shell', 'powershell',
  'sql', 'plsql', 'tsql', 'nosql', 'graphql',
  'html', 'css', 'sass', 'scss', 'less',
  'solidity', 'vhdl', 'verilog',
};

// ── Frameworks & Libraries ────────────────────────────────────
const Set<String> frameworks = {
  // JavaScript / TypeScript
  'react', 'reactjs', 'react-native', 'reactnative',
  'angular', 'angularjs', 'vue', 'vuejs', 'svelte', 'nextjs', 'nuxtjs',
  'express', 'expressjs', 'nestjs', 'gatsby',
  'jquery', 'redux', 'mobx', 'zustand',
  'electron', 'threejs',

  // Python
  'django', 'flask', 'fastapi', 'pyramid', 'celery',
  'pandas', 'numpy', 'scipy', 'matplotlib',

  // Java / Kotlin
  'spring', 'springboot', 'hibernate', 'maven', 'gradle',

  // Mobile
  'flutter', 'swiftui', 'jetpack', 'compose',

  // Ruby
  'rails', 'rubyonrails', 'sinatra',

  // PHP
  'laravel', 'symfony', 'codeigniter', 'wordpress',

  // .NET
  'dotnet', 'aspnet', 'blazor', 'entityframework', 'xamarin',

  // CSS
  'tailwind', 'tailwindcss', 'bootstrap', 'materialui', 'chakraui',
  'styledcomponents', 'antdesign',
};

// ── Databases ─────────────────────────────────────────────────
const Set<String> databases = {
  'mysql', 'postgresql', 'postgres', 'sqlite', 'mariadb',
  'oracle', 'mssql', 'sqlserver',
  'mongodb', 'dynamodb', 'couchdb', 'cassandra', 'neo4j',
  'redis', 'memcached',
  'elasticsearch', 'opensearch', 'solr',
  'firebase', 'firestore', 'supabase',
  'influxdb', 'timescaledb',
};

// ── Cloud & Infrastructure ────────────────────────────────────
const Set<String> cloudInfra = {
  'aws', 'azure', 'gcp', 'googlecloud',
  'ec2', 's3', 'lambda', 'rds', 'cloudfront', 'sqs', 'sns',
  'heroku', 'vercel', 'netlify', 'digitalocean',
  'cloudflare', 'linode',
};

// ── DevOps & CI/CD ────────────────────────────────────────────
const Set<String> devops = {
  'docker', 'kubernetes', 'k8s', 'podman',
  'terraform', 'ansible', 'puppet', 'chef',
  'jenkins', 'circleci', 'travisci', 'githubactions',
  'gitlab', 'gitlabci', 'argocd', 'spinnaker',
  'ci/cd', 'cicd', 'ci', 'cd',
  'nginx', 'apache', 'caddy',
  'prometheus', 'grafana', 'datadog', 'newrelic', 'splunk',
  'elk', 'logstash', 'kibana',
  'vagrant', 'packer',
};

// ── Data Science & ML / AI ────────────────────────────────────
const Set<String> dataML = {
  'tensorflow', 'pytorch', 'keras', 'scikit-learn', 'scikitlearn',
  'opencv', 'huggingface', 'transformers',
  'nlp', 'llm', 'gpt', 'bert', 'rag',
  'machinelearning', 'deeplearning', 'neuralnetwork',
  'computervision', 'reinforcementlearning',
  'spark', 'hadoop', 'hive', 'kafka', 'airflow', 'dbt',
  'tableau', 'powerbi', 'looker', 'metabase',
  'jupyternotebook', 'jupyter', 'colab',
  'etl', 'datawarehouse', 'datalake', 'datapipeline',
};

// ── Testing ───────────────────────────────────────────────────
const Set<String> testing = {
  'jest', 'mocha', 'chai', 'jasmine', 'cypress', 'playwright',
  'selenium', 'puppeteer', 'webdriver',
  'pytest', 'unittest', 'rspec',
  'junit', 'testng', 'mockito',
  'tdd', 'bdd',
  'postman', 'insomnia', 'swagger', 'openapi',
};

// ── Tools & Platforms ─────────────────────────────────────────
const Set<String> tools = {
  'git', 'github', 'bitbucket', 'svn',
  'jira', 'confluence', 'trello', 'asana', 'notion', 'linear',
  'figma', 'sketch', 'adobexd', 'invision',
  'vscode', 'intellij', 'vim', 'neovim', 'emacs',
  'linux', 'ubuntu', 'centos', 'debian',
  'macos', 'windows',
  'npm', 'yarn', 'pnpm', 'pip', 'conda', 'homebrew',
  'webpack', 'vite', 'rollup', 'esbuild', 'parcel', 'turbopack',
  'storybook', 'chromatic',
};

// ── Concepts & Methodologies ──────────────────────────────────
const Set<String> concepts = {
  'api', 'rest', 'restful', 'grpc', 'soap', 'websocket', 'webhook',
  'microservices', 'monolith', 'serverless', 'saas', 'paas', 'iaas',
  'agile', 'scrum', 'kanban', 'waterfall', 'lean',
  'devops', 'devsecops', 'sre', 'mlops', 'gitops',
  'oop', 'functional', 'mvc', 'mvvm', 'mvp',
  'designpatterns', 'solid', 'dry', 'kiss',
  'oauth', 'jwt', 'saml', 'sso', 'rbac',
  'encryption', 'ssl', 'tls', 'https',
  'responsive', 'accessibility', 'a11y', 'i18n', 'l10n',
  'seo', 'pwa', 'spa', 'ssr', 'ssg', 'csr',
};

// ── Security ──────────────────────────────────────────────────
const Set<String> security = {
  'cybersecurity', 'infosec', 'penetrationtesting', 'pentesting',
  'owasp', 'xss', 'csrf', 'sqli',
  'firewall', 'ids', 'ips', 'siem',
  'vault', 'kms', 'iam',
  'compliance', 'gdpr', 'hipaa', 'soc2', 'iso27001',
};

/// The master set of ALL technical skills (union of all categories).
///
/// Used for O(1) lookup when classifying keywords.
final Set<String> allTechnicalSkills = {
  ...programmingLanguages,
  ...frameworks,
  ...databases,
  ...cloudInfra,
  ...devops,
  ...dataML,
  ...testing,
  ...tools,
  ...concepts,
  ...security,
};

/// Returns the category name for a given technical skill.
///
/// Useful for displaying grouped results in the UI.
/// Returns `null` if the skill is not in the dictionary.
String? getTechnicalCategory(String skill) {
  final s = skill.toLowerCase();
  if (programmingLanguages.contains(s)) return 'Programming Languages';
  if (frameworks.contains(s)) return 'Frameworks & Libraries';
  if (databases.contains(s)) return 'Databases';
  if (cloudInfra.contains(s)) return 'Cloud & Infrastructure';
  if (devops.contains(s)) return 'DevOps & CI/CD';
  if (dataML.contains(s)) return 'Data Science & ML/AI';
  if (testing.contains(s)) return 'Testing';
  if (tools.contains(s)) return 'Tools & Platforms';
  if (concepts.contains(s)) return 'Concepts & Methodologies';
  if (security.contains(s)) return 'Security';
  return null;
}
