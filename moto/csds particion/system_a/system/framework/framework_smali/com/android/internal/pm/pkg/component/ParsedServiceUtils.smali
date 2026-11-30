.class public Lcom/android/internal/pm/pkg/component/ParsedServiceUtils;
.super Ljava/lang/Object;
.source "ParsedServiceUtils.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist parseService([Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;
    .registers 34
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
            "Lcom/android/internal/pm/pkg/component/ParsedService;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    move-object/from16 v9, p1

    move-object/from16 v8, p2

    move-object/from16 v7, p3

    move-object/from16 v6, p7

    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 58
    .local v5, "packageName":Ljava/lang/String;
    new-instance v0, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;

    invoke-direct {v0}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;-><init>()V

    move-object v4, v0

    .line 59
    .local v4, "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 61
    .local v3, "tag":Ljava/lang/String;
    sget-object v0, Lcom/android/internal/R$styleable;->AndroidManifestService:[I

    invoke-virtual {v8, v7, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    .line 63
    .local v2, "sa":Landroid/content/res/TypedArray;
    const/16 v20, 0x11

    const/16 v21, 0x14

    const/16 v10, 0xc

    const/4 v11, 0x7

    const/16 v12, 0xd

    const/4 v13, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x2

    const/16 v18, 0x6

    const/16 v19, 0xf

    move-object v1, v4

    move-object/from16 v22, v2

    .end local v2    # "sa":Landroid/content/res/TypedArray;
    .local v22, "sa":Landroid/content/res/TypedArray;
    move-object v2, v3

    move-object/from16 v23, v3

    .end local v3    # "tag":Ljava/lang/String;
    .local v23, "tag":Ljava/lang/String;
    move-object/from16 v3, p0

    move-object/from16 v24, v4

    .end local v4    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .local v24, "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    move-object/from16 v4, p1

    move-object/from16 v25, v5

    .end local v5    # "packageName":Ljava/lang/String;
    .local v25, "packageName":Ljava/lang/String;
    move-object/from16 v5, v22

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    :try_start_48
    invoke-static/range {v1 .. v21}, Lcom/android/internal/pm/pkg/component/ParsedMainComponentUtils;->parseMainComponent(Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;Ljava/lang/String;[Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/TypedArray;IZLjava/lang/String;Landroid/content/pm/parsing/result/ParseInput;IIIIIIIIIIII)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    .line 80
    .local v0, "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    invoke-interface {v0}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v1
    :try_end_50
    .catchall {:try_start_48 .. :try_end_50} :catchall_2d4

    if-eqz v1, :cond_6b

    .line 81
    move-object/from16 v11, p7

    :try_start_54
    invoke-interface {v11, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_5c

    .line 122
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/TypedArray;->recycle()V

    .line 81
    return-object v1

    .line 122
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    :catchall_5c
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v12, v22

    move-object/from16 v2, v23

    move-object/from16 v15, v24

    move-object/from16 v24, v25

    goto/16 :goto_2e3

    .line 84
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    :cond_6b
    move-object/from16 v11, p7

    const/4 v1, 0x5

    move-object/from16 v12, v22

    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .local v12, "sa":Landroid/content/res/TypedArray;
    :try_start_70
    invoke-virtual {v12, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_2c8

    move v13, v2

    .line 85
    .local v13, "setExported":Z
    const/4 v14, 0x0

    if-eqz v13, :cond_9a

    .line 86
    :try_start_78
    invoke-virtual {v12, v1, v14}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_8d

    move-object/from16 v15, v24

    .end local v24    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .local v15, "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    :try_start_7e
    invoke-virtual {v15, v1}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setExported(Z)Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_9c

    .line 122
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    .end local v13    # "setExported":Z
    :catchall_82
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v2, v23

    move-object/from16 v24, v25

    goto/16 :goto_2e3

    .end local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v24    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    :catchall_8d
    move-exception v0

    move-object/from16 v15, v24

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v2, v23

    move-object/from16 v24, v25

    .end local v24    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    goto/16 :goto_2e3

    .line 85
    .end local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    .restart local v13    # "setExported":Z
    .restart local v24    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    :cond_9a
    move-object/from16 v15, v24

    .line 90
    .end local v24    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    :goto_9c
    const/4 v10, 0x3

    :try_start_9d
    invoke-virtual {v12, v10, v14}, Landroid/content/res/TypedArray;->getNonConfigurationString(II)Ljava/lang/String;

    move-result-object v1

    .line 92
    .local v1, "permission":Ljava/lang/String;
    if-eqz v1, :cond_a5

    move-object v2, v1

    goto :goto_a9

    :cond_a5
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->getPermission()Ljava/lang/String;

    move-result-object v2

    :goto_a9
    invoke-virtual {v15, v2}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setPermission(Ljava/lang/String;)Lcom/android/internal/pm/pkg/component/ParsedMainComponent;

    .line 94
    const/16 v2, 0x13

    invoke-virtual {v12, v2, v14}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    invoke-virtual {v15, v2}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setForegroundServiceType(I)Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;

    move-result-object v2

    .line 97
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getFlags()I

    move-result v3

    const/16 v4, 0x9

    const/4 v9, 0x1

    invoke-static {v9, v4, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v4

    .line 99
    const/4 v8, 0x2

    const/16 v5, 0xa

    invoke-static {v8, v5, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v5

    or-int/2addr v4, v5

    .line 101
    const/4 v5, 0x4

    const/16 v6, 0xe

    invoke-static {v5, v6, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v5

    or-int/2addr v4, v5

    .line 103
    const/16 v5, 0x8

    const/16 v6, 0x12

    invoke-static {v5, v6, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v5

    or-int/2addr v4, v5

    .line 105
    const/16 v5, 0x10

    const/16 v6, 0x15

    invoke-static {v5, v6, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v6

    or-int/2addr v4, v6

    .line 107
    const/high16 v6, 0x40000000    # 2.0f

    const/16 v7, 0xb

    invoke-static {v6, v7, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v6

    or-int/2addr v4, v6

    or-int/2addr v3, v4

    .line 97
    invoke-virtual {v2, v3}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;

    .line 110
    invoke-static {}, Landroid/multiuser/Flags;->enableSystemUserOnlyForServicesAndProviders()Z

    move-result v2
    :try_end_f4
    .catchall {:try_start_9d .. :try_end_f4} :catchall_2be

    if-eqz v2, :cond_106

    .line 111
    :try_start_f6
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getFlags()I

    move-result v2

    const/high16 v3, 0x20000000

    const/16 v4, 0x16

    invoke-static {v3, v4, v12}, Lcom/android/internal/pm/pkg/component/ComponentParseUtils;->flag(IILandroid/content/res/TypedArray;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v15, v2}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;
    :try_end_106
    .catchall {:try_start_f6 .. :try_end_106} :catchall_82

    .line 115
    :cond_106
    :try_start_106
    invoke-virtual {v12, v5, v14}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2
    :try_end_10a
    .catchall {:try_start_106 .. :try_end_10a} :catchall_2be

    move/from16 v16, v2

    .line 117
    .local v16, "visibleToEphemeral":Z
    if-eqz v16, :cond_134

    .line 118
    :try_start_10e
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getFlags()I

    move-result v2

    const/high16 v3, 0x100000

    or-int/2addr v2, v3

    invoke-virtual {v15, v2}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setFlags(I)Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_128

    .line 119
    move-object/from16 v7, p1

    :try_start_11a
    invoke-interface {v7, v9}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->setVisibleToInstantApps(Z)Lcom/android/internal/pm/pkg/parsing/ParsingPackage;
    :try_end_11d
    .catchall {:try_start_11a .. :try_end_11d} :catchall_11e

    goto :goto_136

    .line 122
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    .end local v1    # "permission":Ljava/lang/String;
    .end local v13    # "setExported":Z
    .end local v16    # "visibleToEphemeral":Z
    :catchall_11e
    move-exception v0

    move-object/from16 v14, p3

    move-object v1, v7

    move-object/from16 v2, v23

    move-object/from16 v24, v25

    goto/16 :goto_2e3

    :catchall_128
    move-exception v0

    move-object/from16 v7, p1

    move-object/from16 v14, p3

    move-object v1, v7

    move-object/from16 v2, v23

    move-object/from16 v24, v25

    goto/16 :goto_2e3

    .line 117
    .restart local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    .restart local v1    # "permission":Ljava/lang/String;
    .restart local v13    # "setExported":Z
    .restart local v16    # "visibleToEphemeral":Z
    :cond_134
    move-object/from16 v7, p1

    .line 122
    .end local v0    # "result":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;>;"
    .end local v1    # "permission":Ljava/lang/String;
    :goto_136
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 123
    nop

    .line 125
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/pm/pkg/parsing/ParsingPackage;->isSaveStateDisallowed()Z

    move-result v0

    if-eqz v0, :cond_153

    .line 128
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getProcessName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v6, v25

    .end local v25    # "packageName":Ljava/lang/String;
    .local v6, "packageName":Ljava/lang/String;
    invoke-static {v0, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_155

    .line 129
    const-string v0, "Heavy-weight applications can not have services in main process"

    invoke-interface {v11, v0}, Landroid/content/pm/parsing/result/ParseInput;->error(Ljava/lang/String;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v0

    return-object v0

    .line 125
    .end local v6    # "packageName":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    :cond_153
    move-object/from16 v6, v25

    .line 133
    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v6    # "packageName":Ljava/lang/String;
    :cond_155
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    .line 135
    .local v0, "depth":I
    :goto_159
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    move v5, v1

    .local v5, "type":I
    if-eq v1, v9, :cond_263

    if-ne v5, v10, :cond_176

    .line 137
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    if-le v1, v0, :cond_169

    goto :goto_176

    :cond_169
    move-object/from16 v14, p3

    move/from16 v22, v5

    move-object/from16 v24, v6

    move-object v1, v7

    move/from16 v18, v9

    move-object/from16 v2, v23

    goto/16 :goto_26e

    .line 138
    :cond_176
    :goto_176
    if-eq v5, v8, :cond_179

    .line 139
    goto :goto_159

    .line 141
    :cond_179
    invoke-static {}, Lcom/android/internal/pm/pkg/parsing/ParsingPackageUtils;->getAconfigFlags()Lcom/android/internal/pm/pkg/component/AconfigFlags;

    move-result-object v1

    move-object/from16 v4, p3

    invoke-virtual {v1, v4}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z

    move-result v1

    if-eqz v1, :cond_186

    .line 142
    goto :goto_159

    .line 146
    :cond_186
    invoke-interface/range {p3 .. p3}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_2e8

    :cond_191
    goto :goto_1b0

    :sswitch_192
    const-string v2, "property"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_191

    move v1, v8

    goto :goto_1b1

    :sswitch_19c
    const-string v2, "intent-filter"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_191

    move v1, v14

    goto :goto_1b1

    :sswitch_1a6
    const-string v2, "meta-data"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_191

    move v1, v9

    goto :goto_1b1

    :goto_1b0
    const/4 v1, -0x1

    :goto_1b1
    packed-switch v1, :pswitch_data_2f6

    .line 169
    move-object v14, v4

    move/from16 v22, v5

    move-object/from16 v24, v6

    move/from16 v17, v8

    move/from16 v18, v9

    move/from16 v19, v10

    .end local v5    # "type":I
    .end local v6    # "packageName":Ljava/lang/String;
    .local v22, "type":I
    .local v24, "packageName":Ljava/lang/String;
    move-object/from16 v1, p1

    move-object/from16 v2, v23

    .end local v23    # "tag":Ljava/lang/String;
    .local v2, "tag":Ljava/lang/String;
    invoke-static {v2, v1, v14, v11}, Lcom/android/internal/pm/pkg/parsing/ParsingUtils;->unknownTag(Ljava/lang/String;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    .local v3, "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    goto/16 :goto_24a

    .line 165
    .end local v2    # "tag":Ljava/lang/String;
    .end local v3    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    .end local v22    # "type":I
    .end local v24    # "packageName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "packageName":Ljava/lang/String;
    .restart local v23    # "tag":Ljava/lang/String;
    :pswitch_1c9
    nop

    .line 166
    move-object/from16 v3, p2

    invoke-static {v15, v7, v3, v4, v11}, Lcom/android/internal/pm/pkg/component/ParsedComponentUtils;->addProperty(Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 167
    .local v1, "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    move-object v3, v1

    move-object v14, v4

    move/from16 v22, v5

    move-object/from16 v24, v6

    move-object v1, v7

    move/from16 v17, v8

    move/from16 v18, v9

    move/from16 v19, v10

    move-object/from16 v2, v23

    goto/16 :goto_24a

    .line 162
    .end local v1    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_1e1
    move-object/from16 v3, p2

    invoke-static {v15, v7, v3, v4, v11}, Lcom/android/internal/pm/pkg/component/ParsedComponentUtils;->addMetaData(Lcom/android/internal/pm/pkg/component/ParsedComponentImpl;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 163
    .restart local v1    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    move-object v3, v1

    move-object v14, v4

    move/from16 v22, v5

    move-object/from16 v24, v6

    move-object v1, v7

    move/from16 v17, v8

    move/from16 v18, v9

    move/from16 v19, v10

    move-object/from16 v2, v23

    goto :goto_24a

    .line 148
    .end local v1    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    :pswitch_1f7
    move-object/from16 v3, p2

    .line 149
    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v1, v15

    move-object/from16 v2, p1

    move-object v14, v4

    move-object/from16 v4, p3

    move/from16 v22, v5

    .end local v5    # "type":I
    .restart local v22    # "type":I
    move/from16 v5, v16

    move-object/from16 v24, v6

    .end local v6    # "packageName":Ljava/lang/String;
    .restart local v24    # "packageName":Ljava/lang/String;
    move/from16 v6, v17

    move/from16 v7, v18

    move/from16 v17, v8

    move/from16 v8, v19

    move/from16 v18, v9

    move/from16 v9, v20

    move/from16 v19, v10

    move-object/from16 v10, p7

    invoke-static/range {v1 .. v10}, Lcom/android/internal/pm/pkg/component/ParsedMainComponentUtils;->parseIntentFilter(Lcom/android/internal/pm/pkg/component/ParsedMainComponent;Lcom/android/internal/pm/pkg/parsing/ParsingPackage;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;ZZZZZLandroid/content/pm/parsing/result/ParseInput;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v1

    .line 153
    .local v1, "intentResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    move-object v2, v1

    .line 154
    .local v2, "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->isSuccess()Z

    move-result v3

    if-eqz v3, :cond_245

    .line 155
    invoke-interface {v1}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;

    .line 156
    .local v3, "intent":Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;
    invoke-virtual {v3}, Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v4

    .line 157
    .local v4, "intentFilter":Landroid/content/IntentFilter;
    invoke-virtual {v4}, Landroid/content/IntentFilter;->getOrder()I

    move-result v5

    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getOrder()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v15, v5}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setOrder(I)Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;

    .line 158
    invoke-virtual {v15, v3}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->addIntent(Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;)V

    .line 159
    .end local v3    # "intent":Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;
    .end local v4    # "intentFilter":Landroid/content/IntentFilter;
    nop

    .line 173
    .end local v1    # "intentResult":Landroid/content/pm/parsing/result/ParseResult;, "Landroid/content/pm/parsing/result/ParseResult<Lcom/android/internal/pm/pkg/component/ParsedIntentInfoImpl;>;"
    :cond_245
    move-object/from16 v1, p1

    move-object v3, v2

    move-object/from16 v2, v23

    .end local v23    # "tag":Ljava/lang/String;
    .local v2, "tag":Ljava/lang/String;
    .local v3, "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    :goto_24a
    invoke-interface {v3}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v4

    if-eqz v4, :cond_255

    .line 174
    invoke-interface {v11, v3}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4

    return-object v4

    .line 176
    .end local v3    # "parseResult":Landroid/content/pm/parsing/result/ParseResult;
    :cond_255
    move-object v7, v1

    move-object/from16 v23, v2

    move/from16 v8, v17

    move/from16 v9, v18

    move/from16 v10, v19

    move-object/from16 v6, v24

    const/4 v14, 0x0

    goto/16 :goto_159

    .line 135
    .end local v2    # "tag":Ljava/lang/String;
    .end local v22    # "type":I
    .end local v24    # "packageName":Ljava/lang/String;
    .restart local v5    # "type":I
    .restart local v6    # "packageName":Ljava/lang/String;
    .restart local v23    # "tag":Ljava/lang/String;
    :cond_263
    move-object/from16 v14, p3

    move/from16 v22, v5

    move-object/from16 v24, v6

    move-object v1, v7

    move/from16 v18, v9

    move-object/from16 v2, v23

    .line 178
    .end local v5    # "type":I
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v23    # "tag":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v22    # "type":I
    .restart local v24    # "packageName":Ljava/lang/String;
    :goto_26e
    if-nez v13, :cond_2b9

    .line 179
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getIntents()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_27b

    goto :goto_27d

    :cond_27b
    const/16 v18, 0x0

    :goto_27d
    move/from16 v3, v18

    .line 180
    .local v3, "hasIntentFilters":Z
    if-eqz v3, :cond_2b6

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 182
    invoke-virtual {v15}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": Targeting S+ (version "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x1f

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " and above) requires that an explicit value for android:exported be defined when intent filters are present"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 181
    const-wide/32 v5, 0x8f45e27

    invoke-interface {v11, v4, v5, v6}, Landroid/content/pm/parsing/result/ParseInput;->deferError(Ljava/lang/String;J)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v4

    .line 186
    .local v4, "exportedCheckResult":Landroid/content/pm/parsing/result/ParseResult;
    invoke-interface {v4}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v5

    if-eqz v5, :cond_2b6

    .line 187
    invoke-interface {v11, v4}, Landroid/content/pm/parsing/result/ParseInput;->error(Landroid/content/pm/parsing/result/ParseResult;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v5

    return-object v5

    .line 190
    .end local v4    # "exportedCheckResult":Landroid/content/pm/parsing/result/ParseResult;
    :cond_2b6
    invoke-virtual {v15, v3}, Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;->setExported(Z)Lcom/android/internal/pm/pkg/component/ParsedMainComponentImpl;

    .line 193
    .end local v3    # "hasIntentFilters":Z
    :cond_2b9
    invoke-interface {v11, v15}, Landroid/content/pm/parsing/result/ParseInput;->success(Ljava/lang/Object;)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v3

    return-object v3

    .line 122
    .end local v0    # "depth":I
    .end local v2    # "tag":Ljava/lang/String;
    .end local v13    # "setExported":Z
    .end local v16    # "visibleToEphemeral":Z
    .end local v22    # "type":I
    .end local v24    # "packageName":Ljava/lang/String;
    .restart local v23    # "tag":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    :catchall_2be
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v2, v23

    move-object/from16 v24, v25

    .end local v23    # "tag":Ljava/lang/String;
    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v24    # "packageName":Ljava/lang/String;
    goto :goto_2e3

    .end local v2    # "tag":Ljava/lang/String;
    .end local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v23    # "tag":Ljava/lang/String;
    .local v24, "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v25    # "packageName":Ljava/lang/String;
    :catchall_2c8
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v2, v23

    move-object/from16 v15, v24

    move-object/from16 v24, v25

    .end local v23    # "tag":Ljava/lang/String;
    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .local v24, "packageName":Ljava/lang/String;
    goto :goto_2e3

    .end local v2    # "tag":Ljava/lang/String;
    .end local v12    # "sa":Landroid/content/res/TypedArray;
    .end local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .local v22, "sa":Landroid/content/res/TypedArray;
    .restart local v23    # "tag":Ljava/lang/String;
    .local v24, "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .restart local v25    # "packageName":Ljava/lang/String;
    :catchall_2d4
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v11, p7

    move-object/from16 v12, v22

    move-object/from16 v2, v23

    move-object/from16 v15, v24

    move-object/from16 v24, v25

    .end local v22    # "sa":Landroid/content/res/TypedArray;
    .end local v23    # "tag":Ljava/lang/String;
    .end local v25    # "packageName":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    .restart local v12    # "sa":Landroid/content/res/TypedArray;
    .restart local v15    # "service":Lcom/android/internal/pm/pkg/component/ParsedServiceImpl;
    .local v24, "packageName":Ljava/lang/String;
    :goto_2e3
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 123
    throw v0

    nop

    :sswitch_data_2e8
    .sparse-switch
        -0x4284098e -> :sswitch_1a6
        -0x3d616837 -> :sswitch_19c
        -0x3b32222b -> :sswitch_192
    .end sparse-switch

    :pswitch_data_2f6
    .packed-switch 0x0
        :pswitch_1f7
        :pswitch_1e1
        :pswitch_1c9
    .end packed-switch
.end method
