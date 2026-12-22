CREATE TABLE [players_main].[players] (
    [playerid]     VARCHAR (20)  NULL,
    [birthyear]    INT           NULL,
    [birthmonth]   INT           NULL,
    [birthday]     INT           NULL,
    [birthcountry] VARCHAR (50)  NULL,
    [birthstate]   VARCHAR (50)  NULL,
    [birthcity]    VARCHAR (50)  NULL,
    [deathyear]    INT           NULL,
    [deathmonth]   INT           NULL,
    [deathday]     INT           NULL,
    [deathcountry] VARCHAR (50)  NULL,
    [deathstate]   VARCHAR (50)  NULL,
    [deathcity]    VARCHAR (50)  NULL,
    [namefirst]    VARCHAR (50)  NULL,
    [namelast]     VARCHAR (50)  NULL,
    [namegiven]    VARCHAR (100) NULL,
    [weight]       INT           NULL,
    [height]       INT           NULL,
    [bats]         VARCHAR (1)   NULL,
    [throws]       VARCHAR (1)   NULL,
    [debut]        DATETIME2 (6) NULL,
    [finalgame]    DATETIME2 (6) NULL,
    [retroid]      VARCHAR (20)  NULL,
    [bbrefid]      VARCHAR (20)  NULL
);


GO