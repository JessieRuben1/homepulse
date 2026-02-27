# Adding Additional Routers or Mesh Nodes

If you have more than one router (e.g., main router + mesh nodes), add each
as a separate scrape target in `prometheus/prometheus.yml`:

```yaml
- job_name: 'snmp_router_2'
  static_configs:
    - targets: ['192.168.1.2']   # Second router / mesh node IP
  metrics_path: /snmp
  params:
    module: [if_mib]
  relabel_configs:
    - source_labels: [__address__]
      target_label: __param_target
    - target_label: __address__
      replacement: snmp_exporter:9116
```

Then reload Prometheus:
```bash
docker compose restart prometheus
```
