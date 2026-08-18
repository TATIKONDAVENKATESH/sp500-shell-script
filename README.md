# S&P 500 Company Data Shell Script

A Bash shell script that downloads the S&P 500 company constituents dataset from GitHub and extracts the company name, headquarters location, and founding year. The output is sorted chronologically by founding year.

## Assignment

Given the following CSV URL:

https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv

Output:

- Company name
- Location
- Founding year
- Sorted by founding year

## Technologies

- Bash
- `curl`
- `awk`
- `sort`
- Unix/Linux shell commands

## Project Structure

```text
sp500-shell-script/
│
├── companies.sh
├── README.md
└── .gitignore