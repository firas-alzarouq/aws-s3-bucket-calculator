# Total Bucket Size Calculator

Calculates the total size of all (or a subset of) AWS S3 buckets and prints a grand total in GB.

## Prerequisites

- [AWS CLI](https://aws.amazon.com/cli/) installed and configured (`aws configure`)
- `numfmt` (part of `coreutils`)
- `awk`

## Usage

```bash
chmod +x total-buckets-size.sh
./total-buckets-size.sh   
