-- 1. procedure for refreshing watermark
CREATE   PROCEDURE players_main.UpdateLastWatermark
    @TableName    VARCHAR(128),
    @NewWatermark DATETIME2(6)
AS
BEGIN
    SET NOCOUNT ON;

    IF @NewWatermark IS NULL
        THROW 50001, 'NewWatermark cannot be NULL', 1;

    MERGE players_main.etl_watermark AS target
    USING (
        SELECT @TableName AS watermark_table, @NewWatermark AS last_watermark
    ) AS src
        ON target.watermark_table = src.watermark_table
    WHEN MATCHED AND src.last_watermark >= target.last_watermark THEN
        UPDATE SET
            target.last_watermark = src.last_watermark,
            target.updated_at_utc = SYSUTCDATETIME()
    WHEN NOT MATCHED THEN
        INSERT (watermark_table, last_watermark, updated_at_utc)
        VALUES (src.watermark_table, src.last_watermark, SYSUTCDATETIME());
END;

GO