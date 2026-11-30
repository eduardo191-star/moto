.class public Lcom/android/internal/pm/pkg/component/ParsedIntentInfoUtils;
.super Ljava/lang/Object;
.source "ParsedIntentInfoUtils.java"


# static fields
.field public static final blacklist DEBUG:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "PackageParsing"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist parseData(Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 16
    .param p0, "intentInfo"    # Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "allowGlobs"    # Z
    .param p4, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Z",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            ">;"
        }
    .end annotation

    .line 374
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v0

    .line 375
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    sget-object v1, Lcom/android/internal/R$styleable;->AndroidManifestData:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 377
    .local v1, "sa":Landroid/content/res/TypedArray;
    const/4 v2, 0x0

    :try_start_b
    invoke-virtual {v1, v2, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v3
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_f5

    .line 379
    .local v3, "str":Ljava/lang/String;
    if-eqz v3, :cond_22

    .line 381
    :try_start_11
    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V
    :try_end_14
    .catch Landroid/content/IntentFilter$MalformedMimeTypeException; {:try_start_11 .. :try_end_14} :catch_15
    .catchall {:try_start_11 .. :try_end_14} :catchall_f5

    .line 384
    goto :goto_22

    .line 382
    :catch_15
    move-exception v2

    .line 383
    .local v2, "e":Landroid/content/IntentFilter$MalformedMimeTypeException;
    :try_start_16
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p4, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 383
    return-object v4

    .line 387
    .end local v2    # "e":Landroid/content/IntentFilter$MalformedMimeTypeException;
    :cond_22
    :goto_22
    const/16 v4, 0xb

    :try_start_24
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 389
    if-eqz v3, :cond_2e

    .line 390
    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addMimeGroup(Ljava/lang/String;)V

    .line 393
    :cond_2e
    const/4 v4, 0x1

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 395
    if-eqz v3, :cond_39

    .line 396
    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 399
    :cond_39
    const/16 v5, 0x8

    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 401
    if-eqz v3, :cond_45

    .line 402
    invoke-virtual {v0, v3, v2}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 406
    :cond_45
    const/16 v5, 0x9

    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 408
    if-eqz v3, :cond_51

    .line 409
    invoke-virtual {v0, v3, v4}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 413
    :cond_51
    const/16 v5, 0xa

    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 415
    const/4 v5, 0x2

    if-eqz v3, :cond_6a

    .line 416
    if-nez p3, :cond_67

    .line 417
    const-string v2, "sspPattern not allowed here; ssp must be literal"

    invoke-interface {p4, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_63
    .catchall {:try_start_24 .. :try_end_63} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 417
    return-object v2

    .line 420
    :cond_67
    :try_start_67
    invoke-virtual {v0, v3, v5}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 424
    :cond_6a
    const/16 v6, 0xf

    invoke-virtual {v1, v6, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    .line 426
    const/4 v6, 0x3

    if-eqz v3, :cond_83

    .line 427
    if-nez p3, :cond_80

    .line 428
    const-string v2, "sspAdvancedPattern not allowed here; ssp must be literal"

    invoke-interface {p4, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_7c
    .catchall {:try_start_67 .. :try_end_7c} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 428
    return-object v2

    .line 431
    :cond_80
    :try_start_80
    invoke-virtual {v0, v3, v6}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 435
    :cond_83
    const/16 v7, 0xd

    invoke-virtual {v1, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 437
    const/4 v7, 0x4

    if-eqz v3, :cond_90

    .line 438
    invoke-virtual {v0, v3, v7}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 443
    :cond_90
    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v8

    .line 445
    .local v8, "host":Ljava/lang/String;
    invoke-virtual {v1, v6, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v9

    .line 447
    .local v9, "port":Ljava/lang/String;
    if-eqz v8, :cond_9d

    .line 448
    invoke-virtual {v0, v8, v9}, Landroid/content/IntentFilter;->addDataAuthority(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    :cond_9d
    invoke-virtual {v1, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v10

    move-object v3, v10

    .line 453
    if-eqz v3, :cond_a7

    .line 454
    invoke-virtual {v0, v3, v2}, Landroid/content/IntentFilter;->addDataPath(Ljava/lang/String;I)V

    .line 457
    :cond_a7
    const/4 v10, 0x5

    invoke-virtual {v1, v10, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v10

    move-object v3, v10

    .line 459
    if-eqz v3, :cond_b2

    .line 460
    invoke-virtual {v0, v3, v4}, Landroid/content/IntentFilter;->addDataPath(Ljava/lang/String;I)V

    .line 463
    :cond_b2
    const/4 v4, 0x6

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 465
    if-eqz v3, :cond_c9

    .line 466
    if-nez p3, :cond_c6

    .line 467
    const-string v2, "pathPattern not allowed here; path must be literal"

    invoke-interface {p4, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_c2
    .catchall {:try_start_80 .. :try_end_c2} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 467
    return-object v2

    .line 470
    :cond_c6
    :try_start_c6
    invoke-virtual {v0, v3, v5}, Landroid/content/IntentFilter;->addDataPath(Ljava/lang/String;I)V

    .line 473
    :cond_c9
    const/16 v4, 0xe

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 475
    if-eqz v3, :cond_e1

    .line 476
    if-nez p3, :cond_de

    .line 477
    const-string v2, "pathAdvancedPattern not allowed here; path must be literal"

    invoke-interface {p4, v2}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2
    :try_end_da
    .catchall {:try_start_c6 .. :try_end_da} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 477
    return-object v2

    .line 480
    :cond_de
    :try_start_de
    invoke-virtual {v0, v3, v6}, Landroid/content/IntentFilter;->addDataPath(Ljava/lang/String;I)V

    .line 483
    :cond_e1
    const/16 v4, 0xc

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v2

    .line 485
    .end local v3    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    if-eqz v2, :cond_ec

    .line 486
    invoke-virtual {v0, v2, v7}, Landroid/content/IntentFilter;->addDataPath(Ljava/lang/String;I)V

    .line 490
    :cond_ec
    const/4 v3, 0x0

    invoke-interface {p4, v3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_f1
    .catchall {:try_start_de .. :try_end_f1} :catchall_f5

    .line 492
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 490
    return-object v3

    .line 492
    .end local v2    # "str":Ljava/lang/String;
    .end local v8    # "host":Ljava/lang/String;
    .end local v9    # "port":Ljava/lang/String;
    :catchall_f5
    move-exception v2

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 493
    throw v2
.end method

.method public static blacklist parseIntentInfo(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 26
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "allowGlobs"    # Z
    .param p5, "allowAutoVerify"    # Z
    .param p6, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "ZZ",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p6

    new-instance v0, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    invoke-direct {v0}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;-><init>()V

    move-object v10, v0

    .line 61
    .local v10, "intentInfo":Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;
    invoke-virtual {v10}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v11

    .line 62
    .local v11, "intentFilter":Landroid/content/IntentFilter;
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestIntentFilter:[I

    invoke-virtual {v7, v8, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v12

    .line 64
    .local v12, "sa":Landroid/content/res/TypedArray;
    nop

    .line 65
    const/4 v0, 0x2

    const/4 v13, 0x0

    :try_start_19
    invoke-virtual {v12, v0, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    .line 64
    invoke-virtual {v11, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 66
    const/4 v14, 0x3

    invoke-virtual {v12, v14, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/content/IntentFilter;->setOrder(I)V

    .line 68
    invoke-virtual {v12, v13}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v1

    .line 69
    .local v1, "v":Landroid/util/TypedValue;
    if-eqz v1, :cond_3e

    .line 70
    iget v2, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v10, v2}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->setLabelRes(I)Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 71
    iget v2, v1, Landroid/util/TypedValue;->resourceId:I

    if-nez v2, :cond_3e

    .line 72
    invoke-virtual {v1}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v10, v2}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->setNonLocalizedLabel(Ljava/lang/CharSequence;)Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 76
    :cond_3e
    sget-boolean v2, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->sUseRoundIcon:Z

    if-eqz v2, :cond_4a

    .line 77
    const/4 v2, 0x7

    invoke-virtual {v12, v2, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    invoke-virtual {v10, v2}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->setIcon(I)Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 81
    :cond_4a
    invoke-virtual {v10}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->getIcon()I

    move-result v2

    const/4 v15, 0x1

    if-nez v2, :cond_59

    .line 82
    nop

    .line 83
    invoke-virtual {v12, v15, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    .line 82
    invoke-virtual {v10, v2}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->setIcon(I)Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 86
    :cond_59
    if-eqz p5, :cond_63

    .line 87
    const/4 v2, 0x6

    invoke-virtual {v12, v2, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {v11, v2}, Landroid/content/IntentFilter;->setAutoVerify(Z)V
    :try_end_63
    .catchall {:try_start_19 .. :try_end_63} :catchall_1a7

    .line 92
    .end local v1    # "v":Landroid/util/TypedValue;
    :cond_63
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 93
    nop

    .line 94
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    .line 96
    .local v6, "depth":I
    :goto_6b
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    move v5, v1

    .local v5, "type":I
    if-eq v1, v15, :cond_191

    if-ne v5, v14, :cond_85

    .line 98
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    if-le v1, v6, :cond_7b

    goto :goto_85

    :cond_7b
    move-object/from16 v2, p1

    move/from16 v1, p4

    move/from16 v17, v5

    move/from16 v18, v6

    goto/16 :goto_199

    .line 99
    :cond_85
    :goto_85
    if-eq v5, v0, :cond_88

    .line 100
    goto :goto_6b

    .line 102
    :cond_88
    invoke-static {}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getAconfigFlags()Lcom/android/internal/pm/pkg/component/AconfigFlags;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v1

    if-eqz v1, :cond_93

    .line 103
    goto :goto_6b

    .line 107
    :cond_93
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v4

    .line 108
    .local v4, "nodeName":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_1b0

    :cond_9e
    goto :goto_c7

    :sswitch_9f
    const-string v1, "category"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9e

    move v1, v15

    goto :goto_c8

    :sswitch_a9
    const-string v1, "data"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9e

    move v1, v0

    goto :goto_c8

    :sswitch_b3
    const-string v1, "uri-relative-filter-group"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9e

    move v1, v14

    goto :goto_c8

    :sswitch_bd
    const-string v1, "action"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9e

    move v1, v13

    goto :goto_c8

    :goto_c7
    const/4 v1, -0x1

    :goto_c8
    const-wide/32 v2, 0x9029125

    const/4 v0, 0x0

    const-string v13, "name"

    const-string v14, "http://schemas.android.com/apk/res/android"

    const-string v15, "No value supplied for <android:name>"

    packed-switch v1, :pswitch_data_1c2

    move/from16 v1, p4

    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    .end local v4    # "nodeName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .local v16, "nodeName":Ljava/lang/String;
    .local v17, "type":I
    .local v18, "depth":I
    goto/16 :goto_176

    .line 143
    .end local v16    # "nodeName":Ljava/lang/String;
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .restart local v4    # "nodeName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :pswitch_df
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->relativeReferenceIntentFilters()Z

    move-result v0

    if-eqz v0, :cond_fe

    .line 144
    move-object v1, v10

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v4

    .end local v4    # "nodeName":Ljava/lang/String;
    .restart local v16    # "nodeName":Ljava/lang/String;
    move-object/from16 v4, p3

    move/from16 v17, v5

    .end local v5    # "type":I
    .restart local v17    # "type":I
    move/from16 v5, p4

    move/from16 v18, v6

    .end local v6    # "depth":I
    .restart local v18    # "depth":I
    move-object/from16 v6, p6

    invoke-static/range {v1 .. v6}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoUtils;->parseRelRefGroup(Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 145
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;
    move/from16 v1, p4

    goto/16 :goto_17e

    .line 143
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "nodeName":Ljava/lang/String;
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .restart local v4    # "nodeName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :cond_fe
    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    .end local v4    # "nodeName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .restart local v16    # "nodeName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v18    # "depth":I
    move/from16 v1, p4

    goto/16 :goto_176

    .line 140
    .end local v16    # "nodeName":Ljava/lang/String;
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .restart local v4    # "nodeName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :pswitch_108
    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    .end local v4    # "nodeName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .restart local v16    # "nodeName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v18    # "depth":I
    move/from16 v1, p4

    invoke-static {v10, v7, v8, v1, v9}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoUtils;->parseData(Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 141
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object/from16 v2, p1

    goto/16 :goto_17e

    .line 125
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "nodeName":Ljava/lang/String;
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .restart local v4    # "nodeName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :pswitch_118
    move/from16 v1, p4

    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    .end local v4    # "nodeName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .restart local v16    # "nodeName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v18    # "depth":I
    invoke-interface {v8, v14, v13}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 126
    .local v4, "value":Ljava/lang/String;
    if-nez v4, :cond_12d

    .line 127
    invoke-interface {v9, v15}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object/from16 v2, p1

    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_17e

    .line 128
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_12d
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_13d

    .line 129
    invoke-virtual {v11, v4}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 131
    invoke-interface {v9, v15, v2, v3}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object/from16 v2, p1

    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_17e

    .line 134
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_13d
    invoke-virtual {v11, v4}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 135
    invoke-interface {v9, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 137
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object/from16 v2, p1

    goto :goto_17e

    .line 110
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "nodeName":Ljava/lang/String;
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .local v4, "nodeName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :pswitch_147
    move/from16 v1, p4

    move-object/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    .end local v4    # "nodeName":Ljava/lang/String;
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .restart local v16    # "nodeName":Ljava/lang/String;
    .restart local v17    # "type":I
    .restart local v18    # "depth":I
    invoke-interface {v8, v14, v13}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 111
    .local v4, "value":Ljava/lang/String;
    if-nez v4, :cond_15c

    .line 112
    invoke-interface {v9, v15}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object/from16 v2, p1

    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_17e

    .line 113
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_15c
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_16c

    .line 114
    invoke-virtual {v11, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 116
    invoke-interface {v9, v15, v2, v3}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    move-object/from16 v2, p1

    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_17e

    .line 119
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_16c
    invoke-virtual {v11, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 120
    invoke-interface {v9, v0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 122
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object/from16 v2, p1

    goto :goto_17e

    .line 148
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v4    # "value":Ljava/lang/String;
    :goto_176
    const-string v0, "<intent-filter>"

    move-object/from16 v2, p1

    invoke-static {v0, v2, v8, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 152
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :goto_17e
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v3

    if-eqz v3, :cond_189

    .line 153
    invoke-interface {v9, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 155
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "nodeName":Ljava/lang/String;
    :cond_189
    move/from16 v6, v18

    const/4 v0, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x3

    const/4 v15, 0x1

    goto/16 :goto_6b

    .line 96
    .end local v17    # "type":I
    .end local v18    # "depth":I
    .restart local v5    # "type":I
    .restart local v6    # "depth":I
    :cond_191
    move-object/from16 v2, p1

    move/from16 v1, p4

    move/from16 v17, v5

    move/from16 v18, v6

    .line 157
    .end local v5    # "type":I
    .end local v6    # "depth":I
    .restart local v17    # "type":I
    .restart local v18    # "depth":I
    :goto_199
    const-string v0, "android.intent.category.DEFAULT"

    invoke-virtual {v11, v0}, Landroid/content/IntentFilter;->hasCategory(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v10, v0}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->setHasDefault(Z)Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 174
    invoke-interface {v9, v10}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 92
    .end local v17    # "type":I
    .end local v18    # "depth":I
    :catchall_1a7
    move-exception v0

    move-object/from16 v2, p1

    move/from16 v1, p4

    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 93
    throw v0

    :sswitch_data_1b0
    .sparse-switch
        -0x54d081ca -> :sswitch_bd
        -0x472f1456 -> :sswitch_b3
        0x2eefaa -> :sswitch_a9
        0x302bcfe -> :sswitch_9f
    .end sparse-switch

    :pswitch_data_1c2
    .packed-switch 0x0
        :pswitch_147
        :pswitch_118
        :pswitch_108
        :pswitch_df
    .end packed-switch
.end method

.method private static blacklist parseRelRefGroup(Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 16
    .param p0, "intentInfo"    # Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "allowGlobs"    # Z
    .param p5, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Z",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-interface {p0}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v0

    .line 183
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    sget-object v1, Lcom/android/internal/R$styleable;->AndroidManifestUriRelativeFilterGroup:[I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 187
    .local v1, "sa":Landroid/content/res/TypedArray;
    const/4 v2, 0x0

    .line 188
    .local v2, "action":I
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_d
    invoke-virtual {v1, v4, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    if-nez v5, :cond_14

    .line 189
    const/4 v2, 0x1

    .line 191
    :cond_14
    new-instance v5, Landroid/content/UriRelativeFilterGroup;

    invoke-direct {v5, v2}, Landroid/content/UriRelativeFilterGroup;-><init>(I)V
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_86

    move-object v2, v5

    .line 193
    .local v2, "group":Landroid/content/UriRelativeFilterGroup;
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 194
    nop

    .line 195
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    .line 197
    .local v5, "depth":I
    :goto_22
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v6

    move v7, v6

    .local v7, "type":I
    if-eq v6, v3, :cond_73

    const/4 v6, 0x3

    if-ne v7, v6, :cond_32

    .line 199
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    if-le v6, v5, :cond_73

    .line 200
    :cond_32
    const/4 v6, 0x2

    if-eq v7, v6, :cond_36

    .line 201
    goto :goto_22

    .line 203
    :cond_36
    invoke-static {}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getAconfigFlags()Lcom/android/internal/pm/pkg/component/AconfigFlags;

    move-result-object v6

    invoke-virtual {v6, p3}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v6

    if-eqz v6, :cond_41

    .line 204
    goto :goto_22

    .line 208
    :cond_41
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v6

    .line 209
    .local v6, "nodeName":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    packed-switch v8, :pswitch_data_8c

    :cond_4c
    goto :goto_57

    :pswitch_4d
    const-string v8, "data"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    move v8, v4

    goto :goto_58

    :goto_57
    const/4 v8, -0x1

    :goto_58
    packed-switch v8, :pswitch_data_92

    .line 214
    const-string v8, "<uri-relative-filter-group>"

    invoke-static {v8, p1, p3, p5}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v8

    .local v8, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto :goto_67

    .line 211
    .end local v8    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_62
    invoke-static {v2, p2, p3, p4, p5}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoUtils;->parseRelRefGroupData(Landroid/content/UriRelativeFilterGroup;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v8

    .line 212
    .restart local v8    # "result":Landroid/content/pm/parsing/result/ParseResult;
    nop

    .line 219
    :goto_67
    invoke-interface {v8}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v9

    if-eqz v9, :cond_72

    .line 220
    invoke-interface {p5, v8}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 222
    .end local v6    # "nodeName":Ljava/lang/String;
    .end local v8    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :cond_72
    goto :goto_22

    .line 224
    :cond_73
    invoke-virtual {v2}, Landroid/content/UriRelativeFilterGroup;->getUriRelativeFilters()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    if-lez v3, :cond_80

    .line 225
    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addUriRelativeFilterGroup(Landroid/content/UriRelativeFilterGroup;)V

    .line 227
    :cond_80
    const/4 v3, 0x0

    invoke-interface {p5, v3}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 193
    .end local v2    # "group":Landroid/content/UriRelativeFilterGroup;
    .end local v5    # "depth":I
    .end local v7    # "type":I
    :catchall_86
    move-exception v2

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 194
    throw v2

    nop

    :pswitch_data_8c
    .packed-switch 0x2eefaa
        :pswitch_4d
    .end packed-switch

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_62
    .end packed-switch
.end method

.method private static blacklist parseRelRefGroupData(Landroid/content/UriRelativeFilterGroup;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 13
    .param p0, "group"    # Landroid/content/UriRelativeFilterGroup;
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p3, "allowGlobs"    # Z
    .param p4, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/UriRelativeFilterGroup;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Z",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedIntentInfo;",
            ">;"
        }
    .end annotation

    .line 234
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestData:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 236
    .local v0, "sa":Landroid/content/res/TypedArray;
    const/4 v1, 0x4

    const/4 v2, 0x0

    :try_start_8
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v3

    .line 238
    .local v3, "str":Ljava/lang/String;
    if-eqz v3, :cond_16

    .line 239
    new-instance v4, Landroid/content/UriRelativeFilter;

    invoke-direct {v4, v2, v2, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v4}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 243
    :cond_16
    const/4 v4, 0x5

    invoke-virtual {v0, v4, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 245
    const/4 v4, 0x1

    if-eqz v3, :cond_27

    .line 246
    new-instance v5, Landroid/content/UriRelativeFilter;

    invoke-direct {v5, v2, v4, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v5}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 250
    :cond_27
    const/4 v5, 0x6

    invoke-virtual {v0, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 252
    const/4 v5, 0x2

    if-eqz v3, :cond_44

    .line 253
    if-nez p3, :cond_3c

    .line 254
    const-string v1, "pathPattern not allowed here; path must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 254
    return-object v1

    .line 257
    :cond_3c
    :try_start_3c
    new-instance v6, Landroid/content/UriRelativeFilter;

    invoke-direct {v6, v2, v5, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v6}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 261
    :cond_44
    const/16 v6, 0xe

    invoke-virtual {v0, v6, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    .line 263
    const/4 v6, 0x3

    if-eqz v3, :cond_62

    .line 264
    if-nez p3, :cond_5a

    .line 265
    const-string v1, "pathAdvancedPattern not allowed here; path must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_56
    .catchall {:try_start_3c .. :try_end_56} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 265
    return-object v1

    .line 268
    :cond_5a
    :try_start_5a
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v2, v6, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 272
    :cond_62
    const/16 v7, 0xc

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 274
    if-eqz v3, :cond_73

    .line 275
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v2, v1, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 279
    :cond_73
    const/4 v7, 0x7

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 281
    if-eqz v3, :cond_83

    .line 282
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v5, v2, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 286
    :cond_83
    const/16 v7, 0x15

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 288
    if-eqz v3, :cond_94

    .line 289
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v5, v4, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 293
    :cond_94
    const/16 v7, 0x16

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 295
    if-eqz v3, :cond_b1

    .line 296
    if-nez p3, :cond_a9

    .line 297
    const-string v1, "fragmentPattern not allowed here; fragment must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_a5
    .catchall {:try_start_5a .. :try_end_a5} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 297
    return-object v1

    .line 300
    :cond_a9
    :try_start_a9
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v5, v5, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 304
    :cond_b1
    const/16 v7, 0x17

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 306
    if-eqz v3, :cond_ce

    .line 307
    if-nez p3, :cond_c6

    .line 308
    const-string v1, "fragmentAdvancedPattern not allowed here; fragment must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_c2
    .catchall {:try_start_a9 .. :try_end_c2} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 308
    return-object v1

    .line 311
    :cond_c6
    :try_start_c6
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v5, v6, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 315
    :cond_ce
    const/16 v7, 0x18

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 317
    if-eqz v3, :cond_df

    .line 318
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v5, v1, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 322
    :cond_df
    const/16 v7, 0x10

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 324
    if-eqz v3, :cond_f0

    .line 325
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v4, v2, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 329
    :cond_f0
    const/16 v7, 0x11

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 331
    if-eqz v3, :cond_101

    .line 332
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v4, v4, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 336
    :cond_101
    const/16 v7, 0x12

    invoke-virtual {v0, v7, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 338
    if-eqz v3, :cond_11e

    .line 339
    if-nez p3, :cond_116

    .line 340
    const-string v1, "queryPattern not allowed here; query must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_112
    .catchall {:try_start_c6 .. :try_end_112} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 340
    return-object v1

    .line 343
    :cond_116
    :try_start_116
    new-instance v7, Landroid/content/UriRelativeFilter;

    invoke-direct {v7, v4, v5, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v7}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 347
    :cond_11e
    const/16 v5, 0x13

    invoke-virtual {v0, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 349
    if-eqz v3, :cond_13b

    .line 350
    if-nez p3, :cond_133

    .line 351
    const-string v1, "queryAdvancedPattern not allowed here; query must be literal"

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_12f
    .catchall {:try_start_116 .. :try_end_12f} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 351
    return-object v1

    .line 354
    :cond_133
    :try_start_133
    new-instance v5, Landroid/content/UriRelativeFilter;

    invoke-direct {v5, v4, v6, v3}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v5}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 358
    :cond_13b
    const/16 v5, 0x14

    invoke-virtual {v0, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v2

    .line 360
    .end local v3    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    if-eqz v2, :cond_14b

    .line 361
    new-instance v3, Landroid/content/UriRelativeFilter;

    invoke-direct {v3, v4, v1, v2}, Landroid/content/UriRelativeFilter;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0, v3}, Landroid/content/UriRelativeFilterGroup;->addUriRelativeFilter(Landroid/content/UriRelativeFilter;)V

    .line 365
    :cond_14b
    const/4 v1, 0x0

    invoke-interface {p4, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_150
    .catchall {:try_start_133 .. :try_end_150} :catchall_154

    .line 367
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 365
    return-object v1

    .line 367
    .end local v2    # "str":Ljava/lang/String;
    :catchall_154
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 368
    throw v1
.end method
