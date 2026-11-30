.class public Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;
.super Ljava/lang/Object;
.source "ParsedProviderUtils.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "PackageParsing"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist parseGrantUriPermission(Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 15
    .param p0, "provider"    # Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "resources"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation

    .line 228
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestGrantUriPermission:[I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 231
    .local v0, "sa":Landroid/content/res/TypedArray;
    :try_start_6
    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 233
    .local v1, "name":Ljava/lang/String;
    const/4 v2, 0x0

    .line 234
    .local v2, "pa":Landroid/os/PatternMatcher;
    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5

    .line 236
    .local v5, "str":Ljava/lang/String;
    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eqz v5, :cond_1c

    .line 237
    new-instance v3, Landroid/os/PatternMatcher;

    invoke-direct {v3, v5, v6}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    move-object v2, v3

    goto :goto_54

    .line 239
    :cond_1c
    const/4 v8, 0x2

    invoke-virtual {v0, v8, v4}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v9

    move-object v5, v9

    .line 241
    if-eqz v5, :cond_2b

    .line 242
    new-instance v3, Landroid/os/PatternMatcher;

    invoke-direct {v3, v5, v8}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    move-object v2, v3

    goto :goto_54

    .line 244
    :cond_2b
    invoke-virtual {v0, v7, v4}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v8

    move-object v5, v8

    .line 246
    if-eqz v5, :cond_39

    .line 247
    new-instance v3, Landroid/os/PatternMatcher;

    invoke-direct {v3, v5, v7}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    move-object v2, v3

    goto :goto_54

    .line 249
    :cond_39
    invoke-virtual {v0, v6, v4}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 251
    if-eqz v5, :cond_47

    .line 252
    new-instance v4, Landroid/os/PatternMatcher;

    invoke-direct {v4, v5, v3}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    move-object v2, v4

    goto :goto_54

    .line 254
    :cond_47
    invoke-virtual {v0, v4, v4}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v3

    move-object v5, v3

    .line 256
    if-eqz v5, :cond_54

    .line 257
    new-instance v3, Landroid/os/PatternMatcher;

    invoke-direct {v3, v5, v4}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    move-object v2, v3

    .line 264
    :cond_54
    :goto_54
    if-eqz v2, :cond_5d

    .line 265
    invoke-virtual {p0, v2}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->addUriPermissionPattern(Landroid/os/PatternMatcher;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    .line 266
    invoke-virtual {p0, v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setGrantUriPermissions(Z)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    goto :goto_91

    .line 272
    :cond_5d
    const-string v3, "PackageParsing"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown element under <path-permission>: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " at "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 273
    invoke-interface {p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 272
    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    :goto_91
    invoke-interface {p4, p0}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_95
    .catchall {:try_start_6 .. :try_end_95} :catchall_99

    .line 278
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 276
    return-object v3

    .line 278
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "pa":Landroid/os/PatternMatcher;
    .end local v5    # "str":Ljava/lang/String;
    :catchall_99
    move-exception v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 279
    throw v1
.end method

.method private static blacklist parsePathPermission(Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 23
    .param p0, "provider"    # Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "resources"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation

    .line 285
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestPathPermission:[I

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-virtual {v3, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    .line 288
    .local v5, "sa":Landroid/content/res/TypedArray;
    :try_start_e
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 290
    .local v0, "name":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v7

    .line 292
    .local v7, "permission":Ljava/lang/String;
    const/4 v8, 0x1

    invoke-virtual {v5, v8, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v9

    .line 294
    .local v9, "readPermission":Ljava/lang/String;
    if-nez v9, :cond_1f

    .line 295
    move-object v9, v7

    .line 297
    :cond_1f
    const/4 v10, 0x2

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v11

    .line 299
    .local v11, "writePermission":Ljava/lang/String;
    if-nez v11, :cond_27

    .line 300
    move-object v11, v7

    .line 303
    :cond_27
    const/4 v12, 0x0

    .line 304
    .local v12, "havePerm":Z
    if-eqz v9, :cond_30

    .line 305
    invoke-virtual {v9}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v13

    move-object v9, v13

    .line 306
    const/4 v12, 0x1

    .line 308
    :cond_30
    if-eqz v11, :cond_38

    .line 309
    invoke-virtual {v11}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v13
    :try_end_36
    .catchall {:try_start_e .. :try_end_36} :catchall_10c

    move-object v11, v13

    .line 310
    const/4 v12, 0x1

    .line 313
    :cond_38
    const-string v13, " "

    const-string v14, " at "

    const-string v15, "PackageParsing"

    if-nez v12, :cond_76

    .line 318
    :try_start_40
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "No readPermission or writePermission for <path-permission>: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 319
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 320
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 318
    invoke-static {v15, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    invoke-interface {v2, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v6
    :try_end_72
    .catchall {:try_start_40 .. :try_end_72} :catchall_10c

    .line 375
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 321
    return-object v6

    .line 325
    :cond_76
    const/16 v16, 0x0

    .line 326
    .local v16, "pa":Landroid/content/pm/PathPermission;
    const/4 v8, 0x7

    :try_start_79
    invoke-virtual {v5, v8, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v8

    .line 327
    .local v8, "path":Ljava/lang/String;
    const/4 v10, 0x3

    if-eqz v8, :cond_88

    .line 328
    new-instance v6, Landroid/content/pm/PathPermission;

    invoke-direct {v6, v8, v10, v9, v11}, Landroid/content/pm/PathPermission;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v6

    goto :goto_d0

    .line 331
    :cond_88
    const/4 v10, 0x5

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v10

    move-object v8, v10

    .line 332
    if-eqz v8, :cond_99

    .line 333
    new-instance v6, Landroid/content/pm/PathPermission;

    const/4 v10, 0x2

    invoke-direct {v6, v8, v10, v9, v11}, Landroid/content/pm/PathPermission;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v6

    goto :goto_d0

    .line 336
    :cond_99
    const/4 v10, 0x4

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v8, v17

    .line 338
    if-eqz v8, :cond_ab

    .line 339
    new-instance v6, Landroid/content/pm/PathPermission;

    const/4 v10, 0x1

    invoke-direct {v6, v8, v10, v9, v11}, Landroid/content/pm/PathPermission;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v6

    goto :goto_d0

    .line 342
    :cond_ab
    const/4 v10, 0x6

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v10

    move-object v8, v10

    .line 344
    if-eqz v8, :cond_bc

    .line 345
    new-instance v6, Landroid/content/pm/PathPermission;

    const/4 v10, 0x4

    invoke-direct {v6, v8, v10, v9, v11}, Landroid/content/pm/PathPermission;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v6

    goto :goto_d0

    .line 348
    :cond_bc
    const/4 v10, 0x3

    invoke-virtual {v5, v10, v6}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v10

    move-object v8, v10

    .line 350
    if-eqz v8, :cond_ce

    .line 351
    new-instance v10, Landroid/content/pm/PathPermission;

    invoke-direct {v10, v8, v6, v9, v11}, Landroid/content/pm/PathPermission;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v10

    move-object/from16 v6, v16

    goto :goto_d0

    .line 350
    :cond_ce
    move-object/from16 v6, v16

    .line 359
    .end local v16    # "pa":Landroid/content/pm/PathPermission;
    .local v6, "pa":Landroid/content/pm/PathPermission;
    :goto_d0
    if-eqz v6, :cond_d6

    .line 360
    invoke-virtual {v1, v6}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->addPathPermission(Landroid/content/pm/PathPermission;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    goto :goto_104

    .line 367
    :cond_d6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No path, pathPrefix, or pathPattern for <path-permission>: "

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 368
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 370
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 367
    invoke-static {v15, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    :goto_104
    invoke-interface {v2, v1}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3
    :try_end_108
    .catchall {:try_start_79 .. :try_end_108} :catchall_10c

    .line 375
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 373
    return-object v3

    .line 375
    .end local v0    # "name":Ljava/lang/String;
    .end local v6    # "pa":Landroid/content/pm/PathPermission;
    .end local v7    # "permission":Ljava/lang/String;
    .end local v8    # "path":Ljava/lang/String;
    .end local v9    # "readPermission":Ljava/lang/String;
    .end local v11    # "writePermission":Ljava/lang/String;
    .end local v12    # "havePerm":Z
    :catchall_10c
    move-exception v0

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 376
    throw v0
.end method

.method public static blacklist parseProvider([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 35
    .param p0, "separateProcesses"    # [Ljava/lang/String;
    .param p1, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "flags"    # I
    .param p5, "useRoundIcon"    # Z
    .param p6, "defaultSplitName"    # Ljava/lang/String;
    .param p7, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "IZ",
            "Ljava/lang/String;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 61
    move-object/from16 v9, p7

    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getTargetSdkVersion()I

    move-result v8

    .line 62
    .local v8, "targetSdkVersion":I
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 63
    .local v7, "packageName":Ljava/lang/String;
    new-instance v0, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    invoke-direct {v0}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;-><init>()V

    move-object v6, v0

    .line 64
    .local v6, "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v22

    .line 66
    .local v22, "tag":Ljava/lang/String;
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestProvider:[I

    move-object/from16 v5, p2

    move-object/from16 v4, p3

    invoke-virtual {v5, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    .line 68
    .local v3, "sa":Landroid/content/res/TypedArray;
    nop

    .line 69
    const/16 v10, 0x11

    const/16 v11, 0xe

    const/16 v12, 0x12

    const/4 v13, 0x6

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0xf

    const/16 v17, 0x2

    const/16 v18, 0x8

    const/16 v19, 0x13

    const/16 v20, 0x15

    const/16 v21, 0x17

    move-object v1, v6

    move-object/from16 v2, v22

    move-object/from16 v23, v3

    .end local v3    # "sa":Landroid/content/res/TypedArray;
    .local v23, "sa":Landroid/content/res/TypedArray;
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, v23

    move-object/from16 v24, v6

    .end local v6    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .local v24, "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    move/from16 v6, p4

    move-object/from16 v25, v7

    .end local v7    # "packageName":Ljava/lang/String;
    .local v25, "packageName":Ljava/lang/String;
    move/from16 v7, p5

    move/from16 v26, v8

    .end local v8    # "targetSdkVersion":I
    .local v26, "targetSdkVersion":I
    move-object/from16 v8, p6

    move-object/from16 v9, p7

    :try_start_4d
    invoke-static/range {v1 .. v21}, Lcom/android/internal/pm/pkg/component/ParsedMainComponentUtils;->parseMainComponent(Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;Ljava/lang/String;[Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;IIIIIIIIIIII)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 83
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1
    :try_end_55
    .catchall {:try_start_4d .. :try_end_55} :catchall_19c

    if-eqz v1, :cond_6e

    .line 84
    move-object/from16 v8, p7

    :try_start_59
    invoke-interface {v8, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_5d
    .catchall {:try_start_59 .. :try_end_5d} :catchall_61

    .line 142
    invoke-virtual/range {v23 .. v23}, Landroid/content/res/TypedArray;->recycle()V

    .line 84
    return-object v1

    .line 142
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    :catchall_61
    move-exception v0

    move-object/from16 v14, p1

    move-object/from16 v9, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v25

    move/from16 v12, v26

    goto/16 :goto_1a9

    .line 87
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    :cond_6e
    move-object/from16 v8, p7

    const/16 v1, 0xa

    const/4 v2, 0x0

    move-object/from16 v9, v23

    .end local v23    # "sa":Landroid/content/res/TypedArray;
    .local v9, "sa":Landroid/content/res/TypedArray;
    :try_start_75
    invoke-virtual {v9, v1, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    .line 92
    .local v10, "authority":Ljava/lang/String;
    const/16 v1, 0xb

    invoke-virtual {v9, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1
    :try_end_80
    .catchall {:try_start_75 .. :try_end_80} :catchall_192

    move-object/from16 v11, v24

    .end local v24    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .local v11, "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    :try_start_82
    invoke-virtual {v11, v1}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setSyncable(Z)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    move-result-object v1
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_18a

    const/16 v3, 0x11

    const/4 v4, 0x1

    move/from16 v12, v26

    .end local v26    # "targetSdkVersion":I
    .local v12, "targetSdkVersion":I
    if-ge v12, v3, :cond_8f

    move v3, v4

    goto :goto_90

    :cond_8f
    move v3, v2

    .line 94
    :goto_90
    const/4 v5, 0x7

    :try_start_91
    invoke-virtual {v9, v5, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setExported(Z)Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;

    .line 97
    const/4 v1, 0x3

    invoke-virtual {v9, v1, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1

    .line 99
    .local v1, "permission":Ljava/lang/String;
    const/4 v3, 0x4

    invoke-virtual {v9, v3, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v3
    :try_end_a2
    .catchall {:try_start_91 .. :try_end_a2} :catchall_184

    .line 101
    .local v3, "readPermission":Ljava/lang/String;
    if-nez v3, :cond_a5

    .line 102
    move-object v3, v1

    .line 104
    :cond_a5
    if-nez v3, :cond_b6

    .line 105
    :try_start_a7
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPermission()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setReadPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    :try_end_ae
    .catchall {:try_start_a7 .. :try_end_ae} :catchall_af

    goto :goto_b9

    .line 142
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    .end local v1    # "permission":Ljava/lang/String;
    .end local v3    # "readPermission":Ljava/lang/String;
    .end local v10    # "authority":Ljava/lang/String;
    :catchall_af
    move-exception v0

    move-object/from16 v14, p1

    :goto_b2
    move-object/from16 v15, v25

    goto/16 :goto_1a9

    .line 107
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    .restart local v1    # "permission":Ljava/lang/String;
    .restart local v3    # "readPermission":Ljava/lang/String;
    .restart local v10    # "authority":Ljava/lang/String;
    :cond_b6
    :try_start_b6
    invoke-virtual {v11, v3}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setReadPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    .line 109
    :goto_b9
    const/4 v5, 0x5

    invoke-virtual {v9, v5, v2}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v5
    :try_end_be
    .catchall {:try_start_b6 .. :try_end_be} :catchall_184

    .line 111
    .local v5, "writePermission":Ljava/lang/String;
    if-nez v5, :cond_c1

    .line 112
    move-object v5, v1

    .line 114
    :cond_c1
    if-nez v5, :cond_cb

    .line 115
    :try_start_c3
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPermission()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setWritePermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    :try_end_ca
    .catchall {:try_start_c3 .. :try_end_ca} :catchall_af

    goto :goto_ce

    .line 117
    :cond_cb
    :try_start_cb
    invoke-virtual {v11, v5}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setWritePermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    .line 120
    :goto_ce
    nop

    .line 121
    const/16 v6, 0xd

    invoke-virtual {v9, v6, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v6

    .line 120
    invoke-virtual {v11, v6}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setGrantUriPermissions(Z)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    move-result-object v6

    .line 123
    const/16 v7, 0x16

    invoke-virtual {v9, v7, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v7

    .line 122
    invoke-virtual {v6, v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setForceUriPermissions(Z)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    move-result-object v6

    .line 126
    const/16 v7, 0x9

    invoke-virtual {v9, v7, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v7

    .line 125
    invoke-virtual {v6, v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setMultiProcess(Z)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    move-result-object v6

    .line 127
    const/16 v7, 0xc

    invoke-virtual {v9, v7, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setInitOrder(I)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    move-result-object v6

    .line 128
    invoke-virtual {v11}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->getFlags()I

    move-result v7

    const/high16 v13, 0x40000000    # 2.0f

    const/16 v14, 0x10

    invoke-static {v13, v14, v9}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v13

    or-int/2addr v7, v13

    invoke-virtual {v6, v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;

    .line 131
    invoke-static {}, Landroid/multiuser/Flags;->enableSystemUserOnlyForServicesAndProviders()Z

    move-result v6
    :try_end_10b
    .catchall {:try_start_cb .. :try_end_10b} :catchall_184

    if-eqz v6, :cond_11d

    .line 132
    :try_start_10d
    invoke-virtual {v11}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->getFlags()I

    move-result v6

    const/high16 v7, 0x20000000

    const/16 v13, 0x18

    invoke-static {v7, v13, v9}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v11, v6}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;
    :try_end_11d
    .catchall {:try_start_10d .. :try_end_11d} :catchall_af

    .line 135
    :cond_11d
    const/16 v6, 0x14

    :try_start_11f
    invoke-virtual {v9, v6, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2
    :try_end_123
    .catchall {:try_start_11f .. :try_end_123} :catchall_184

    move v13, v2

    .line 137
    .local v13, "visibleToEphemeral":Z
    if-eqz v13, :cond_139

    .line 138
    :try_start_126
    invoke-virtual {v11}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->getFlags()I

    move-result v2

    const/high16 v6, 0x100000

    or-int/2addr v2, v6

    invoke-virtual {v11, v2}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;
    :try_end_130
    .catchall {:try_start_126 .. :try_end_130} :catchall_af

    .line 139
    move-object/from16 v14, p1

    :try_start_132
    invoke-interface {v14, v4}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVisibleToInstantApps(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_135
    .catchall {:try_start_132 .. :try_end_135} :catchall_136

    goto :goto_13b

    .line 142
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    .end local v1    # "permission":Ljava/lang/String;
    .end local v3    # "readPermission":Ljava/lang/String;
    .end local v5    # "writePermission":Ljava/lang/String;
    .end local v10    # "authority":Ljava/lang/String;
    .end local v13    # "visibleToEphemeral":Z
    :catchall_136
    move-exception v0

    goto/16 :goto_b2

    .line 137
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    .restart local v1    # "permission":Ljava/lang/String;
    .restart local v3    # "readPermission":Ljava/lang/String;
    .restart local v5    # "writePermission":Ljava/lang/String;
    .restart local v10    # "authority":Ljava/lang/String;
    .restart local v13    # "visibleToEphemeral":Z
    :cond_139
    move-object/from16 v14, p1

    .line 142
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;>;"
    .end local v1    # "permission":Ljava/lang/String;
    .end local v3    # "readPermission":Ljava/lang/String;
    .end local v5    # "writePermission":Ljava/lang/String;
    :goto_13b
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 143
    nop

    .line 145
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isSaveStateDisallowed()Z

    move-result v0

    if-eqz v0, :cond_158

    .line 147
    invoke-virtual {v11}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->getProcessName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v15, v25

    .end local v25    # "packageName":Ljava/lang/String;
    .local v15, "packageName":Ljava/lang/String;
    invoke-static {v0, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15a

    .line 148
    const-string v0, "Heavy-weight applications can not have providers in main process"

    invoke-interface {v8, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 145
    .end local v15    # "packageName":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    :cond_158
    move-object/from16 v15, v25

    .line 153
    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v15    # "packageName":Ljava/lang/String;
    :cond_15a
    if-nez v10, :cond_163

    .line 154
    const-string v0, "<provider> does not include authorities attribute"

    invoke-interface {v8, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 156
    :cond_163
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_170

    .line 157
    const-string v0, "<provider> has empty authorities attribute"

    invoke-interface {v8, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 159
    :cond_170
    invoke-virtual {v11, v10}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setAuthority(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;

    .line 161
    move-object/from16 v1, p1

    move-object/from16 v2, v22

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move v5, v13

    move-object v6, v11

    move-object/from16 v7, p7

    invoke-static/range {v1 .. v7}, Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;->parseProviderTags(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Ljava/lang/String;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLcom/android/internal/pm/pkg/component/ParsedProviderImpl;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 142
    .end local v10    # "authority":Ljava/lang/String;
    .end local v13    # "visibleToEphemeral":Z
    .end local v15    # "packageName":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    :catchall_184
    move-exception v0

    move-object/from16 v14, p1

    move-object/from16 v15, v25

    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v15    # "packageName":Ljava/lang/String;
    goto :goto_1a9

    .end local v12    # "targetSdkVersion":I
    .end local v15    # "packageName":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    .restart local v26    # "targetSdkVersion":I
    :catchall_18a
    move-exception v0

    move-object/from16 v14, p1

    move-object/from16 v15, v25

    move/from16 v12, v26

    .end local v25    # "packageName":Ljava/lang/String;
    .end local v26    # "targetSdkVersion":I
    .restart local v12    # "targetSdkVersion":I
    .restart local v15    # "packageName":Ljava/lang/String;
    goto :goto_1a9

    .end local v11    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .end local v12    # "targetSdkVersion":I
    .end local v15    # "packageName":Ljava/lang/String;
    .restart local v24    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .restart local v25    # "packageName":Ljava/lang/String;
    .restart local v26    # "targetSdkVersion":I
    :catchall_192
    move-exception v0

    move-object/from16 v14, p1

    move-object/from16 v11, v24

    move-object/from16 v15, v25

    move/from16 v12, v26

    .end local v24    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .end local v25    # "packageName":Ljava/lang/String;
    .end local v26    # "targetSdkVersion":I
    .restart local v11    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .restart local v12    # "targetSdkVersion":I
    .restart local v15    # "packageName":Ljava/lang/String;
    goto :goto_1a9

    .end local v9    # "sa":Landroid/content/res/TypedArray;
    .end local v11    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .end local v12    # "targetSdkVersion":I
    .end local v15    # "packageName":Ljava/lang/String;
    .restart local v23    # "sa":Landroid/content/res/TypedArray;
    .restart local v24    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .restart local v25    # "packageName":Ljava/lang/String;
    .restart local v26    # "targetSdkVersion":I
    :catchall_19c
    move-exception v0

    move-object/from16 v14, p1

    move-object/from16 v8, p7

    move-object/from16 v9, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v25

    move/from16 v12, v26

    .end local v23    # "sa":Landroid/content/res/TypedArray;
    .end local v24    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .end local v25    # "packageName":Ljava/lang/String;
    .end local v26    # "targetSdkVersion":I
    .restart local v9    # "sa":Landroid/content/res/TypedArray;
    .restart local v11    # "provider":Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .restart local v12    # "targetSdkVersion":I
    .restart local v15    # "packageName":Ljava/lang/String;
    :goto_1a9
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 143
    throw v0
.end method

.method private static blacklist parseProviderTags(Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Ljava/lang/String;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZLcom/android/internal/pm/pkg/component/ParsedProviderImpl;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 25
    .param p0, "pkg"    # Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "res"    # Landroid/content/res/Resources;
    .param p3, "parser"    # Landroid/content/res/XmlResourceParser;
    .param p4, "visibleToEphemeral"    # Z
    .param p5, "provider"    # Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;
    .param p6, "input"    # Landroid/content/pm/parsing/result/ParseInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/pm/pkg/parsing/ParsingPackage;",
            "Ljava/lang/String;",
            "Landroid/content/res/Resources;",
            "Landroid/content/res/XmlResourceParser;",
            "Z",
            "Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;",
            "Landroid/content/pm/parsing/result/ParseInput;",
            ")",
            "Landroid/content/pm/parsing/result/ParseResult<",
            "Lcom/android/internal/pm/pkg/component/ParsedProvider;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    move-object/from16 v10, p0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p5

    move-object/from16 v14, p6

    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v15

    .line 171
    .local v15, "depth":I
    :goto_e
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move v9, v0

    .local v9, "type":I
    const/4 v1, 0x1

    if-eq v0, v1, :cond_102

    const/4 v0, 0x3

    if-ne v9, v0, :cond_26

    .line 173
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    if-le v2, v15, :cond_20

    goto :goto_26

    :cond_20
    move-object/from16 v0, p1

    move/from16 v16, v9

    goto/16 :goto_106

    .line 174
    :cond_26
    :goto_26
    const/4 v2, 0x2

    if-eq v9, v2, :cond_2a

    .line 175
    goto :goto_e

    .line 177
    :cond_2a
    invoke-static {}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getAconfigFlags()Lcom/android/internal/pm/pkg/component/AconfigFlags;

    move-result-object v3

    invoke-virtual {v3, v12}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 178
    goto :goto_e

    .line 181
    :cond_35
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v8

    .line 183
    .local v8, "name":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_10c

    :cond_40
    goto :goto_72

    :sswitch_41
    const-string v0, "path-permission"

    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    const/4 v1, 0x4

    goto :goto_73

    :sswitch_4b
    const-string v0, "property"

    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    move v1, v2

    goto :goto_73

    :sswitch_55
    const-string v0, "intent-filter"

    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    const/4 v1, 0x0

    goto :goto_73

    :sswitch_5f
    const-string v0, "meta-data"

    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    goto :goto_73

    :sswitch_68
    const-string v1, "grant-uri-permission"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    move v1, v0

    goto :goto_73

    :goto_72
    const/4 v1, -0x1

    :goto_73
    packed-switch v1, :pswitch_data_122

    .line 213
    move-object/from16 v17, v8

    move/from16 v16, v9

    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "type":I
    .local v16, "type":I
    .local v17, "name":Ljava/lang/String;
    move-object/from16 v0, p1

    invoke-static {v0, v10, v12, v14}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .local v1, "result":Landroid/content/pm/parsing/result/ParseResult;
    goto/16 :goto_f5

    .line 209
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v16    # "type":I
    .end local v17    # "name":Ljava/lang/String;
    .restart local v8    # "name":Ljava/lang/String;
    .restart local v9    # "type":I
    :pswitch_82
    invoke-static {v13, v10, v11, v12, v14}, Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;->parsePathPermission(Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 210
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v1, v0

    move-object/from16 v17, v8

    move/from16 v16, v9

    move-object/from16 v0, p1

    goto/16 :goto_f5

    .line 205
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_8f
    invoke-static {v13, v10, v11, v12, v14}, Lcom/android/internal/pm/pkg/component/ParsedProviderUtils;->parseGrantUriPermission(Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 206
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v1, v0

    move-object/from16 v17, v8

    move/from16 v16, v9

    move-object/from16 v0, p1

    goto :goto_f5

    .line 202
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_9b
    invoke-static {v13, v10, v11, v12, v14}, Lcom/android/internal/pm/pkg/component/ParsedComponentUtils;->addProperty(Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 203
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v1, v0

    move-object/from16 v17, v8

    move/from16 v16, v9

    move-object/from16 v0, p1

    goto :goto_f5

    .line 199
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_a7
    invoke-static {v13, v10, v11, v12, v14}, Lcom/android/internal/pm/pkg/component/ParsedComponentUtils;->addMetaData(Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 200
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    move-object v1, v0

    move-object/from16 v17, v8

    move/from16 v16, v9

    move-object/from16 v0, p1

    goto :goto_f5

    .line 185
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_b3
    nop

    .line 186
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x0

    move-object/from16 v0, p5

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v17, v8

    .end local v8    # "name":Ljava/lang/String;
    .restart local v17    # "name":Ljava/lang/String;
    move/from16 v8, v16

    move/from16 v16, v9

    .end local v9    # "type":I
    .restart local v16    # "type":I
    move-object/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lcom/android/internal/pm/pkg/component/ParsedMainComponentUtils;->parseIntentFilter(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZZZZZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 190
    .local v0, "intentResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    move-object v1, v0

    .line 191
    .restart local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_f3

    .line 192
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 193
    .local v2, "intent":Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;
    invoke-virtual {v2}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v3

    .line 194
    .local v3, "intentFilter":Landroid/content/IntentFilter;
    invoke-virtual {v3}, Landroid/content/IntentFilter;->getOrder()I

    move-result v4

    invoke-virtual/range {p5 .. p5}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->getOrder()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v13, v4}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->setOrder(I)Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;

    .line 195
    invoke-virtual {v13, v2}, Lcom/android/internal/pm/pkg/component/ParsedProviderImpl;->addIntent(Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;)V

    .line 196
    .end local v2    # "intent":Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;
    .end local v3    # "intentFilter":Landroid/content/IntentFilter;
    nop

    .line 217
    .end local v0    # "intentResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    :cond_f3
    move-object/from16 v0, p1

    :goto_f5
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v2

    if-eqz v2, :cond_100

    .line 218
    invoke-interface {v14, v1}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v2

    return-object v2

    .line 220
    .end local v1    # "result":Landroid/content/pm/parsing/result/ParseResult;
    .end local v17    # "name":Ljava/lang/String;
    :cond_100
    goto/16 :goto_e

    .line 171
    .end local v16    # "type":I
    .restart local v9    # "type":I
    :cond_102
    move-object/from16 v0, p1

    move/from16 v16, v9

    .line 222
    .end local v9    # "type":I
    .restart local v16    # "type":I
    :goto_106
    invoke-interface {v14, v13}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    return-object v1

    nop

    :sswitch_data_10c
    .sparse-switch
        -0x6c28de5f -> :sswitch_68
        -0x4284098e -> :sswitch_5f
        -0x3d616837 -> :sswitch_55
        -0x3b32222b -> :sswitch_4b
        0x25eb3477 -> :sswitch_41
    .end sparse-switch

    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_b3
        :pswitch_a7
        :pswitch_9b
        :pswitch_8f
        :pswitch_82
    .end packed-switch
.end method
