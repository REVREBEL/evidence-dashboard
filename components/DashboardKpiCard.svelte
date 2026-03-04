<script>
    import { onMount, onDestroy } from "svelte";
    import { createRoot } from "react-dom/client";
    import { KpiCard } from "./devlink/KpiCard";
    import "./devlink/global.css";

    import { fmt } from "@evidence-dev/component-utilities/formatting";

    // Props from Evidence
    export let data;

    // Data keys
    export let primary_metric_value;
    export let primary_metric_var;
    export let metric1_value;
    export let metric1_var;
    export let metric2_value;
    export let metric2_var;
    export let metric3_value;
    export let metric3_var;
    export let metric4_value;
    export let metric4_var;

    // Formatting tags
    export let primary_metric_fmt = "usd";
    export let primary_metric_var_fmt = "usd_var";
    export let metric1_fmt = "num";
    export let metric1_var_fmt = "num_var";
    export let metric2_fmt = "num";
    export let metric2_var_fmt = "num_var";
    export let metric3_fmt = "usd";
    export let metric3_var_fmt = "usd_var";
    export let metric4_fmt = "usd";
    export let metric4_var_fmt = "usd_var";

    let container;
    let chart1SlotWrapper;
    let chart2SlotWrapper;
    let root;

    // Helper to resolve row data
    function resolveRow() {
        let row = null;
        if (data && typeof data[Symbol.iterator] === "function") {
            for (const item of data) {
                row = item;
                break;
            }
        } else if (data && data.length > 0) {
            row = data[0];
        }
        return row;
    }

    // Helper to format a resolved value using Evidence fmt
    function resolveAndFormat(valProp, fmtTag) {
        if (!valProp) return "$0";
        const row = resolveRow();

        let rawValue = valProp;
        if (row && row[valProp] !== undefined) {
            rawValue = row[valProp];
        }

        // Apply Evidence formatting if it's a number
        if (typeof rawValue === "number" && fmtTag) {
            return fmt(rawValue, fmtTag);
        }

        return String(rawValue);
    }

    onMount(() => {
        root = createRoot(container);
        renderReact();
    });

    // Re-render when props change. Svelte requires dependencies to be mentioned explicitly.
    $: if (root && data) {
        renderReact();
    }

    onDestroy(() => {
        if (root) {
            root.unmount();
        }
    });

    // Helper to determine variance class based on the sign of the value
    function getVarianceClass(valProp) {
        if (!valProp) return "is-positive";
        const row = resolveRow();
        if (row && typeof row[valProp] === "number") {
            return row[valProp] < 0 ? "is-negative" : "is-positive";
        }

        // Fallback for strings
        const val = resolveAndFormat(valProp, null);
        if (typeof val === "string" && val.includes("-")) {
            return "is-negative";
        }
        return "is-positive";
    }

    function renderReact() {
        import("react").then((React) => {
            const props = {
                primaryMetricPrimaryMetricSlot: resolveAndFormat(
                    primary_metric_value,
                    primary_metric_fmt,
                ),
                primaryMetricPrimaryMetricVarSlot: resolveAndFormat(
                    primary_metric_var,
                    primary_metric_var_fmt,
                ),
                primaryMetricPrimaryMetricVarRuntimeProps: {
                    className: getVarianceClass(primary_metric_var),
                },
                metric1SubMetricSlot: resolveAndFormat(
                    metric1_value,
                    metric1_fmt,
                ),
                metric1SubMetricVarSlot: resolveAndFormat(
                    metric1_var,
                    metric1_var_fmt,
                ),
                metric1MetricVarRuntimeProps: {
                    className: getVarianceClass(metric1_var),
                },
                metric2SubMetricSlot: resolveAndFormat(
                    metric2_value,
                    metric2_fmt,
                ),
                metric2SubMetricVarSlot: resolveAndFormat(
                    metric2_var,
                    metric2_var_fmt,
                ),
                metric2SubMetricVarRuntimeProps: {
                    className: getVarianceClass(metric2_var),
                },
                metric3SubMetricSlot: resolveAndFormat(
                    metric3_value,
                    metric3_fmt,
                ),
                metric3SubMetricVarSlot: resolveAndFormat(
                    metric3_var,
                    metric3_var_fmt,
                ),
                metric3SubMetricVarRuntimeProps: {
                    className: getVarianceClass(metric3_var),
                },
                metric4SubMetricSlot: resolveAndFormat(
                    metric4_value,
                    metric4_fmt,
                ),
                metric4SubMetricVarSlot: resolveAndFormat(
                    metric4_var,
                    metric4_var_fmt,
                ),
                metric4SubMetricVarRuntimeProps: {
                    className: getVarianceClass(metric4_var),
                },
                // Bridge Svelte Slots to React children using a ref callback
                chart1ChartSlot: React.default.createElement("div", {
                    style: { width: "100%", height: "100%" },
                    ref: (el) => {
                        if (el && chart1SlotWrapper)
                            el.appendChild(chart1SlotWrapper);
                    },
                }),
                chart2ChartSlot: React.default.createElement("div", {
                    style: { width: "100%", height: "100%" },
                    ref: (el) => {
                        if (el && chart2SlotWrapper)
                            el.appendChild(chart2SlotWrapper);
                    },
                }),
            };

            root.render(React.default.createElement(KpiCard, props));
        });
    }
</script>

<div bind:this={container}></div>

<!-- Hidden wrappers to capture the Svelte slots so we can append them into the React DOM -->
<div style="display: none;">
    <div bind:this={chart1SlotWrapper} style="width: 100%; height: 100%;">
        <slot name="chart1"></slot>
    </div>
    <div bind:this={chart2SlotWrapper} style="width: 100%; height: 100%;">
        <slot name="chart2"></slot>
    </div>
</div>
