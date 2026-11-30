.class final Landroid/icu/impl/CaseMapImpl$GreekUpper;
.super Ljava/lang/Object;
.source "CaseMapImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/impl/CaseMapImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GreekUpper"
.end annotation


# static fields
.field private static final blacklist AFTER_CASED:I = 0x1

.field private static final blacklist AFTER_VOWEL_WITH_COMBINING_ACCENT:I = 0x2

.field private static final blacklist AFTER_VOWEL_WITH_PRECOMPOSED_ACCENT:I = 0x4

.field private static final blacklist HAS_ACCENT:I = 0x4000

.field private static final blacklist HAS_COMBINING_DIALYTIKA:I = 0x10000

.field private static final blacklist HAS_DIALYTIKA:I = 0x8000

.field private static final blacklist HAS_EITHER_DIALYTIKA:I = 0x18000

.field private static final blacklist HAS_OTHER_GREEK_DIACRITIC:I = 0x20000

.field private static final blacklist HAS_VOWEL:I = 0x1000

.field private static final blacklist HAS_VOWEL_AND_ACCENT:I = 0x5000

.field private static final blacklist HAS_VOWEL_AND_ACCENT_AND_DIALYTIKA:I = 0xd000

.field private static final blacklist HAS_YPOGEGRAMMENI:I = 0x2000

.field private static final blacklist UPPER_MASK:I = 0x3ff

