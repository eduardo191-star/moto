.class Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;
.super Ljava/lang/Object;
.source "DateTimeFormatterBuilder.java"

# interfaces
.implements Ljava/time/format/DateTimeFormatterBuilder$DateTimePrinterParser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/time/format/DateTimeFormatterBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ZoneIdPrinterParser"
.end annotation


# static fields
.field private static volatile greylist-max-o cachedPrefixTree:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile greylist-max-o cachedPrefixTreeCI:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final greylist-max-o description:Ljava/lang/String;

.field private final greylist-max-o query:Ljava/time/temporal/TemporalQuery;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/time/temporal/TemporalQuery<",
            "Ljava/time/ZoneId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor greylist-max-o <init>(Ljava/time/temporal/TemporalQuery;Ljava/lang/String;)V
    .registers 3
    .param p2, "description"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/temporal/TemporalQuery<",
            "Ljava/time/ZoneId;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 4392
    .local p1, "query":Ljava/time/temporal/TemporalQuery;, "Ljava/time/temporal/TemporalQuery<Ljava/time/ZoneId;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4393
    iput-object p1, p0, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->query:Ljava/time/temporal/TemporalQuery;

    .line 4394
    iput-object p2, p0, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->description:Ljava/lang/String;

    .line 4395
    return-void
.end method

