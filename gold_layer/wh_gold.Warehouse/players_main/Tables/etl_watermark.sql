CREATE TABLE [players_main].[etl_watermark] (
    [watermark_table] VARCHAR (128) NOT NULL,
    [last_watermark]  DATETIME2 (6) NOT NULL,
    [updated_at_utc]  DATETIME2 (6) NOT NULL
);


GO