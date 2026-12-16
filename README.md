# Updating WRDS tables

The scripts call `db2pq update` directly. From the root of `wrds_pq`,
use `uv` to prepare the project environment and check the CLI version.

```bash
uv run --locked db2pq --version
```

The project uses `db2pq` 0.4.1 or later from PyPI.

Use this directory's private `.env` for the account, Parquet destination
and archive preference. For example,

```text
WRDS_ID=your_wrds_id
DATA_DIR=~/Dropbox/pq_data
DB2PQ_ARCHIVE=1
```

Store the PostgreSQL password in `.pgpass`. Explicit arguments such as `--data-dir`
take priority, followed by the project's `.env` and then the shell.
The CLI never prompts for credentials. The project includes the `sas`
extra for RavenPack, which also needs WRDS Cloud SSH access.

## Running the updates

Preview one table, one schema script, all active scripts or the 22 working
copies used for the books. The previews only read local file metadata.
They do not connect to a database or write Parquet files.

```bash
uv run --locked db2pq update crsp.msf --dry-run
uv run --locked ./update_crsp.sh --dry-run
uv run --locked ./update_wrds.sh --dry-run
uv run --locked ./book_tables.sh --dry-run
```

Run these commands from the root of `wrds_pq` so `uv` selects the project
environment and `db2pq` reads the local `.env`. Remove `--dry-run` to
perform the updates.

[update_wrds.sh](update_wrds.sh) lists the scripts in the order they run.
Comment out a line to omit a script. RavenPack is commented out while
access is unavailable. The launcher passes options such as `--dry-run`
to each script. To update just one group of tables, run its script directly.

`DB2PQ_ARCHIVE=1` tells `db2pq update` to archive the previous file
before replacing it. The default is off. Pass `--archive` or `--no-archive`
to override the setting for one run. To check the defaults without
connecting, run `uv run db2pq doctor`.

The Audit Analytics scripts use `--drop` to exclude columns. When updating
the default destination, `db2pq` requires archiving for these commands,
even with `--dry-run`. Set `DB2PQ_ARCHIVE=1` as above or pass `--archive`
when running these scripts or `update_wrds.sh`.

## When an update stops

Each script stops when a command returns a nonzero exit code.
`update_wrds.sh` returns that code without starting the next script.

- `0` means all tables in the command were written, already current
  (`up_to_date`) or successfully previewed. The script continues.
- `1` means a source table was missing, the source date was unknown,
  the query returned no rows or the destination was unreadable.
  `db2pq update` finishes the other tables named in that command
  before returning `1`.
- `2` stops the command immediately on a configuration, connection or
  export error.

Make online-only files available offline before updating them. A dry
run cannot verify source dates or access rights.

## Maintaining the column types

- The [legal-case feed](update_corporate_legal.sh) has 103 category
  flags. The ranges in the loop omit 27, 45–47, 65 and 104 because the
  original set of fields has gaps. Check these ranges when the source
  schema changes. The other Boolean fields are `cross_claim`,
  `counter_claim` and `magistrate`.
- The [audit compliance](update_audit_compliance.sh) and
  [corporate legal](update_corporate_legal.sh) scripts also convert
  keys, flags and text dates. Check codes and non-null counts before
  changing Boolean overrides. Unrecognized codes become null.
- The [CRSP script](update_crsp.sh) keeps the two `capn` casts
  from small integers and five conversions from double precision on the
  link tables. It accepts the native integer types for `permno` and
  `permco`.
- The [RavenPack script](update_rpa.sh) uses the SAS source date
  and reads each annual equity table without batching. Check available
  memory and access to both WRDS services before running it.
