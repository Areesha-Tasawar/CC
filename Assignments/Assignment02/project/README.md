# Assignment 02 — AWS Nginx and Apache

## Architecture

Internet
   |
Internet Gateway
   |
Public subnet
   |
Nginx proxy
   |-- Apache primary 1
   |-- Apache primary 2
   `-- Apache backup

## Prerequisites
List the tools and versions used.

## Deployment
Explain how to initialize Terraform, review the plan,
apply it, and view the outputs.

## Terraform modules
List each module's inputs and outputs.

## VPC and routing
Explain how root main.tf creates the VPC and passes its ID
and default route table ID to the networking module.
Explain how the public subnet uses the route table and
how the Internet Gateway provides the internet route.

## Security groups
Document the rules actually defined in your Terraform files.

## Backend configuration
Describe how Nginx uses the Apache private IP addresses.

## Tests and results
Record the load-balancing, cache, HTTPS, backup, custom
error page, rate-limit, and health-monitoring results.

## Logs
List the log paths used in your implementation.

## Troubleshooting
Describe the errors you encountered and how you fixed them.

## Limitations
The backup test shows that Nginx can send traffic to the
backup when both primaries are unavailable. It does not
prove that the whole system is highly available: one proxy
in one Availability Zone remains a single point of failure.