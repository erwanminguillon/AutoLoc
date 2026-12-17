# Reading the dashboard

Actuator and Micrometer publish metrics at /actuator/prometheus. Prometheus collects a sample every five seconds. Grafana reads the samples from http://prometheus:9090.

The two charts show requests per second and JVM memory in bytes. The two current values show process CPU usage and live threads.

The API requires a login by default. To let the scraper read metrics, the two Actuator routes have explicit access rules. The health check returned 200 without a login. Keep detailed health information private outside the lab.