.method private greylist-max-o parseOffsetBased(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;IILjava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;)I
    .registers 12
    .param p1, "context"    # Ljava/time/format/DateTimeParseContext;
    .param p2, "text"    # Ljava/lang/CharSequence;
    .param p3, "prefixPos"    # I
    .param p4, "position"    # I
    .param p5, "parser"    # Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    .line 4507
    invoke-interface {p2, p3, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 4508
    .local v0, "prefix":Ljava/lang/String;
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lt p4, v1, :cond_1a

    .line 4509
    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4510
    return p4

    .line 4514
    :cond_1a
    invoke-interface {p2, p4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-ne v1, v2, :cond_36

    const-string v1, "GMT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 4515
    const-string v1, "GMT0"

    invoke-static {v1}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4516
    add-int/lit8 v1, p4, 0x1

    return v1

    .line 4520
    :cond_36
    invoke-interface {p2, p4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-eq v1, v2, :cond_7d

    .line 4521
    invoke-interface {p2, p4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x5a

    invoke-virtual {p1, v1, v2}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v1

    if-eqz v1, :cond_49

    goto :goto_7d

    .line 4526
    :cond_49
    invoke-virtual {p1}, Ljava/time/format/DateTimeParseContext;->copy()Ljava/time/format/DateTimeParseContext;

    move-result-object v1

    .line 4527
    .local v1, "newContext":Ljava/time/format/DateTimeParseContext;
    invoke-virtual {p5, v1, p2, p4}, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->parse(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;I)I

    move-result v2

    .line 4529
    .local v2, "endPos":I
    if-gez v2, :cond_63

    .line 4530
    :try_start_53
    sget-object v3, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->INSTANCE_ID_Z:Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    if-ne p5, v3, :cond_59

    .line 4531
    not-int v3, p3

    return v3

    .line 4533
    :cond_59
    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4534
    return p4

    .line 4540
    :catch_61
    move-exception v3

    goto :goto_7a

    .line 4536
    :cond_63
    sget-object v3, Ljava/time/temporal/ChronoField;->OFFSET_SECONDS:Ljava/time/temporal/ChronoField;

    invoke-virtual {v1, v3}, Ljava/time/format/DateTimeParseContext;->getParsed(Ljava/time/temporal/TemporalField;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    long-to-int v3, v3

    .line 4537
    .local v3, "offset":I
    invoke-static {v3}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    move-result-object v4

    .line 4538
    .local v4, "zoneOffset":Ljava/time/ZoneOffset;
    invoke-static {v0, v4}, Ljava/time/ZoneId;->ofOffset(Ljava/lang/String;Ljava/time/ZoneOffset;)Ljava/time/ZoneId;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V
    :try_end_79
    .catch Ljava/time/DateTimeException; {:try_start_53 .. :try_end_79} :catch_61

    .line 4539
    return v2

    .line 4540
    .end local v3    # "offset":I
    .end local v4    # "zoneOffset":Ljava/time/ZoneOffset;
    :goto_7a
    nop

    .line 4541
    .local v3, "dte":Ljava/time/DateTimeException;
    not-int v4, p3

    return v4

    .line 4522
    .end local v1    # "newContext":Ljava/time/format/DateTimeParseContext;
    .end local v2    # "endPos":I
    .end local v3    # "dte":Ljava/time/DateTimeException;
    :cond_7d
    :goto_7d
    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4523
    return p4
.end method


# virtual methods
.method public greylist-max-o format(Ljava/time/format/DateTimePrintContext;Ljava/lang/StringBuilder;)Z
    .registers 5
    .param p1, "context"    # Ljava/time/format/DateTimePrintContext;
    .param p2, "buf"    # Ljava/lang/StringBuilder;

    .line 4399
    iget-object v0, p0, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->query:Ljava/time/temporal/TemporalQuery;

    invoke-virtual {p1, v0}, Ljava/time/format/DateTimePrintContext;->getValue(Ljava/time/temporal/TemporalQuery;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/time/ZoneId;

    .line 4400
    .local v0, "zone":Ljava/time/ZoneId;
    if-nez v0, :cond_c

    .line 4401
    const/4 v1, 0x0

    return v1

    .line 4403
    :cond_c
    invoke-virtual {v0}, Ljava/time/ZoneId;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4404
    const/4 v1, 0x1

    return v1
.end method

.method protected greylist-max-o getTree(Ljava/time/format/DateTimeParseContext;)Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;
    .registers 8
    .param p1, "context"    # Ljava/time/format/DateTimeParseContext;

    .line 4415
    invoke-static {}, Ljava/time/zone/ZoneRulesProvider;->getAvailableZoneIds()Ljava/util/Set;

    move-result-object v0

    .line 4416
    .local v0, "regionIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    .line 4417
    .local v1, "regionIdsSize":I
    invoke-virtual {p1}, Ljava/time/format/DateTimeParseContext;->isCaseSensitive()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 4418
    sget-object v2, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTree:Ljava/util/Map$Entry;

    goto :goto_13

    :cond_11
    sget-object v2, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTreeCI:Ljava/util/Map$Entry;

    .line 4419
    .local v2, "cached":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;>;"
    :goto_13
    if-eqz v2, :cond_21

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v1, :cond_59

    .line 4420
    :cond_21
    monitor-enter p0

    .line 4421
    :try_start_22
    invoke-virtual {p1}, Ljava/time/format/DateTimeParseContext;->isCaseSensitive()Z

    move-result v3

    nop

    if-eqz v3, :cond_2e

    sget-object v3, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTree:Ljava/util/Map$Entry;

    goto :goto_30

    .line 4430
    :catchall_2c
    move-exception v3

    goto :goto_60

    .line 4421
    :cond_2e
    sget-object v3, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTreeCI:Ljava/util/Map$Entry;

    :goto_30
    move-object v2, v3

    .line 4422
    if-eqz v2, :cond_3f

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v1, :cond_58

    .line 4423
    :cond_3f
    new-instance v3, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, p1}, Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;->newTree(Ljava/util/Set;Ljava/time/format/DateTimeParseContext;)Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v3

    .line 4424
    invoke-virtual {p1}, Ljava/time/format/DateTimeParseContext;->isCaseSensitive()Z

    move-result v3

    if-eqz v3, :cond_56

    .line 4425
    sput-object v2, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTree:Ljava/util/Map$Entry;

    goto :goto_58

    .line 4427
    :cond_56
    sput-object v2, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->cachedPrefixTreeCI:Ljava/util/Map$Entry;

    .line 4430
    :cond_58
    :goto_58
    monitor-exit p0
    :try_end_59
    .catchall {:try_start_22 .. :try_end_59} :catchall_2c

    .line 4432
    :cond_59
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;

    return-object v3

    .line 4430
    :goto_60
    :try_start_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_2c

    throw v3
.end method

.method public greylist-max-o parse(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;I)I
    .registers 15
    .param p1, "context"    # Ljava/time/format/DateTimeParseContext;
    .param p2, "text"    # Ljava/lang/CharSequence;
    .param p3, "position"    # I

    .line 4442
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 4443
    .local v0, "length":I
    if-gt p3, v0, :cond_112

    .line 4446
    if-ne p3, v0, :cond_a

    .line 4447
    not-int v1, p3

    return v1

    .line 4451
    :cond_a
    invoke-interface {p2, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 4452
    .local v1, "nextChar":C
    const/16 v2, 0x2b

    if-eq v1, v2, :cond_106

    const/16 v3, 0x2d

    if-ne v1, v3, :cond_1b

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    goto/16 :goto_109

    .line 4454
    :cond_1b
    add-int/lit8 v4, p3, 0x2

    if-lt v0, v4, :cond_d6

    .line 4455
    add-int/lit8 v4, p3, 0x1

    invoke-interface {p2, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 4456
    .local v4, "nextNextChar":C
    const/16 v5, 0x55

    invoke-virtual {p1, v1, v5}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v5

    const/16 v6, 0x54

    if-eqz v5, :cond_86

    invoke-virtual {p1, v4, v6}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v5

    if-eqz v5, :cond_86

    .line 4457
    add-int/lit8 v5, p3, 0x3

    if-lt v0, v5, :cond_78

    add-int/lit8 v5, p3, 0x2

    invoke-interface {p2, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x43

    invoke-virtual {p1, v5, v6}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v5

    if-eqz v5, :cond_78

    .line 4461
    add-int/lit8 v5, p3, 0x3

    nop

    if-eq v0, v5, :cond_6b

    add-int/lit8 v5, p3, 0x3

    .line 4462
    invoke-interface {p2, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-virtual {p1, v5, v2}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v2

    nop

    if-nez v2, :cond_6b

    add-int/lit8 v2, p3, 0x3

    .line 4463
    invoke-interface {p2, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-virtual {p1, v2, v3}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v2

    if-eqz v2, :cond_66

    goto :goto_6b

    :cond_66
    move-object v6, p1

    move-object v7, p2

    move v8, p3

    goto/16 :goto_d9

    .line 4464
    :cond_6b
    :goto_6b
    add-int/lit8 v9, p3, 0x3

    sget-object v10, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->INSTANCE_ID_ZERO:Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .end local p2    # "text":Ljava/lang/CharSequence;
    .end local p3    # "position":I
    .local v6, "context":Ljava/time/format/DateTimeParseContext;
    .local v7, "text":Ljava/lang/CharSequence;
    .local v8, "position":I
    invoke-direct/range {v5 .. v10}, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->parseOffsetBased(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;IILjava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;)I

    move-result p1

    return p1

    .line 4457
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .end local v7    # "text":Ljava/lang/CharSequence;
    .end local v8    # "position":I
    .restart local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local p2    # "text":Ljava/lang/CharSequence;
    .restart local p3    # "position":I
    :cond_78
    move-object v6, p1

    move-object v7, p2

    move v8, p3

    .line 4467
    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .end local p2    # "text":Ljava/lang/CharSequence;
    .end local p3    # "position":I
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v7    # "text":Ljava/lang/CharSequence;
    .restart local v8    # "position":I
    add-int/lit8 v9, v8, 0x2

    sget-object v10, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->INSTANCE_ID_ZERO:Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->parseOffsetBased(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;IILjava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;)I

    move-result p1

    move-object p2, v6

    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .local p2, "context":Ljava/time/format/DateTimeParseContext;
    return p1

    .line 4456
    .end local v7    # "text":Ljava/lang/CharSequence;
    .end local v8    # "position":I
    .restart local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .local p2, "text":Ljava/lang/CharSequence;
    .restart local p3    # "position":I
    :cond_86
    move-object v7, p2

    move v8, p3

    move-object p2, p1

    .line 4469
    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .end local p3    # "position":I
    .restart local v7    # "text":Ljava/lang/CharSequence;
    .restart local v8    # "position":I
    .local p2, "context":Ljava/time/format/DateTimeParseContext;
    const/16 p1, 0x47

    invoke-virtual {p2, v1, p1}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result p1

    if-eqz p1, :cond_d4

    add-int/lit8 p3, v8, 0x3

    if-lt v0, p3, :cond_d4

    .line 4470
    const/16 p1, 0x4d

    invoke-virtual {p2, v4, p1}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result p1

    if-eqz p1, :cond_d2

    add-int/lit8 p3, v8, 0x2

    invoke-interface {v7, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    invoke-virtual {p2, p1, v6}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result p1

    if-eqz p1, :cond_d2

    .line 4471
    add-int/lit8 p3, v8, 0x4

    if-lt v0, p3, :cond_c7

    add-int/lit8 p3, v8, 0x3

    invoke-interface {v7, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p3, 0x30

    invoke-virtual {p2, p1, p3}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result p1

    if-eqz p1, :cond_c7

    .line 4472
    const-string p1, "GMT0"

    invoke-static {p1}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4473
    add-int/lit8 p3, v8, 0x4

    return p3

    .line 4475
    :cond_c7
    add-int/lit8 v9, v8, 0x3

    sget-object v10, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->INSTANCE_ID_ZERO:Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    move-object v5, p0

    move-object v6, p2

    .end local p2    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    invoke-direct/range {v5 .. v10}, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->parseOffsetBased(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;IILjava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;)I

    move-result p1

    return p1

    .line 4470
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local p2    # "context":Ljava/time/format/DateTimeParseContext;
    :cond_d2
    move-object v6, p2

    .end local p2    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    goto :goto_d9

    .line 4469
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local p2    # "context":Ljava/time/format/DateTimeParseContext;
    :cond_d4
    move-object v6, p2

    .end local p2    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    goto :goto_d9

    .line 4454
    .end local v4    # "nextNextChar":C
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .end local v7    # "text":Ljava/lang/CharSequence;
    .end local v8    # "position":I
    .restart local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .local p2, "text":Ljava/lang/CharSequence;
    .restart local p3    # "position":I
    :cond_d6
    move-object v6, p1

    move-object v7, p2

    move v8, p3

    .line 4480
    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .end local p2    # "text":Ljava/lang/CharSequence;
    .end local p3    # "position":I
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v7    # "text":Ljava/lang/CharSequence;
    .restart local v8    # "position":I
    :goto_d9
    invoke-virtual {p0, v6}, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->getTree(Ljava/time/format/DateTimeParseContext;)Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;

    move-result-object p1

    .line 4481
    .local p1, "tree":Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;
    new-instance p2, Ljava/text/ParsePosition;

    invoke-direct {p2, v8}, Ljava/text/ParsePosition;-><init>(I)V

    .line 4482
    .local p2, "ppos":Ljava/text/ParsePosition;
    invoke-virtual {p1, v7, p2}, Ljava/time/format/DateTimeFormatterBuilder$PrefixTree;->match(Ljava/lang/CharSequence;Ljava/text/ParsePosition;)Ljava/lang/String;

    move-result-object p3

    .line 4483
    .local p3, "parsedZoneId":Ljava/lang/String;
    if-nez p3, :cond_fa

    .line 4484
    const/16 v2, 0x5a

    invoke-virtual {v6, v1, v2}, Ljava/time/format/DateTimeParseContext;->charEquals(CC)Z

    move-result v2

    if-eqz v2, :cond_f8

    .line 4485
    sget-object v2, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    invoke-virtual {v6, v2}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4486
    add-int/lit8 v2, v8, 0x1

    return v2

    .line 4488
    :cond_f8
    not-int v2, v8

    return v2

    .line 4490
    :cond_fa
    invoke-static {p3}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/time/format/DateTimeParseContext;->setParsed(Ljava/time/ZoneId;)V

    .line 4491
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    return v2

    .line 4452
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .end local v7    # "text":Ljava/lang/CharSequence;
    .end local v8    # "position":I
    .local p1, "context":Ljava/time/format/DateTimeParseContext;
    .local p2, "text":Ljava/lang/CharSequence;
    .local p3, "position":I
    :cond_106
    move-object v6, p1

    move-object v7, p2

    move v8, p3

    .line 4453
    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .end local p2    # "text":Ljava/lang/CharSequence;
    .end local p3    # "position":I
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v7    # "text":Ljava/lang/CharSequence;
    .restart local v8    # "position":I
    :goto_109
    sget-object v10, Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;->INSTANCE_ID_Z:Ljava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;

    move v9, v8

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->parseOffsetBased(Ljava/time/format/DateTimeParseContext;Ljava/lang/CharSequence;IILjava/time/format/DateTimeFormatterBuilder$OffsetIdPrinterParser;)I

    move-result p1

    return p1

    .line 4444
    .end local v1    # "nextChar":C
    .end local v6    # "context":Ljava/time/format/DateTimeParseContext;
    .end local v7    # "text":Ljava/lang/CharSequence;
    .end local v8    # "position":I
    .restart local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local p2    # "text":Ljava/lang/CharSequence;
    .restart local p3    # "position":I
    :cond_112
    move-object v6, p1

    .end local p1    # "context":Ljava/time/format/DateTimeParseContext;
    .restart local v6    # "context":Ljava/time/format/DateTimeParseContext;
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 4547
    iget-object v0, p0, Ljava/time/format/DateTimeFormatterBuilder$ZoneIdPrinterParser;->description:Ljava/lang/String;

    return-object v0
.end method
