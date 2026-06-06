################################################################################
# DuckDB-Wasm extension base config
################################################################################
#

duckdb_extension_load(json DONT_LINK)
duckdb_extension_load(parquet DONT_LINK)
duckdb_extension_load(autocomplete DONT_LINK)

duckdb_extension_load(icu DONT_LINK)
duckdb_extension_load(httpfs DONT_LINK
	GIT_URL https://github.com/duckdb/duckdb-httpfs
	GIT_TAG 52afb4204a3238d6ee132e83340f8d68c40ee91c
)
# DuckDB 1.5.3 excludes delta from WASM builds upstream: its default Rust
# engine depends on non-Send browser WASM futures.
# duckdb_extension_load(delta DONT_LINK)
duckdb_extension_load(quack DONT_LINK
	GIT_URL https://github.com/duckdb/duckdb-quack
	GIT_TAG 1693647c152b438aa2a6a9ad71764f99c5a561e0
)
duckdb_extension_load(tpcds DONT_LINK)
duckdb_extension_load(tpch DONT_LINK)
