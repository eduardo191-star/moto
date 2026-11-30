.class public Ljava/text/MessageFormat;
.super Ljava/text/Format;
.source "MessageFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/text/MessageFormat$Field;
    }
.end annotation


# static fields
.field private static final greylist-max-o DATE_TIME_MODIFIERS:[I

.field private static final greylist-max-o DATE_TIME_MODIFIER_KEYWORDS:[Ljava/lang/String;

.field private static final greylist-max-o INITIAL_FORMATS:I = 0xa

.field private static final blacklist MAX_ARGUMENT_INDEX:I = 0x2710

.field private static final greylist-max-o MODIFIER_CURRENCY:I = 0x1

.field private static final greylist-max-o MODIFIER_DEFAULT:I = 0x0

.field private static final greylist-max-o MODIFIER_FULL:I = 0x4

.field private static final greylist-max-o MODIFIER_INTEGER:I = 0x3

.field private static final greylist-max-o MODIFIER_LONG:I = 0x3

.field private static final greylist-max-o MODIFIER_MEDIUM:I = 0x2

.field private static final greylist-max-o MODIFIER_PERCENT:I = 0x2

.field private static final greylist-max-o MODIFIER_SHORT:I = 0x1

.field private static final greylist-max-o NUMBER_MODIFIER_KEYWORDS:[Ljava/lang/String;

.field private static final greylist-max-o SEG_INDEX:I = 0x1

.field private static final greylist-max-o SEG_MODIFIER:I = 0x3

.field private static final greylist-max-o SEG_RAW:I = 0x0

.field private static final greylist-max-o SEG_TYPE:I = 0x2

.field private static final greylist-max-o TYPE_CHOICE:I = 0x4

.field private static final greylist-max-o TYPE_DATE:I = 0x2

.field private static final greylist-max-o TYPE_KEYWORDS:[Ljava/lang/String;

.field private static final greylist-max-o TYPE_NULL:I = 0x0

.field private static final greylist-max-o TYPE_NUMBER:I = 0x1

.field private static final greylist-max-o TYPE_TIME:I = 0x3

.field private static final whitelist serialVersionUID:J = 0x59ea973e12bd01a8L


# instance fields
.field private greylist-max-o argumentNumbers:[I

.field private greylist-max-o formats:[Ljava/text/Format;

.field private greylist-max-o locale:Ljava/util/Locale;

.field private greylist-max-o maxOffset:I

.field private greylist-max-o offsets:[I

.field private greylist-max-o pattern:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 1402
    const-string v0, "time"

    const-string v1, "choice"

    const-string v2, ""

    const-string v3, "number"

    const-string v4, "date"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljava/text/MessageFormat;->TYPE_KEYWORDS:[Ljava/lang/String;

    .line 1416
    const-string v0, "percent"

    const-string v1, "integer"

    const-string v3, "currency"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljava/text/MessageFormat;->NUMBER_MODIFIER_KEYWORDS:[Ljava/lang/String;

    .line 1429
    const-string v0, "long"

    const-string v1, "full"

    const-string v3, "short"

    const-string v4, "medium"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljava/text/MessageFormat;->DATE_TIME_MODIFIER_KEYWORDS:[Ljava/lang/String;

    .line 1438
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v2, v3, v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;

    .line 371
    invoke-direct {p0}, Ljava/text/Format;-><init>()V

    .line 1216
    const-string v0, ""

    iput-object v0, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    .line 1225
    const/16 v0, 0xa

    new-array v1, v0, [Ljava/text/Format;

    iput-object v1, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1232
    new-array v1, v0, [I

    iput-object v1, p0, Ljava/text/MessageFormat;->offsets:[I

    .line 1240
    new-array v0, v0, [I

    iput-object v0, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1252
    const/4 v0, -0x1

    iput v0, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 372
    sget-object v0, Ljava/util/Locale$Category;->FORMAT:Ljava/util/Locale$Category;

    invoke-static {v0}, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 373
    invoke-virtual {p0, p1}, Ljava/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 374
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/util/Locale;)V
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "locale"    # Ljava/util/Locale;

    .line 391
    invoke-direct {p0}, Ljava/text/Format;-><init>()V

    .line 1216
    const-string v0, ""

    iput-object v0, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    .line 1225
    const/16 v0, 0xa

    new-array v1, v0, [Ljava/text/Format;

    iput-object v1, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1232
    new-array v1, v0, [I

    iput-object v1, p0, Ljava/text/MessageFormat;->offsets:[I

    .line 1240
    new-array v0, v0, [I

    iput-object v0, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1252
    const/4 v0, -0x1

    iput v0, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 392
    iput-object p2, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 393
    invoke-virtual {p0, p1}, Ljava/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 394
    return-void
.end method

.method private greylist-max-o append(Ljava/lang/StringBuffer;Ljava/text/CharacterIterator;)V
    .registers 6
    .param p1, "result"    # Ljava/lang/StringBuffer;
    .param p2, "iterator"    # Ljava/text/CharacterIterator;

    .line 1379
    invoke-interface {p2}, Ljava/text/CharacterIterator;->first()C

    move-result v0

    const v1, 0xffff

    if-eq v0, v1, :cond_1b

    .line 1382
    invoke-interface {p2}, Ljava/text/CharacterIterator;->first()C

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1383
    :goto_10
    invoke-interface {p2}, Ljava/text/CharacterIterator;->next()C

    move-result v0

    move v2, v0

    .local v2, "aChar":C
    if-eq v0, v1, :cond_1b

    .line 1384
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_10

    .line 1387
    .end local v2    # "aChar":C
    :cond_1b
    return-void
.end method

.method private static final greylist-max-o copyAndFixQuotes(Ljava/lang/String;IILjava/lang/StringBuilder;)V
    .registers 9
    .param p0, "source"    # Ljava/lang/String;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "target"    # Ljava/lang/StringBuilder;

    .line 1588
    const/4 v0, 0x0

    .line 1590
    .local v0, "quoted":Z
    move v1, p1

    .local v1, "i":I
    :goto_2
    const/16 v2, 0x27

    if-ge v1, p2, :cond_2c

    .line 1591
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1592
    .local v3, "ch":C
    const/16 v4, 0x7b

    if-ne v3, v4, :cond_18

    .line 1593
    if-nez v0, :cond_14

    .line 1594
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1595
    const/4 v0, 0x1

    .line 1597
    :cond_14
    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_29

    .line 1598
    :cond_18
    if-ne v3, v2, :cond_20

    .line 1599
    const-string v2, "\'\'"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_29

    .line 1601
    :cond_20
    if-eqz v0, :cond_26

    .line 1602
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1603
    const/4 v0, 0x0

    .line 1605
    :cond_26
    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1590
    .end local v3    # "ch":C
    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2c
    nop

    .line 1608
    .end local v1    # "i":I
    if-eqz v0, :cond_32

    .line 1609
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1611
    :cond_32
    return-void
.end method

.method private static final greylist-max-o findKeyword(Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "list"    # [Ljava/lang/String;

    .line 1570
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_10

    .line 1571
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1572
    return v0

    .line 1570
    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    nop

    .line 1576
    .end local v0    # "i":I
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1577
    .local v0, "ls":Ljava/lang/String;
    if-eq v0, p0, :cond_2d

    .line 1578
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1e
    array-length v2, p1

    if-ge v1, v2, :cond_2d

    .line 1579
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 1580
    return v1

    .line 1578
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 1583
    .end local v1    # "i":I
    :cond_2d
    const/4 v1, -0x1

    return v1
.end method

.method public static varargs whitelist test-api format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4
    .param p0, "pattern"    # Ljava/lang/String;
    .param p1, "arguments"    # [Ljava/lang/Object;

    .line 861
    new-instance v0, Ljava/text/MessageFormat;

    invoke-direct {v0, p0}, Ljava/text/MessageFormat;-><init>(Ljava/lang/String;)V

    .line 862
    .local v0, "temp":Ljava/text/MessageFormat;
    invoke-virtual {v0, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private greylist-max-o makeFormat(II[Ljava/lang/StringBuilder;)V
    .registers 15
    .param p1, "position"    # I
    .param p2, "offsetNumber"    # I
    .param p3, "textSegments"    # [Ljava/lang/StringBuilder;

    .line 1449
    array-length v0, p3

    new-array v0, v0, [Ljava/lang/String;

    .line 1450
    .local v0, "segments":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    array-length v2, p3

    if-ge v1, v2, :cond_17

    .line 1451
    aget-object v2, p3, v1

    .line 1452
    .local v2, "oneseg":Ljava/lang/StringBuilder;
    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_12

    :cond_10
    const-string v3, ""

    :goto_12
    aput-object v3, v0, v1

    .line 1450
    .end local v2    # "oneseg":Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_17
    nop

    .line 1458
    .end local v1    # "i":I
    const/4 v1, 0x1

    :try_start_19
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1f
    .catch Ljava/lang/NumberFormatException; {:try_start_19 .. :try_end_1f} :catch_161

    .line 1462
    .local v2, "argumentNumber":I
    nop

    .line 1463
    if-ltz v2, :cond_14a

    .line 1468
    const/16 v3, 0x2710

    if-ge v2, v3, :cond_133

    .line 1474
    iget-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    array-length v3, v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-lt p2, v3, :cond_55

    .line 1475
    iget-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    array-length v3, v3

    mul-int/2addr v3, v4

    .line 1476
    .local v3, "newLength":I
    new-array v6, v3, [Ljava/text/Format;

    .line 1477
    .local v6, "newFormats":[Ljava/text/Format;
    new-array v7, v3, [I

    .line 1478
    .local v7, "newOffsets":[I
    new-array v8, v3, [I

    .line 1479
    .local v8, "newArgumentNumbers":[I
    iget-object v9, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    iget v10, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/2addr v10, v1

    invoke-static {v9, v5, v6, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1480
    iget-object v9, p0, Ljava/text/MessageFormat;->offsets:[I

    iget v10, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/2addr v10, v1

    invoke-static {v9, v5, v7, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1481
    iget-object v9, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    iget v10, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/2addr v10, v1

    invoke-static {v9, v5, v8, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1482
    iput-object v6, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1483
    iput-object v7, p0, Ljava/text/MessageFormat;->offsets:[I

    .line 1484
    iput-object v8, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1486
    .end local v3    # "newLength":I
    .end local v6    # "newFormats":[Ljava/text/Format;
    .end local v7    # "newOffsets":[I
    .end local v8    # "newArgumentNumbers":[I
    :cond_55
    iget v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1487
    .local v1, "oldMaxOffset":I
    iput p2, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1488
    iget-object v3, p0, Ljava/text/MessageFormat;->offsets:[I

    aget-object v5, v0, v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    aput v5, v3, p2

    .line 1489
    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aput v2, v3, p2

    .line 1492
    const/4 v3, 0x0

    .line 1493
    .local v3, "newFormat":Ljava/text/Format;
    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_12e

    .line 1494
    aget-object v5, v0, v4

    sget-object v6, Ljava/text/MessageFormat;->TYPE_KEYWORDS:[Ljava/lang/String;

    invoke-static {v5, v6}, Ljava/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 1495
    .local v5, "type":I
    const/4 v6, 0x3

    packed-switch v5, :pswitch_data_17c

    .line 1561
    iput v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1562
    new-instance v6, Ljava/lang/IllegalArgumentException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "unknown format type: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v0, v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1552
    :pswitch_97
    :try_start_97
    new-instance v4, Ljava/text/ChoiceFormat;

    aget-object v7, v0, v6

    invoke-direct {v4, v7}, Ljava/text/ChoiceFormat;-><init>(Ljava/lang/String;)V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_9e} :catch_a1

    move-object v3, v4

    .line 1557
    goto/16 :goto_12e

    .line 1553
    :catch_a1
    move-exception v4

    .line 1554
    .local v4, "e":Ljava/lang/Exception;
    iput v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1555
    new-instance v7, Ljava/lang/IllegalArgumentException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Choice Pattern incorrect: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v0, v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v7

    .line 1529
    .end local v4    # "e":Ljava/lang/Exception;
    :pswitch_bd
    aget-object v7, v0, v6

    sget-object v8, Ljava/text/MessageFormat;->DATE_TIME_MODIFIER_KEYWORDS:[Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1530
    .local v7, "mod":I
    if-ltz v7, :cond_e4

    sget-object v8, Ljava/text/MessageFormat;->DATE_TIME_MODIFIER_KEYWORDS:[Ljava/lang/String;

    array-length v8, v8

    if-ge v7, v8, :cond_e4

    .line 1531
    if-ne v5, v4, :cond_d9

    .line 1532
    sget-object v4, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    aget v4, v4, v7

    iget-object v6, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4, v6}, Ljava/text/DateFormat;->getDateInstance(ILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v3

    goto :goto_12e

    .line 1535
    :cond_d9
    sget-object v4, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    aget v4, v4, v7

    iget-object v6, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4, v6}, Ljava/text/DateFormat;->getTimeInstance(ILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v3

    goto :goto_12e

    .line 1541
    :cond_e4
    :try_start_e4
    new-instance v4, Ljava/text/SimpleDateFormat;

    aget-object v6, v0, v6

    iget-object v8, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-direct {v4, v6, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    :try_end_ed
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e4 .. :try_end_ed} :catch_ef

    move-object v3, v4

    .line 1545
    goto :goto_12e

    .line 1542
    :catch_ef
    move-exception v4

    .line 1543
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    iput v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1544
    throw v4

    .line 1502
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    .end local v7    # "mod":I
    :pswitch_f3
    aget-object v4, v0, v6

    sget-object v7, Ljava/text/MessageFormat;->NUMBER_MODIFIER_KEYWORDS:[Ljava/lang/String;

    invoke-static {v4, v7}, Ljava/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    packed-switch v4, :pswitch_data_18a

    .line 1517
    :try_start_fe
    new-instance v4, Ljava/text/DecimalFormat;

    aget-object v6, v0, v6

    iget-object v7, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 1518
    invoke-static {v7}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v7

    invoke-direct {v4, v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V
    :try_end_10b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_fe .. :try_end_10b} :catch_10d

    move-object v3, v4

    .line 1522
    goto :goto_12e

    .line 1519
    :catch_10d
    move-exception v4

    .line 1520
    .restart local v4    # "e":Ljava/lang/IllegalArgumentException;
    iput v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1521
    throw v4

    .line 1513
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :pswitch_111
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v3

    .line 1514
    goto :goto_12e

    .line 1510
    :pswitch_118
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getPercentInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v3

    .line 1511
    goto :goto_12e

    .line 1507
    :pswitch_11f
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v3

    .line 1508
    goto :goto_12e

    .line 1504
    :pswitch_126
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v3

    .line 1505
    goto :goto_12e

    .line 1499
    :pswitch_12d
    nop

    .line 1566
    .end local v5    # "type":I
    :cond_12e
    :goto_12e
    iget-object v4, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aput-object v3, v4, p2

    .line 1567
    return-void

    .line 1469
    .end local v1    # "oldMaxOffset":I
    .end local v3    # "newFormat":Ljava/text/Format;
    :cond_133
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " exceeds the ArgumentIndex implementation limit"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1464
    :cond_14a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "negative argument number: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1459
    .end local v2    # "argumentNumber":I
    :catch_161
    move-exception v2

    .line 1460
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "can\'t parse argument number: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, v0, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    nop

    :pswitch_data_17c
    .packed-switch 0x0
        :pswitch_12d
        :pswitch_f3
        :pswitch_bd
        :pswitch_bd
        :pswitch_97
    .end packed-switch

    :pswitch_data_18a
    .packed-switch 0x0
        :pswitch_126
        :pswitch_11f
        :pswitch_118
        :pswitch_111
    .end packed-switch
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 13
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1620
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readFields()Ljava/io/ObjectInputStream$GetField;

    move-result-object v0

    .line 1621
    .local v0, "fields":Ljava/io/ObjectInputStream$GetField;
    const-string v1, "argumentNumbers"

    invoke-virtual {v0, v1}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b5

    const-string v2, "offsets"

    invoke-virtual {v0, v2}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b5

    .line 1622
    const-string v3, "formats"

    invoke-virtual {v0, v3}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b5

    const-string v4, "locale"

    invoke-virtual {v0, v4}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b5

    .line 1623
    const-string v5, "pattern"

    invoke-virtual {v0, v5}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_b5

    const-string v6, "maxOffset"

    invoke-virtual {v0, v6}, Ljava/io/ObjectInputStream$GetField;->defaulted(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_b5

    .line 1627
    const/4 v7, 0x0

    invoke-virtual {v0, v4, v7}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Locale;

    iput-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 1628
    invoke-virtual {v0, v5, v7}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1629
    .local v4, "patt":Ljava/lang/String;
    const/4 v5, -0x2

    invoke-virtual {v0, v6, v5}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;I)I

    move-result v5

    .line 1630
    .local v5, "maxOff":I
    invoke-virtual {v0, v1, v7}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 1631
    .local v1, "argNums":[I
    invoke-virtual {v0, v2, v7}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 1632
    .local v2, "offs":[I
    invoke-virtual {v0, v3, v7}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/text/Format;

    invoke-virtual {v3}, [Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/text/Format;

    .line 1635
    .local v3, "fmts":[Ljava/text/Format;
    const/4 v6, 0x1

    const/4 v7, -0x1

    if-lt v5, v7, :cond_7b

    array-length v7, v1

    if-le v7, v5, :cond_7b

    array-length v7, v2

    if-le v7, v5, :cond_7b

    array-length v7, v3

    if-le v7, v5, :cond_7b

    move v7, v6

    goto :goto_7c

    :cond_7b
    const/4 v7, 0x0

    .line 1639
    .local v7, "isValid":Z
    :goto_7c
    if-eqz v7, :cond_a0

    .line 1640
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, v6

    .line 1641
    .local v8, "lastOffset":I
    move v6, v5

    .local v6, "i":I
    :goto_84
    if-ltz v6, :cond_a0

    .line 1642
    aget v9, v1, v6

    if-ltz v9, :cond_98

    aget v9, v1, v6

    const/16 v10, 0x2710

    if-ge v9, v10, :cond_98

    aget v9, v2, v6

    if-ltz v9, :cond_98

    aget v9, v2, v6

    if-le v9, v8, :cond_99

    :cond_98
    goto :goto_9e

    .line 1647
    :cond_99
    aget v8, v2, v6

    .line 1641
    add-int/lit8 v6, v6, -0x1

    goto :goto_84

    .line 1644
    :goto_9e
    const/4 v7, 0x0

    .line 1645
    nop

    .line 1652
    .end local v6    # "i":I
    .end local v8    # "lastOffset":I
    :cond_a0
    if-eqz v7, :cond_ad

    .line 1655
    iput v5, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 1656
    iput-object v4, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    .line 1657
    iput-object v2, p0, Ljava/text/MessageFormat;->offsets:[I

    .line 1658
    iput-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1659
    iput-object v1, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1660
    return-void

    .line 1653
    :cond_ad
    new-instance v6, Ljava/io/InvalidObjectException;

    const-string v8, "Stream has invalid data"

    invoke-direct {v6, v8}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1624
    .end local v1    # "argNums":[I
    .end local v2    # "offs":[I
    .end local v3    # "fmts":[Ljava/text/Format;
    .end local v4    # "patt":Ljava/lang/String;
    .end local v5    # "maxOff":I
    .end local v7    # "isValid":Z
    :cond_b5
    new-instance v1, Ljava/io/InvalidObjectException;

    const-string v2, "Stream has missing data"

    invoke-direct {v1, v2}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private whitelist readObjectNoData()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    .line 1667
    new-instance v0, Ljava/io/InvalidObjectException;

    const-string v1, "Deserialized MessageFormat objects need data"

    invoke-direct {v0, v1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o subformat([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;
    .registers 15
    .param p1, "arguments"    # [Ljava/lang/Object;
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "fp"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            "Ljava/util/List<",
            "Ljava/text/AttributedCharacterIterator;",
            ">;)",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 1270
    .local p4, "characterIterators":Ljava/util/List;, "Ljava/util/List<Ljava/text/AttributedCharacterIterator;>;"
    const/4 v0, 0x0

    .line 1271
    .local v0, "lastOffset":I
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    .line 1272
    .local v1, "last":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    iget v3, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v2, v3, :cond_10e

    .line 1273
    iget-object v3, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    iget-object v4, p0, Ljava/text/MessageFormat;->offsets:[I

    aget v4, v4, v2

    invoke-virtual {p2, v3, v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuffer;

    .line 1274
    iget-object v3, p0, Ljava/text/MessageFormat;->offsets:[I

    aget v0, v3, v2

    .line 1275
    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v3, v3, v2

    .line 1276
    .local v3, "argumentNumber":I
    const/16 v4, 0x7b

    if-eqz p1, :cond_22

    array-length v5, p1

    if-lt v3, v5, :cond_24

    :cond_22
    goto/16 :goto_fe

    .line 1285
    :cond_24
    aget-object v5, p1, v3

    .line 1286
    .local v5, "obj":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 1287
    .local v6, "arg":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1288
    .local v7, "subFormatter":Ljava/text/Format;
    if-nez v5, :cond_2d

    .line 1289
    const-string v6, "null"

    goto :goto_7b

    .line 1290
    :cond_2d
    iget-object v8, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v8, v8, v2

    if-eqz v8, :cond_54

    .line 1291
    iget-object v8, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v7, v8, v2

    .line 1292
    instance-of v8, v7, Ljava/text/ChoiceFormat;

    if-eqz v8, :cond_7b

    .line 1293
    iget-object v8, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v8, v8, v2

    invoke-virtual {v8, v5}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1294
    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_7b

    .line 1295
    new-instance v4, Ljava/text/MessageFormat;

    iget-object v8, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-direct {v4, v6, v8}, Ljava/text/MessageFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v7, v4

    .line 1296
    move-object v5, p1

    .line 1297
    const/4 v6, 0x0

    goto :goto_7b

    .line 1300
    :cond_54
    instance-of v4, v5, Ljava/lang/Number;

    if-eqz v4, :cond_5f

    .line 1302
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v7

    goto :goto_7b

    .line 1303
    :cond_5f
    instance-of v4, v5, Ljava/util/Date;

    if-eqz v4, :cond_6b

    .line 1305
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    const/4 v8, 0x3

    invoke-static {v8, v8, v4}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v7

    goto :goto_7b

    .line 1307
    :cond_6b
    instance-of v4, v5, Ljava/lang/String;

    if-eqz v4, :cond_73

    .line 1308
    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    goto :goto_7b

    .line 1311
    :cond_73
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1312
    if-nez v6, :cond_7b

    const-string v6, "null"

    .line 1319
    :cond_7b
    :goto_7b
    if-eqz p4, :cond_d2

    .line 1322
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-eq v1, v4, :cond_93

    .line 1323
    nop

    .line 1325
    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 1324
    invoke-virtual {p0, v4}, Ljava/text/Format;->createAttributedCharacterIterator(Ljava/lang/String;)Ljava/text/AttributedCharacterIterator;

    move-result-object v4

    .line 1323
    invoke-interface {p4, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1326
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    .line 1328
    :cond_93
    if-eqz v7, :cond_b5

    .line 1329
    nop

    .line 1330
    invoke-virtual {v7, v5}, Ljava/text/Format;->formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;

    move-result-object v4

    .line 1332
    .local v4, "subIterator":Ljava/text/AttributedCharacterIterator;
    invoke-direct {p0, p2, v4}, Ljava/text/MessageFormat;->append(Ljava/lang/StringBuffer;Ljava/text/CharacterIterator;)V

    .line 1333
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    if-eq v1, v8, :cond_b4

    .line 1334
    sget-object v8, Ljava/text/MessageFormat$Field;->ARGUMENT:Ljava/text/MessageFormat$Field;

    .line 1337
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1335
    invoke-virtual {p0, v4, v8, v9}, Ljava/text/Format;->createAttributedCharacterIterator(Ljava/text/AttributedCharacterIterator;Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;

    move-result-object v8

    .line 1334
    invoke-interface {p4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1338
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    .line 1340
    :cond_b4
    const/4 v6, 0x0

    .line 1342
    .end local v4    # "subIterator":Ljava/text/AttributedCharacterIterator;
    :cond_b5
    if-eqz v6, :cond_10a

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10a

    .line 1343
    invoke-virtual {p2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1344
    sget-object v4, Ljava/text/MessageFormat$Field;->ARGUMENT:Ljava/text/MessageFormat$Field;

    .line 1347
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 1345
    invoke-virtual {p0, v6, v4, v8}, Ljava/text/Format;->createAttributedCharacterIterator(Ljava/lang/String;Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;

    move-result-object v4

    .line 1344
    invoke-interface {p4, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1348
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    goto :goto_10a

    .line 1352
    :cond_d2
    if-eqz v7, :cond_d8

    .line 1353
    invoke-virtual {v7, v5}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1355
    :cond_d8
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    .line 1356
    invoke-virtual {p2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1357
    if-nez v2, :cond_f9

    if-eqz p3, :cond_f9

    sget-object v4, Ljava/text/MessageFormat$Field;->ARGUMENT:Ljava/text/MessageFormat$Field;

    .line 1358
    invoke-virtual {p3}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v8

    .line 1357
    invoke-virtual {v4, v8}, Ljava/text/AttributedCharacterIterator$Attribute;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f9

    .line 1359
    invoke-virtual {p3, v1}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1360
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    invoke-virtual {p3, v4}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 1362
    :cond_f9
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    goto :goto_10a

    .line 1277
    .end local v5    # "obj":Ljava/lang/Object;
    .end local v6    # "arg":Ljava/lang/String;
    .end local v7    # "subFormatter":Ljava/text/Format;
    :goto_fe
    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const/16 v4, 0x7d

    invoke-virtual {p2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1278
    nop

    .line 1272
    .end local v3    # "argumentNumber":I
    :cond_10a
    :goto_10a
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    :cond_10e
    nop

    .line 1366
    .end local v2    # "i":I
    iget-object v2, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    iget-object v3, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p2, v2, v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuffer;

    .line 1367
    if-eqz p4, :cond_12e

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-eq v1, v2, :cond_12e

    .line 1368
    nop

    .line 1369
    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 1368
    invoke-virtual {p0, v2}, Ljava/text/Format;->createAttributedCharacterIterator(Ljava/lang/String;)Ljava/text/AttributedCharacterIterator;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1371
    :cond_12e
    return-object p2
.end method


# virtual methods
.method public whitelist test-api applyPattern(Ljava/lang/String;)V
    .registers 15
    .param p1, "pattern"    # Ljava/lang/String;

    .line 441
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/StringBuilder;

    .line 444
    .local v0, "segments":[Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 446
    const/4 v1, 0x0

    .line 447
    .local v1, "part":I
    const/4 v3, 0x0

    .line 448
    .local v3, "formatNumber":I
    const/4 v4, 0x0

    .line 449
    .local v4, "inQuote":Z
    const/4 v5, 0x0

    .line 450
    .local v5, "braceStack":I
    const/4 v6, -0x1

    iput v6, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 451
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_bf

    .line 452
    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 453
    .local v8, "ch":C
    const/16 v9, 0x27

    const/4 v10, 0x1

    if-nez v1, :cond_5f

    .line 454
    if-ne v8, v9, :cond_46

    .line 455
    add-int/lit8 v11, v7, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v12

    nop

    if-ge v11, v12, :cond_3e

    add-int/lit8 v11, v7, 0x1

    .line 456
    invoke-virtual {p1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-ne v11, v9, :cond_3e

    .line 457
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 458
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_bc

    .line 460
    :cond_3e
    if-nez v4, :cond_42

    move v9, v10

    goto :goto_43

    :cond_42
    move v9, v2

    :goto_43
    move v4, v9

    .end local v4    # "inQuote":Z
    .local v9, "inQuote":Z
    goto/16 :goto_bc

    .line 462
    .end local v9    # "inQuote":Z
    .restart local v4    # "inQuote":Z
    :cond_46
    const/16 v9, 0x7b

    if-ne v8, v9, :cond_59

    if-nez v4, :cond_59

    .line 463
    const/4 v1, 0x1

    .line 464
    aget-object v9, v0, v10

    if-nez v9, :cond_bc

    .line 465
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aput-object v9, v0, v10

    goto :goto_bc

    .line 468
    :cond_59
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_bc

    .line 471
    :cond_5f
    if-eqz v4, :cond_6a

    .line 472
    aget-object v11, v0, v1

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 473
    if-ne v8, v9, :cond_bc

    .line 474
    const/4 v4, 0x0

    goto :goto_bc

    .line 477
    :cond_6a
    const/4 v9, 0x3

    const/4 v11, 0x2

    sparse-switch v8, :sswitch_data_d8

    goto :goto_a7

    .line 492
    :sswitch_70
    if-nez v5, :cond_80

    .line 493
    const/4 v1, 0x0

    .line 494
    invoke-direct {p0, v7, v3, v0}, Ljava/text/MessageFormat;->makeFormat(II[Ljava/lang/StringBuilder;)V

    .line 495
    add-int/lit8 v3, v3, 0x1

    .line 497
    const/4 v12, 0x0

    aput-object v12, v0, v10

    .line 498
    aput-object v12, v0, v11

    .line 499
    aput-object v12, v0, v9

    goto :goto_bc

    .line 501
    :cond_80
    add-int/lit8 v5, v5, -0x1

    .line 502
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 504
    goto :goto_bc

    .line 488
    :sswitch_88
    add-int/lit8 v5, v5, 0x1

    .line 489
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 490
    goto :goto_bc

    .line 479
    :sswitch_90
    if-ge v1, v9, :cond_a0

    .line 480
    add-int/lit8 v1, v1, 0x1

    aget-object v9, v0, v1

    if-nez v9, :cond_bc

    .line 481
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aput-object v9, v0, v1

    goto :goto_bc

    .line 484
    :cond_a0
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 486
    goto :goto_bc

    .line 512
    :sswitch_a6
    const/4 v4, 0x1

    .line 515
    :goto_a7
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_bc

    .line 507
    :sswitch_ad
    if-ne v1, v11, :cond_b7

    aget-object v9, v0, v11

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_bc

    .line 508
    :cond_b7
    aget-object v9, v0, v1

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 451
    .end local v8    # "ch":C
    :cond_bc
    :goto_bc
    add-int/2addr v7, v10

    goto/16 :goto_13

    :cond_bf
    nop

    .line 521
    .end local v7    # "i":I
    if-nez v5, :cond_c4

    if-nez v1, :cond_c5

    :cond_c4
    goto :goto_cf

    .line 522
    :cond_c5
    iput v6, p0, Ljava/text/MessageFormat;->maxOffset:I

    .line 523
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v6, "Unmatched braces in the pattern."

    invoke-direct {v2, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 525
    :goto_cf
    aget-object v2, v0, v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    .line 526
    return-void

    :sswitch_data_d8
    .sparse-switch
        0x20 -> :sswitch_ad
        0x27 -> :sswitch_a6
        0x2c -> :sswitch_90
        0x7b -> :sswitch_88
        0x7d -> :sswitch_70
    .end sparse-switch
.end method

.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 5

    .line 1109
    invoke-super {p0}, Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/MessageFormat;

    .line 1112
    .local v0, "other":Ljava/text/MessageFormat;
    iget-object v1, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    invoke-virtual {v1}, [Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/text/Format;

    iput-object v1, v0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1113
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_11
    iget-object v2, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    array-length v2, v2

    if-ge v1, v2, :cond_2d

    .line 1114
    iget-object v2, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2a

    .line 1115
    iget-object v2, v0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    iget-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/text/Format;

    aput-object v3, v2, v1

    .line 1113
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_2d
    nop

    .line 1118
    .end local v1    # "i":I
    iget-object v1, p0, Ljava/text/MessageFormat;->offsets:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Ljava/text/MessageFormat;->offsets:[I

    .line 1119
    iget-object v1, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1121
    return-object v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1128
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 1129
    return v0

    .line 1130
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    :cond_11
    goto :goto_61

    .line 1132
    :cond_12
    move-object v2, p1

    check-cast v2, Ljava/text/MessageFormat;

    .line 1133
    .local v2, "other":Ljava/text/MessageFormat;
    iget v3, p0, Ljava/text/MessageFormat;->maxOffset:I

    iget v4, v2, Ljava/text/MessageFormat;->maxOffset:I

    nop

    if-ne v3, v4, :cond_5f

    iget-object v3, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    iget-object v4, v2, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    .line 1134
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    nop

    if-eqz v3, :cond_5f

    iget-object v3, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    nop

    if-eqz v3, :cond_36

    iget-object v3, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    iget-object v4, v2, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 1135
    invoke-virtual {v3, v4}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3e

    :cond_36
    iget-object v3, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    if-nez v3, :cond_5f

    iget-object v3, v2, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    if-nez v3, :cond_5f

    :cond_3e
    iget-object v3, p0, Ljava/text/MessageFormat;->offsets:[I

    iget-object v4, v2, Ljava/text/MessageFormat;->offsets:[I

    .line 1137
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    nop

    if-eqz v3, :cond_5f

    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    iget-object v4, v2, Ljava/text/MessageFormat;->argumentNumbers:[I

    .line 1138
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    nop

    if-eqz v3, :cond_5f

    iget-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    iget-object v4, v2, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    .line 1139
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5f

    goto :goto_60

    :cond_5f
    move v0, v1

    .line 1133
    :goto_60
    return v0

    .line 1131
    .end local v2    # "other":Ljava/text/MessageFormat;
    :goto_61
    return v1
.end method

.method public final whitelist test-api format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 6
    .param p1, "arguments"    # Ljava/lang/Object;
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;

    .line 887
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p2, p3, v1}, Ljava/text/MessageFormat;->subformat([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api format([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 5
    .param p1, "arguments"    # [Ljava/lang/Object;
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;

    .line 841
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ljava/text/MessageFormat;->subformat([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .registers 6
    .param p1, "arguments"    # Ljava/lang/Object;

    .line 926
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 927
    .local v0, "result":Ljava/lang/StringBuffer;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 929
    .local v1, "iterators":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/text/AttributedCharacterIterator;>;"
    if-eqz p1, :cond_32

    .line 933
    move-object v2, p1

    check-cast v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v3, v1}, Ljava/text/MessageFormat;->subformat([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;Ljava/util/List;)Ljava/lang/StringBuffer;

    .line 934
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_20

    .line 935
    const-string v2, ""

    invoke-virtual {p0, v2}, Ljava/text/Format;->createAttributedCharacterIterator(Ljava/lang/String;)Ljava/text/AttributedCharacterIterator;

    move-result-object v2

    return-object v2

    .line 937
    :cond_20
    nop

    .line 939
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/text/AttributedCharacterIterator;

    .line 938
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/text/AttributedCharacterIterator;

    .line 937
    invoke-virtual {p0, v2}, Ljava/text/Format;->createAttributedCharacterIterator([Ljava/text/AttributedCharacterIterator;)Ljava/text/AttributedCharacterIterator;

    move-result-object v2

    return-object v2

    .line 930
    :cond_32
    new-instance v2, Ljava/lang/NullPointerException;

    const-string v3, "formatToCharacterIterator must be passed non-null object"

    invoke-direct {v2, v3}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public whitelist test-api getFormats()[Ljava/text/Format;
    .registers 5

    .line 764
    iget v0, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/text/Format;

    .line 765
    .local v0, "resultArray":[Ljava/text/Format;
    iget-object v1, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    iget v2, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 766
    return-object v0
.end method

.method public whitelist test-api getFormatsByArgumentIndex()[Ljava/text/Format;
    .registers 6

    .line 734
    const/4 v0, -0x1

    .line 735
    .local v0, "maximumArgumentNumber":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget v2, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v1, v2, :cond_13

    .line 736
    iget-object v2, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v2, v2, v1

    if-le v2, v0, :cond_10

    .line 737
    iget-object v2, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v0, v2, v1

    .line 735
    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    nop

    .line 740
    .end local v1    # "i":I
    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Ljava/text/Format;

    .line 741
    .local v1, "resultArray":[Ljava/text/Format;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    iget v3, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v2, v3, :cond_2a

    .line 742
    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v3, v3, v2

    iget-object v4, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v4, v4, v2

    aput-object v4, v1, v3

    .line 741
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_2a
    nop

    .line 744
    .end local v2    # "i":I
    return-object v1
.end method

.method public whitelist test-api getLocale()Ljava/util/Locale;
    .registers 2

    .line 423
    iget-object v0, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 1146
    iget-object v0, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public whitelist test-api parse(Ljava/lang/String;)[Ljava/lang/Object;
    .registers 7
    .param p1, "source"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1067
    new-instance v0, Ljava/text/ParsePosition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1068
    .local v0, "pos":Ljava/text/ParsePosition;
    invoke-virtual {p0, p1, v0}, Ljava/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object v1

    .line 1069
    .local v1, "result":[Ljava/lang/Object;
    iget v2, v0, Ljava/text/ParsePosition;->index:I

    if-eqz v2, :cond_f

    .line 1072
    return-object v1

    .line 1070
    :cond_f
    new-instance v2, Ljava/text/ParseException;

    const-string v3, "MessageFormat parse error!"

    iget v4, v0, Ljava/text/ParsePosition;->errorIndex:I

    invoke-direct {v2, v3, v4}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public whitelist test-api parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;
    .registers 15
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;

    .line 976
    const/4 v0, 0x0

    if-nez p1, :cond_6

    .line 977
    new-array v0, v0, [Ljava/lang/Object;

    .line 978
    .local v0, "empty":[Ljava/lang/Object;
    return-object v0

    .line 981
    .end local v0    # "empty":[Ljava/lang/Object;
    :cond_6
    const/4 v1, -0x1

    .line 982
    .local v1, "maximumArgumentNumber":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    iget v3, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v2, v3, :cond_19

    .line 983
    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v3, v3, v2

    if-le v3, v1, :cond_16

    .line 984
    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v1, v3, v2

    .line 982
    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_19
    nop

    .line 989
    .end local v2    # "i":I
    add-int/lit8 v2, v1, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 991
    .local v2, "resultArray":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 992
    .local v3, "patternOffset":I
    iget v4, p2, Ljava/text/ParsePosition;->index:I

    .line 993
    .local v4, "sourceOffset":I
    new-instance v5, Ljava/text/ParsePosition;

    invoke-direct {v5, v0}, Ljava/text/ParsePosition;-><init>(I)V

    .line 994
    .local v5, "tempStatus":Ljava/text/ParsePosition;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_27
    iget v6, p0, Ljava/text/MessageFormat;->maxOffset:I

    const/4 v7, 0x0

    if-gt v0, v6, :cond_bc

    .line 996
    iget-object v6, p0, Ljava/text/MessageFormat;->offsets:[I

    aget v6, v6, v0

    sub-int/2addr v6, v3

    .line 997
    .local v6, "len":I
    if-eqz v6, :cond_3b

    iget-object v8, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v8, v3, p1, v4, v6}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v8

    if-eqz v8, :cond_3c

    :cond_3b
    goto :goto_3f

    .line 1002
    :cond_3c
    iput v4, p2, Ljava/text/ParsePosition;->errorIndex:I

    .line 1003
    return-object v7

    .line 999
    :goto_3f
    add-int/2addr v4, v6

    .line 1000
    add-int/2addr v3, v6

    .line 1007
    iget-object v8, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v8, v8, v0

    if-nez v8, :cond_9f

    .line 1011
    iget v8, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-eq v0, v8, :cond_52

    iget-object v8, p0, Ljava/text/MessageFormat;->offsets:[I

    add-int/lit8 v9, v0, 0x1

    aget v8, v8, v9

    goto :goto_58

    :cond_52
    iget-object v8, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    .line 1014
    .local v8, "tempLength":I
    :goto_58
    if-lt v3, v8, :cond_5f

    .line 1015
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    .local v9, "next":I
    goto :goto_69

    .line 1017
    .end local v9    # "next":I
    :cond_5f
    iget-object v9, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v9, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v9

    .line 1021
    .restart local v9    # "next":I
    :goto_69
    if-gez v9, :cond_6e

    .line 1022
    iput v4, p2, Ljava/text/ParsePosition;->errorIndex:I

    .line 1023
    return-object v7

    .line 1025
    :cond_6e
    invoke-virtual {p1, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 1026
    .local v7, "strValue":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "{"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v11, v11, v0

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "}"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9c

    .line 1027
    iget-object v10, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v10, v10, v0

    .line 1028
    invoke-virtual {p1, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v2, v10

    .line 1029
    :cond_9c
    nop

    .line 1031
    .end local v4    # "sourceOffset":I
    .end local v7    # "strValue":Ljava/lang/String;
    .end local v8    # "tempLength":I
    .local v9, "sourceOffset":I
    move v4, v9

    goto :goto_b8

    .line 1032
    .end local v9    # "sourceOffset":I
    .restart local v4    # "sourceOffset":I
    :cond_9f
    iput v4, v5, Ljava/text/ParsePosition;->index:I

    .line 1033
    iget-object v8, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v8, v8, v0

    iget-object v9, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v9, v9, v0

    .line 1034
    invoke-virtual {v9, p1, v5}, Ljava/text/Format;->parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v2, v8

    .line 1035
    iget v8, v5, Ljava/text/ParsePosition;->index:I

    if-ne v8, v4, :cond_b6

    .line 1036
    iput v4, p2, Ljava/text/ParsePosition;->errorIndex:I

    .line 1037
    return-object v7

    .line 1039
    :cond_b6
    iget v4, v5, Ljava/text/ParsePosition;->index:I

    .line 994
    .end local v6    # "len":I
    :goto_b8
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_27

    :cond_bc
    nop

    .line 1042
    .end local v0    # "i":I
    iget-object v0, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    .line 1043
    .local v0, "len":I
    if-eqz v0, :cond_ce

    iget-object v6, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v6, v3, p1, v4, v0}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v6

    if-eqz v6, :cond_cf

    :cond_ce
    goto :goto_d2

    .line 1047
    :cond_cf
    iput v4, p2, Ljava/text/ParsePosition;->errorIndex:I

    .line 1048
    return-object v7

    .line 1045
    :goto_d2
    add-int v6, v4, v0

    iput v6, p2, Ljava/text/ParsePosition;->index:I

    .line 1050
    return-object v2
.end method

.method public whitelist test-api parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;
    .registers 4
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;

    .line 1100
    invoke-virtual {p0, p1, p2}, Ljava/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api setFormat(ILjava/text/Format;)V
    .registers 4
    .param p1, "formatElementIndex"    # I
    .param p2, "newFormat"    # Ljava/text/Format;

    .line 707
    iget v0, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt p1, v0, :cond_9

    .line 710
    iget-object v0, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aput-object p2, v0, p1

    .line 711
    return-void

    .line 708
    :cond_9
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public whitelist test-api setFormatByArgumentIndex(ILjava/text/Format;)V
    .registers 5
    .param p1, "argumentIndex"    # I
    .param p2, "newFormat"    # Ljava/text/Format;

    .line 682
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_1
    iget v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v0, v1, :cond_12

    .line 683
    iget-object v1, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_f

    .line 684
    iget-object v1, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aput-object p2, v1, v0

    .line 682
    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    nop

    .line 687
    .end local v0    # "j":I
    return-void
.end method

.method public whitelist test-api setFormats([Ljava/text/Format;)V
    .registers 6
    .param p1, "newFormats"    # [Ljava/text/Format;

    .line 654
    array-length v0, p1

    .line 655
    .local v0, "runsToCopy":I
    iget v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/lit8 v1, v1, 0x1

    if-le v0, v1, :cond_b

    .line 656
    iget v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    add-int/lit8 v0, v1, 0x1

    .line 658
    :cond_b
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    if-ge v1, v0, :cond_17

    .line 659
    iget-object v2, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v3, p1, v1

    aput-object v3, v2, v1

    .line 658
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_17
    nop

    .line 661
    .end local v1    # "i":I
    return-void
.end method

.method public whitelist test-api setFormatsByArgumentIndex([Ljava/text/Format;)V
    .registers 6
    .param p1, "newFormats"    # [Ljava/text/Format;

    .line 623
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v0, v1, :cond_15

    .line 624
    iget-object v1, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v1, v1, v0

    .line 625
    .local v1, "j":I
    array-length v2, p1

    if-ge v1, v2, :cond_12

    .line 626
    iget-object v2, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v3, p1, v1

    aput-object v3, v2, v0

    .line 623
    .end local v1    # "j":I
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    nop

    .line 629
    .end local v0    # "i":I
    return-void
.end method

.method public whitelist test-api setLocale(Ljava/util/Locale;)V
    .registers 2
    .param p1, "locale"    # Ljava/util/Locale;

    .line 414
    iput-object p1, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    .line 415
    return-void
.end method

.method public whitelist test-api toPattern()Ljava/lang/String;
    .registers 9

    .line 538
    const/4 v0, 0x0

    .line 539
    .local v0, "lastOffset":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 540
    .local v1, "result":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_7
    iget v3, p0, Ljava/text/MessageFormat;->maxOffset:I

    if-gt v2, v3, :cond_10f

    .line 541
    iget-object v3, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    iget-object v4, p0, Ljava/text/MessageFormat;->offsets:[I

    aget v4, v4, v2

    invoke-static {v3, v0, v4, v1}, Ljava/text/MessageFormat;->copyAndFixQuotes(Ljava/lang/String;IILjava/lang/StringBuilder;)V

    .line 542
    iget-object v3, p0, Ljava/text/MessageFormat;->offsets:[I

    aget v0, v3, v2

    .line 543
    const/16 v3, 0x7b

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ljava/text/MessageFormat;->argumentNumbers:[I

    aget v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 544
    iget-object v3, p0, Ljava/text/MessageFormat;->formats:[Ljava/text/Format;

    aget-object v3, v3, v2

    .line 545
    .local v3, "fmt":Ljava/text/Format;
    if-nez v3, :cond_2c

    goto/16 :goto_106

    .line 547
    :cond_2c
    instance-of v4, v3, Ljava/text/NumberFormat;

    if-eqz v4, :cond_a5

    .line 548
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 549
    const-string v4, ",number"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_106

    .line 550
    :cond_43
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_56

    .line 551
    const-string v4, ",number,currency"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_106

    .line 552
    :cond_56
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getPercentInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 553
    const-string v4, ",number,percent"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_106

    .line 554
    :cond_69
    iget-object v4, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v4}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7c

    .line 555
    const-string v4, ",number,integer"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_106

    .line 557
    :cond_7c
    instance-of v4, v3, Ljava/text/DecimalFormat;

    if-eqz v4, :cond_91

    .line 558
    const-string v4, ",number,"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v4, v3

    check-cast v4, Ljava/text/DecimalFormat;

    invoke-virtual {v4}, Ljava/text/DecimalFormat;->toPattern()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_106

    .line 559
    :cond_91
    instance-of v4, v3, Ljava/text/ChoiceFormat;

    if-eqz v4, :cond_106

    .line 560
    const-string v4, ",choice,"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v4, v3

    check-cast v4, Ljava/text/ChoiceFormat;

    invoke-virtual {v4}, Ljava/text/ChoiceFormat;->toPattern()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_106

    .line 565
    :cond_a5
    instance-of v4, v3, Ljava/text/DateFormat;

    if-eqz v4, :cond_106

    .line 567
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_aa
    sget-object v5, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    array-length v5, v5

    if-ge v4, v5, :cond_df

    .line 568
    sget-object v5, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    aget v5, v5, v4

    iget-object v6, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/text/DateFormat;->getDateInstance(ILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v5

    .line 570
    .local v5, "df":Ljava/text/DateFormat;
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c5

    .line 571
    const-string v6, ",date"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    goto :goto_df

    .line 574
    :cond_c5
    sget-object v6, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    aget v6, v6, v4

    iget-object v7, p0, Ljava/text/MessageFormat;->locale:Ljava/util/Locale;

    invoke-static {v6, v7}, Ljava/text/DateFormat;->getTimeInstance(ILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v5

    .line 576
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_db

    .line 577
    const-string v6, ",time"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 578
    goto :goto_df

    .line 576
    :cond_db
    nop

    .line 567
    .end local v5    # "df":Ljava/text/DateFormat;
    add-int/lit8 v4, v4, 0x1

    goto :goto_aa

    .line 581
    :cond_df
    :goto_df
    sget-object v5, Ljava/text/MessageFormat;->DATE_TIME_MODIFIERS:[I

    array-length v5, v5

    if-lt v4, v5, :cond_f8

    .line 582
    instance-of v5, v3, Ljava/text/SimpleDateFormat;

    if-eqz v5, :cond_106

    .line 583
    const-string v5, ",date,"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v5, v3

    check-cast v5, Ljava/text/SimpleDateFormat;

    invoke-virtual {v5}, Ljava/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_106

    .line 587
    :cond_f8
    if-eqz v4, :cond_106

    .line 588
    const/16 v5, 0x2c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/text/MessageFormat;->DATE_TIME_MODIFIER_KEYWORDS:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    .end local v4    # "index":I
    :cond_106
    :goto_106
    const/16 v4, 0x7d

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 540
    .end local v3    # "fmt":Ljava/text/Format;
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    :cond_10f
    nop

    .line 595
    .end local v2    # "i":I
    iget-object v2, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    iget-object v3, p0, Ljava/text/MessageFormat;->pattern:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v0, v3, v1}, Ljava/text/MessageFormat;->copyAndFixQuotes(Ljava/lang/String;IILjava/lang/StringBuilder;)V

    .line 596
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
