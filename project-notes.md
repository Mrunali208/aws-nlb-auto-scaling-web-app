## Challenges Faced

- SSH connection timeout due to missing public IP
- Target group unhealthy due to Apache not installed
- DNS_PROBE_FINISHED_NXDOMAIN due to propagation delay
- NLB timeout due to incorrect security group

## Solutions

- Enabled auto-assign public IP
- Fixed user-data script
- Waited for DNS propagation
- Recreated NLB with correct configuration