.field private static final blacklist data0370:[C

.field private static final blacklist data1F00:[C

.field private static final blacklist data2126:C = '\u13a9'


# direct methods
.method static bridge synthetic blacklist -$$Nest$smtoUpper(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/icu/impl/CaseMapImpl$GreekUpper;->toUpper(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 920
    const/16 v0, 0x90

    new-array v0, v0, [C

    fill-array-data v0, :array_14

    sput-object v0, Landroid/icu/impl/CaseMapImpl$GreekUpper;->data0370:[C

    .line 1068
    const/16 v0, 0x100

    new-array v0, v0, [C

    fill-array-data v0, :array_a8

    sput-object v0, Landroid/icu/impl/CaseMapImpl$GreekUpper;->data1F00:[C

    return-void

    nop

    :array_14
    .array-data 2
        0x370s
        0x370s
        0x372s
        0x372s
        0x0s
        0x0s
        0x376s
        0x376s
        0x0s
        0x0s
        0x37as
        0x3fds
        0x3fes
        0x3ffs
        0x0s
        0x37fs
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x5391s
        0x0s
        0x5395s
        0x5397s
        0x5399s
        0x0s
        0x539fs
        0x0s
        0x53a5s
        0x53a9s
        -0x2c67s
        0x1391s
        0x392s
        0x393s
        0x394s
        0x1395s
        0x396s
        0x1397s
        0x398s
        0x1399s
        0x39as
        0x39bs
        0x39cs
        0x39ds
        0x39es
        0x139fs
        0x3a0s
        0x3a1s
        0x0s
        0x3a3s
        0x3a4s
        0x13a5s
        0x3a6s
        0x3a7s
        0x3a8s
        0x13a9s
        -0x6c67s
        -0x6c5bs
        0x5391s
        0x5395s
        0x5397s
        0x5399s
        -0x2c5bs
        0x1391s
        0x392s
        0x393s
        0x394s
        0x1395s
        0x396s
        0x1397s
        0x398s
        0x1399s
        0x39as
        0x39bs
        0x39cs
        0x39ds
        0x39es
        0x139fs
        0x3a0s
        0x3a1s
        0x3a3s
        0x3a3s
        0x3a4s
        0x13a5s
        0x3a6s
        0x3a7s
        0x3a8s
        0x13a9s
        -0x6c67s
        -0x6c5bs
        0x539fs
        0x53a5s
        0x53a9s
        0x3cfs
        0x392s
        0x398s
        0x3d2s
        0x43d2s
        -0x7c2es
        0x3a6s
        0x3a0s
        0x3cfs
        0x3d8s
        0x3d8s
        0x3das
        0x3das
        0x3dcs
        0x3dcs
        0x3des
        0x3des
        0x3e0s
        0x3e0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x39as
        0x3a1s
        0x3f9s
        0x37fs
        0x3f4s
        0x1395s
        0x0s
        0x3f7s
        0x3f7s
        0x3f9s
        0x3fas
        0x3fas
        0x3fcs
        0x3fds
        0x3fes
        0x3ffs
    .end array-data

    :array_a8
    .array-data 2
        0x1391s
        0x1391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x1391s
        0x1391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x5391s
        0x1395s
        0x1395s
        0x5395s
        0x5395s
        0x5395s
        0x5395s
        0x0s
        0x0s
        0x1395s
        0x1395s
        0x5395s
        0x5395s
        0x5395s
        0x5395s
        0x0s
        0x0s
        0x1397s
        0x1397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x1397s
        0x1397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x5397s
        0x1399s
        0x1399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x1399s
        0x1399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x5399s
        0x139fs
        0x139fs
        0x539fs
        0x539fs
        0x539fs
        0x539fs
        0x0s
        0x0s
        0x139fs
        0x139fs
        0x539fs
        0x539fs
        0x539fs
        0x539fs
        0x0s
        0x0s
        0x13a5s
        0x13a5s
        0x53a5s
        0x53a5s
        0x53a5s
        0x53a5s
        0x53a5s
        0x53a5s
        0x0s
        0x13a5s
        0x0s
        0x53a5s
        0x0s
        0x53a5s
        0x0s
        0x53a5s
        0x13a9s
        0x13a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x13a9s
        0x13a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x53a9s
        0x5391s
        0x5391s
        0x5395s
        0x5395s
        0x5397s
        0x5397s
        0x5399s
        0x5399s
        0x539fs
        0x539fs
        0x53a5s
        0x53a5s
        0x53a9s
        0x53a9s
        0x0s
        0x0s
        0x3391s
        0x3391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x3391s
        0x3391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x7391s
        0x3397s
        0x3397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x3397s
        0x3397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x7397s
        0x33a9s
        0x33a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x33a9s
        0x33a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x73a9s
        0x1391s
        0x1391s
        0x7391s
        0x3391s
        0x7391s
        0x0s
        0x5391s
        0x7391s
        0x1391s
        0x1391s
        0x5391s
        0x5391s
        0x3391s
        0x0s
        0x1399s
        0x0s
        0x0s
        0x0s
        0x7397s
        0x3397s
        0x7397s
        0x0s
        0x5397s
        0x7397s
        0x5395s
        0x5395s
        0x5397s
        0x5397s
        0x3397s
        0x0s
        0x0s
        0x0s
        0x1399s
        0x1399s
        -0x2c67s
        -0x2c67s
        0x0s
        0x0s
        0x5399s
        -0x2c67s
        0x1399s
        0x1399s
        0x5399s
        0x5399s
        0x0s
        0x0s
        0x0s
        0x0s
        0x13a5s
        0x13a5s
        -0x2c5bs
        -0x2c5bs
        0x3a1s
        0x3a1s
        0x53a5s
        -0x2c5bs
        0x13a5s
        0x13a5s
        0x53a5s
        0x53a5s
        0x3a1s
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
        0x73a9s
        0x33a9s
        0x73a9s
        0x0s
        0x53a9s
        0x73a9s
        0x539fs
        0x539fs
        0x53a9s
        0x53a9s
        0x33a9s
        0x0s
        0x0s
        0x0s
    .end array-data
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 896
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final blacklist getDiacriticData(I)I
    .registers 2
    .param p0, "c"    # I

    .line 1351
    sparse-switch p0, :sswitch_data_16

    .line 1372
    const/4 v0, 0x0

    return v0

    .line 1364
    :sswitch_5
    const/16 v0, 0x2000

    return v0

    .line 1362
    :sswitch_8
    const v0, 0x14000

    return v0

    .line 1360
    :sswitch_c
    const/high16 v0, 0x10000

    return v0

    .line 1370
    :sswitch_f
    const/high16 v0, 0x20000

    return v0

    .line 1358
    :sswitch_12
    const/16 v0, 0x4000

    return v0

    nop

    :sswitch_data_16
    .sparse-switch
        0x300 -> :sswitch_12
        0x301 -> :sswitch_12
        0x302 -> :sswitch_12
        0x303 -> :sswitch_12
        0x304 -> :sswitch_f
        0x306 -> :sswitch_f
        0x308 -> :sswitch_c
        0x311 -> :sswitch_12
        0x313 -> :sswitch_f
        0x314 -> :sswitch_f
        0x342 -> :sswitch_12
        0x343 -> :sswitch_f
        0x344 -> :sswitch_8
        0x345 -> :sswitch_5
    .end sparse-switch
.end method

.method private static final blacklist getLetterData(I)I
    .registers 5
    .param p0, "c"    # I

    .line 1332
    const/16 v0, 0x370

    const/4 v1, 0x0

    if-lt p0, v0, :cond_2c

    const/16 v0, 0x2126

    if-lt v0, p0, :cond_2c

    const/16 v2, 0x3ff

    if-ge v2, p0, :cond_12

    const/16 v3, 0x1f00

    if-ge p0, v3, :cond_12

    goto :goto_2c

    .line 1334
    :cond_12
    if-gt p0, v2, :cond_1b

    .line 1335
    sget-object v0, Landroid/icu/impl/CaseMapImpl$GreekUpper;->data0370:[C

    add-int/lit16 v1, p0, -0x370

    aget-char v0, v0, v1

    return v0

    .line 1336
    :cond_1b
    const/16 v2, 0x1fff

    if-gt p0, v2, :cond_26

    .line 1337
    sget-object v0, Landroid/icu/impl/CaseMapImpl$GreekUpper;->data1F00:[C

    add-int/lit16 v1, p0, -0x1f00

    aget-char v0, v0, v1

    return v0

    .line 1338
    :cond_26
    if-ne p0, v0, :cond_2b

    .line 1339
    const/16 v0, 0x13a9

    return v0

    .line 1341
    :cond_2b
    return v1

    .line 1333
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static blacklist isFollowedByCasedLetter(Ljava/lang/CharSequence;I)Z
    .registers 6
    .param p0, "s"    # Ljava/lang/CharSequence;
    .param p1, "i"    # I

    .line 1377
    nop

    :goto_1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ge p1, v0, :cond_21

    .line 1378
    invoke-static {p0, p1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1379
    .local v0, "c":I
    sget-object v2, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v2, v0}, Landroid/icu/impl/UCaseProps;->getTypeOrIgnorable(I)I

    move-result v2

    .line 1380
    .local v2, "type":I
    and-int/lit8 v3, v2, 0x4

    if-eqz v3, :cond_1c

    .line 1382
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    add-int/2addr p1, v1

    .line 1388
    .end local v0    # "c":I
    .end local v2    # "type":I
    goto :goto_1

    .line 1383
    .restart local v0    # "c":I
    .restart local v2    # "type":I
    :cond_1c
    if-eqz v2, :cond_20

    .line 1384
    const/4 v1, 0x1

    return v1

    .line 1386
    :cond_20
    return v1

    .line 1389
    .end local v0    # "c":I
    .end local v2    # "type":I
    :cond_21
    return v1
.end method

.method private static blacklist toUpper(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 27
    .param p0, "options"    # I
    .param p1, "src"    # Ljava/lang/CharSequence;
    .param p3, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(I",
            "Ljava/lang/CharSequence;",
            "TA;",
            "Landroid/icu/text/Edits;",
            ")TA;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1403
    .local p2, "dest":Ljava/lang/Appendable;, "TA;"
    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    .line 1404
    .local v4, "state":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_a
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v5, v6, :cond_181

    .line 1405
    invoke-static {v1, v5}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    .line 1406
    .local v6, "c":I
    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    move-result v7

    add-int/2addr v7, v5

    .line 1407
    .local v7, "nextIndex":I
    const/4 v8, 0x0

    .line 1408
    .local v8, "nextState":I
    sget-object v9, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v9, v6}, Landroid/icu/impl/UCaseProps;->getTypeOrIgnorable(I)I

    move-result v9

    .line 1409
    .local v9, "type":I
    and-int/lit8 v10, v9, 0x4

    if-eqz v10, :cond_28

    .line 1411
    and-int/lit8 v10, v4, 0x1

    or-int/2addr v8, v10

    goto :goto_2c

    .line 1412
    :cond_28
    if-eqz v9, :cond_2c

    .line 1414
    or-int/lit8 v8, v8, 0x1

    .line 1416
    :cond_2c
    :goto_2c
    invoke-static {v6}, Landroid/icu/impl/CaseMapImpl$GreekUpper;->getLetterData(I)I

    move-result v10

    .line 1417
    .local v10, "data":I
    if-lez v10, :cond_16a

    .line 1418
    and-int/lit16 v12, v10, 0x3ff

    .line 1425
    .local v12, "upper":I
    and-int/lit16 v13, v10, 0x1000

    const/16 v15, 0x3a5

    const/16 v11, 0x399

    if-eqz v13, :cond_4f

    and-int/lit8 v13, v4, 0x6

    if-eqz v13, :cond_4f

    if-eq v12, v11, :cond_44

    if-ne v12, v15, :cond_4f

    .line 1428
    :cond_44
    and-int/lit8 v13, v4, 0x4

    if-eqz v13, :cond_4c

    const v13, 0x8000

    goto :goto_4e

    .line 1429
    :cond_4c
    const/high16 v13, 0x10000

    :goto_4e
    or-int/2addr v10, v13

    .line 1431
    :cond_4f
    const/4 v13, 0x0

    .line 1432
    .local v13, "numYpogegrammeni":I
    and-int/lit16 v15, v10, 0x2000

    if-eqz v15, :cond_55

    .line 1433
    const/4 v13, 0x1

    .line 1435
    :cond_55
    and-int/lit16 v15, v10, 0x4000

    const/16 v17, 0x0

    const/16 v18, 0x1

    if-eqz v15, :cond_60

    move/from16 v15, v18

    goto :goto_62

    :cond_60
    move/from16 v15, v17

    .line 1437
    .local v15, "hasPrecomposedAccent":Z
    :goto_62
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ge v7, v11, :cond_7f

    .line 1438
    invoke-interface {v1, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    invoke-static {v11}, Landroid/icu/impl/CaseMapImpl$GreekUpper;->getDiacriticData(I)I

    move-result v11

    .line 1439
    .local v11, "diacriticData":I
    if-eqz v11, :cond_7f

    .line 1440
    or-int/2addr v10, v11

    .line 1441
    and-int/lit16 v14, v11, 0x2000

    if-eqz v14, :cond_79

    .line 1442
    add-int/lit8 v13, v13, 0x1

    .line 1444
    :cond_79
    nop

    .end local v11    # "diacriticData":I
    add-int/lit8 v7, v7, 0x1

    .line 1448
    const/16 v11, 0x399

    goto :goto_62

    .line 1449
    :cond_7f
    const v11, 0xd000

    and-int/2addr v11, v10

    const/16 v14, 0x5000

    if-ne v11, v14, :cond_8d

    .line 1450
    if-eqz v15, :cond_8b

    const/4 v11, 0x4

    goto :goto_8c

    .line 1451
    :cond_8b
    const/4 v11, 0x2

    :goto_8c
    or-int/2addr v8, v11

    .line 1454
    :cond_8d
    const/4 v11, 0x0

    .line 1455
    .local v11, "addTonos":Z
    const/16 v14, 0x397

    if-ne v12, v14, :cond_a9

    and-int/lit16 v14, v10, 0x4000

    if-eqz v14, :cond_a9

    if-nez v13, :cond_a9

    and-int/lit8 v14, v4, 0x1

    if-nez v14, :cond_a9

    .line 1459
    invoke-static {v1, v7}, Landroid/icu/impl/CaseMapImpl$GreekUpper;->isFollowedByCasedLetter(Ljava/lang/CharSequence;I)Z

    move-result v14

    if-nez v14, :cond_a9

    .line 1462
    if-eqz v15, :cond_a7

    .line 1463
    const/16 v12, 0x389

    goto :goto_c7

    .line 1465
    :cond_a7
    const/4 v11, 0x1

    goto :goto_c7

    .line 1467
    :cond_a9
    const v14, 0x8000

    and-int/2addr v14, v10

    if-eqz v14, :cond_c7

    .line 1469
    const/16 v14, 0x399

    if-ne v12, v14, :cond_ba

    .line 1470
    const/16 v12, 0x3aa

    .line 1471
    const v14, -0x18001

    and-int/2addr v10, v14

    goto :goto_c7

    .line 1472
    :cond_ba
    const v14, -0x18001

    const/16 v14, 0x3a5

    if-ne v12, v14, :cond_c7

    .line 1473
    const/16 v12, 0x3ab

    .line 1474
    const v14, -0x18001

    and-int/2addr v10, v14

    .line 1479
    :cond_c7
    :goto_c7
    const v16, 0x18000

    if-nez v3, :cond_d9

    and-int/lit16 v14, v0, 0x4000

    if-nez v14, :cond_d9

    .line 1480
    const/4 v14, 0x1

    move/from16 v19, v4

    move/from16 v20, v8

    move/from16 v21, v9

    .local v14, "change":Z
    goto/16 :goto_147

    .line 1483
    .end local v14    # "change":Z
    :cond_d9
    invoke-interface {v1, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-ne v14, v12, :cond_e5

    if-lez v13, :cond_e2

    goto :goto_e5

    :cond_e2
    move/from16 v14, v17

    goto :goto_e7

    :cond_e5
    :goto_e5
    move/from16 v14, v18

    .line 1484
    .restart local v14    # "change":Z
    :goto_e7
    move/from16 v19, v4

    .end local v4    # "state":I
    .local v19, "state":I
    add-int/lit8 v4, v5, 0x1

    .line 1485
    .local v4, "i2":I
    and-int v20, v10, v16

    if-eqz v20, :cond_10b

    .line 1486
    if-ge v4, v7, :cond_101

    move/from16 v20, v8

    .end local v8    # "nextState":I
    .local v20, "nextState":I
    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    move/from16 v21, v9

    const/16 v9, 0x308

    .end local v9    # "type":I
    .local v21, "type":I
    if-eq v8, v9, :cond_fe

    goto :goto_105

    :cond_fe
    move/from16 v8, v17

    goto :goto_107

    .end local v20    # "nextState":I
    .end local v21    # "type":I
    .restart local v8    # "nextState":I
    .restart local v9    # "type":I
    :cond_101
    move/from16 v20, v8

    move/from16 v21, v9

    .end local v8    # "nextState":I
    .end local v9    # "type":I
    .restart local v20    # "nextState":I
    .restart local v21    # "type":I
    :goto_105
    move/from16 v8, v18

    :goto_107
    or-int/2addr v14, v8

    .line 1487
    add-int/lit8 v4, v4, 0x1

    goto :goto_10f

    .line 1485
    .end local v20    # "nextState":I
    .end local v21    # "type":I
    .restart local v8    # "nextState":I
    .restart local v9    # "type":I
    :cond_10b
    move/from16 v20, v8

    move/from16 v21, v9

    .line 1489
    .end local v8    # "nextState":I
    .end local v9    # "type":I
    .restart local v20    # "nextState":I
    .restart local v21    # "type":I
    :goto_10f
    if-eqz v11, :cond_124

    .line 1490
    if-ge v4, v7, :cond_11f

    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    const/16 v9, 0x301

    if-eq v8, v9, :cond_11c

    goto :goto_11f

    :cond_11c
    move/from16 v8, v17

    goto :goto_121

    :cond_11f
    :goto_11f
    move/from16 v8, v18

    :goto_121
    or-int/2addr v14, v8

    .line 1491
    add-int/lit8 v4, v4, 0x1

    .line 1493
    :cond_124
    sub-int v8, v7, v5

    .line 1494
    .local v8, "oldLength":I
    sub-int v9, v4, v5

    add-int/2addr v9, v13

    .line 1495
    .local v9, "newLength":I
    if-eq v8, v9, :cond_12e

    move/from16 v22, v18

    goto :goto_130

    :cond_12e
    move/from16 v22, v17

    :goto_130
    or-int v14, v14, v22

    .line 1496
    if-eqz v14, :cond_13a

    .line 1497
    if-eqz v3, :cond_147

    .line 1498
    invoke-virtual {v3, v8, v9}, Landroid/icu/text/Edits;->addReplace(II)V

    goto :goto_147

    .line 1501
    :cond_13a
    if-eqz v3, :cond_13f

    .line 1502
    invoke-virtual {v3, v8}, Landroid/icu/text/Edits;->addUnchanged(I)V

    .line 1505
    :cond_13f
    and-int/lit16 v1, v0, 0x4000

    if-nez v1, :cond_145

    move/from16 v17, v18

    :cond_145
    move/from16 v14, v17

    .line 1509
    .end local v4    # "i2":I
    .end local v8    # "oldLength":I
    .end local v9    # "newLength":I
    :cond_147
    :goto_147
    if-eqz v14, :cond_167

    .line 1510
    int-to-char v1, v12

    invoke-interface {v2, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 1511
    and-int v1, v10, v16

    if-eqz v1, :cond_156

    .line 1512
    const/16 v1, 0x308

    invoke-interface {v2, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 1514
    :cond_156
    if-eqz v11, :cond_15d

    .line 1515
    const/16 v1, 0x301

    invoke-interface {v2, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 1517
    :cond_15d
    :goto_15d
    if-lez v13, :cond_167

    .line 1518
    const/16 v1, 0x399

    invoke-interface {v2, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 1519
    add-int/lit8 v13, v13, -0x1

    goto :goto_15d

    .line 1522
    .end local v11    # "addTonos":Z
    .end local v12    # "upper":I
    .end local v13    # "numYpogegrammeni":I
    .end local v14    # "change":Z
    .end local v15    # "hasPrecomposedAccent":Z
    :cond_167
    move/from16 v8, v20

    goto :goto_17b

    .line 1523
    .end local v19    # "state":I
    .end local v20    # "nextState":I
    .end local v21    # "type":I
    .local v4, "state":I
    .local v8, "nextState":I
    .local v9, "type":I
    :cond_16a
    move/from16 v19, v4

    move/from16 v21, v9

    .end local v4    # "state":I
    .end local v9    # "type":I
    .restart local v19    # "state":I
    .restart local v21    # "type":I
    sget-object v1, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    const/4 v4, 0x0

    const/4 v9, 0x4

    invoke-virtual {v1, v6, v4, v2, v9}, Landroid/icu/impl/UCaseProps;->toFullUpper(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v6

    .line 1524
    sub-int v1, v7, v5

    invoke-static {v6, v2, v1, v0, v3}, Landroid/icu/impl/CaseMapImpl;->-$$Nest$smappendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V

    .line 1526
    :goto_17b
    move v5, v7

    .line 1527
    move v4, v8

    .line 1528
    .end local v6    # "c":I
    .end local v7    # "nextIndex":I
    .end local v8    # "nextState":I
    .end local v10    # "data":I
    .end local v19    # "state":I
    .end local v21    # "type":I
    .restart local v4    # "state":I
    move-object/from16 v1, p1

    goto/16 :goto_a

    .line 1529
    .end local v5    # "i":I
    :cond_181
    return-object v2
.end method
