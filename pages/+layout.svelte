<!-- @format -->
<link rel="stylesheet" href="/static/custom.css"/>
<script>
  import "@evidence-dev/tailwind/fonts.css";
  import "../app.css";
  import "/static/custom.css";
  import { EvidenceDefaultLayout } from "@evidence-dev/core-components";
  export let data;
</script>

<EvidenceDefaultLayout
  {data}
  logo="/static/logo.png"
  builtWithEvidence="false"
  homePageName="REBEL DATA"
  neverShowQueries="true"
  fullWidth="true"
  title="REVREBEL Metrics"
>
  <slot slot="content" />
</EvidenceDefaultLayout>
