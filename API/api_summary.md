# API Summary

## What is a REST API?

A REST API is a way for applications to communicate over the internet using HTTP requests. It allows systems to exchange data in a standard and simple format.

## HTTP Status Codes

### 200
The request was successful and data was returned.

### 404
The requested resource could not be found.

## jq Filter Used

```bash
jq '{name:.name,repos:.public_repos,followers:.followers,joined:.created_at}'
