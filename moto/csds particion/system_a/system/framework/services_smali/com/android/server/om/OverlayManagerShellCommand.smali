.class final Lcom/android/server/om/OverlayManagerShellCommand;
.super Landroid/os/ShellCommand;
.source "OverlayManagerShellCommand.java"


# static fields
.field private static final TYPE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mInterface:Landroid/content/om/IOverlayManager;

.field private mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 70
    nop

    .line 71
    const/16 v0, 0x1c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 72
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 73
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 70
    const-string v1, "color"

    const-string/jumbo v3, "string"

    const-string v5, "drawable"

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/server/om/OverlayManagerShellCommand;->TYPE_MAP:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/content/om/IOverlayManager;)V
    .registers 3
    .param p1, "ctx"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "iom"    # Landroid/content/om/IOverlayManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 79
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 80
    iput-object p1, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    .line 82
    return-void
.end method

.method private addOverlayValue(Landroid/content/om/FabricatedOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 11
    .param p1, "overlay"    # Landroid/content/om/FabricatedOverlay;
    .param p2, "resourceName"    # Ljava/lang/String;
    .param p3, "typeString"    # Ljava/lang/String;
    .param p4, "valueString"    # Ljava/lang/String;
    .param p5, "configuration"    # Ljava/lang/String;

    .line 451
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    .line 452
    sget-object v0, Lcom/android/server/om/OverlayManagerShellCommand;->TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x10

    const/4 v2, 0x2

    const-string v3, "0x"

    if-eqz v0, :cond_22

    .line 453
    sget-object v0, Lcom/android/server/om/OverlayManagerShellCommand;->TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .local v0, "type":I
    goto :goto_35

    .line 455
    .end local v0    # "type":I
    :cond_22
    invoke-virtual {p3, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 456
    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    move-result v0

    .restart local v0    # "type":I
    goto :goto_35

    .line 458
    .end local v0    # "type":I
    :cond_31
    invoke-static {p3}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;)I

    move-result v0

    .line 461
    .restart local v0    # "type":I
    :goto_35
    const/4 v4, 0x3

    if-ne v0, v4, :cond_3c

    .line 462
    invoke-virtual {p1, p2, v0, p4, p5}, Landroid/content/om/FabricatedOverlay;->setResourceValue(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_6b

    .line 463
    :cond_3c
    if-gez v0, :cond_55

    .line 464
    const-string/jumbo v1, "r"

    invoke-virtual {p0, p4, v1}, Landroid/os/ShellCommand;->openFileForSystem(Ljava/lang/String;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 465
    .local v1, "pfd":Landroid/os/ParcelFileDescriptor;
    const-string v2, ".9.png"

    invoke-virtual {p4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 466
    invoke-virtual {p1, p2, v1, p5}, Landroid/content/om/FabricatedOverlay;->setNinePatchResourceValue(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V

    goto :goto_54

    .line 468
    :cond_51
    invoke-virtual {p1, p2, v1, p5}, Landroid/content/om/FabricatedOverlay;->setResourceValue(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V

    .line 470
    .end local v1    # "pfd":Landroid/os/ParcelFileDescriptor;
    :goto_54
    goto :goto_6b

    .line 472
    :cond_55
    invoke-virtual {p4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 473
    invoke-virtual {p4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;I)I

    move-result v1

    .local v1, "intData":I
    goto :goto_68

    .line 475
    .end local v1    # "intData":I
    :cond_64
    invoke-static {p4}, Ljava/lang/Integer;->parseUnsignedInt(Ljava/lang/String;)I

    move-result v1

    .line 477
    .restart local v1    # "intData":I
    :goto_68
    invoke-virtual {p1, p2, v0, v1, p5}, Landroid/content/om/FabricatedOverlay;->setResourceValue(Ljava/lang/String;IILjava/lang/String;)V

    .line 479
    .end local v1    # "intData":I
    :goto_6b
    const/4 v1, 0x0

    return v1
.end method

.method private addOverlayValuesFromXml(Landroid/content/om/FabricatedOverlay;Ljava/lang/String;Ljava/lang/String;)I
    .registers 23
    .param p1, "overlay"    # Landroid/content/om/FabricatedOverlay;
    .param p2, "targetPackage"    # Ljava/lang/String;
    .param p3, "filename"    # Ljava/lang/String;

    .line 384
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 385
    .local v1, "err":Ljava/io/PrintWriter;
    new-instance v0, Ljava/io/File;

    move-object/from16 v2, p3

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, v0

    .line 386
    .local v3, "file":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_19

    .line 387
    const-string v0, "Error: File does not exist"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 388
    return v4

    .line 390
    :cond_19
    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_25

    .line 391
    const-string v0, "Error: File is unreadable"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 392
    return v4

    .line 394
    :cond_25
    :try_start_25
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_2a} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_25 .. :try_end_2a} :catch_83

    move-object v5, v0

    .line 395
    .local v5, "fis":Ljava/io/FileInputStream;
    :try_start_2b
    invoke-static {v5}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v0

    .line 397
    .local v0, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :goto_2f
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v6

    move v7, v6

    .local v7, "type":I
    const/4 v8, 0x2

    if-eq v6, v8, :cond_3a

    if-eq v7, v4, :cond_3a

    .line 399
    goto :goto_2f

    .line 401
    :cond_3a
    const-string/jumbo v6, "overlay"

    const/4 v9, 0x0

    invoke-interface {v0, v8, v9, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 402
    :cond_41
    :goto_41
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v6

    move v7, v6

    const/4 v10, 0x0

    if-eq v6, v4, :cond_134

    .line 403
    if-ne v7, v8, :cond_41

    .line 404
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    .line 405
    .local v6, "tagName":Ljava/lang/String;
    const-string/jumbo v11, "item"

    invoke-virtual {v6, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_73

    .line 406
    const-string v10, "Error: Unexpected tag: %s at line %d"

    .line 407
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getLineNumber()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v6, v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 406
    invoke-static {v10, v11}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_132

    .line 394
    .end local v0    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "type":I
    :catchall_6f
    move-exception v0

    move-object v6, v0

    goto/16 :goto_13a

    .line 408
    .restart local v0    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "type":I
    :cond_73
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->isEmptyElementTag()Z

    move-result v11

    if-nez v11, :cond_89

    .line 409
    const-string v8, "Error: item tag must be empty"

    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_7e
    .catchall {:try_start_2b .. :try_end_7e} :catchall_6f

    .line 410
    nop

    .line 438
    :try_start_7f
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_7f .. :try_end_82} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7f .. :try_end_82} :catch_83

    .line 410
    return v4

    .line 441
    .end local v0    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v5    # "fis":Ljava/io/FileInputStream;
    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "type":I
    :catch_83
    move-exception v0

    goto/16 :goto_144

    .line 438
    :catch_86
    move-exception v0

    goto/16 :goto_149

    .line 412
    .restart local v0    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v5    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "type":I
    :cond_89
    :try_start_89
    const-string/jumbo v11, "target"

    invoke-interface {v0, v9, v11}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 413
    .local v11, "target":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_b3

    .line 414
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error: target name missing at line "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getLineNumber()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 414
    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_ae
    .catchall {:try_start_89 .. :try_end_ae} :catchall_6f

    .line 416
    nop

    .line 438
    :try_start_af
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b2} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_af .. :try_end_b2} :catch_83

    .line 416
    return v4

    .line 418
    :cond_b3
    const/16 v12, 0x2f

    :try_start_b5
    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 419
    .local v12, "index":I
    if-gez v12, :cond_d8

    .line 420
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error: target malformed, missing \'/\' at line "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getLineNumber()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 420
    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_d3
    .catchall {:try_start_b5 .. :try_end_d3} :catchall_6f

    .line 422
    nop

    .line 438
    :try_start_d4
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_d4 .. :try_end_d7} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d4 .. :try_end_d7} :catch_83

    .line 422
    return v4

    .line 424
    :cond_d8
    :try_start_d8
    invoke-virtual {v11, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    .line 425
    .local v16, "overlayType":Ljava/lang/String;
    const-string/jumbo v10, "value"

    invoke-interface {v0, v9, v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 426
    .local v17, "value":Ljava/lang/String;
    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_106

    .line 427
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error: value missing at line "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getLineNumber()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_101
    .catchall {:try_start_d8 .. :try_end_101} :catchall_6f

    .line 428
    nop

    .line 438
    :try_start_102
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_105
    .catch Ljava/io/IOException; {:try_start_102 .. :try_end_105} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_102 .. :try_end_105} :catch_83

    .line 428
    return v4

    .line 430
    :cond_106
    :try_start_106
    const-string v10, "config"

    invoke-interface {v0, v9, v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 431
    .local v18, "config":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v15, p2

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v13, 0x3a

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object v15, v10

    invoke-direct/range {v13 .. v18}, Lcom/android/server/om/OverlayManagerShellCommand;->addOverlayValue(Landroid/content/om/FabricatedOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10
    :try_end_12b
    .catchall {:try_start_106 .. :try_end_12b} :catchall_6f

    if-eqz v10, :cond_132

    .line 433
    nop

    .line 438
    :try_start_12e
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 433
    return v4

    .line 436
    .end local v6    # "tagName":Ljava/lang/String;
    .end local v11    # "target":Ljava/lang/String;
    .end local v12    # "index":I
    .end local v16    # "overlayType":Ljava/lang/String;
    .end local v17    # "value":Ljava/lang/String;
    .end local v18    # "config":Ljava/lang/String;
    :cond_132
    :goto_132
    goto/16 :goto_41

    .line 402
    :cond_134
    nop

    .line 438
    .end local v0    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v7    # "type":I
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_138
    .catch Ljava/io/IOException; {:try_start_12e .. :try_end_138} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12e .. :try_end_138} :catch_83

    .line 444
    .end local v5    # "fis":Ljava/io/FileInputStream;
    nop

    .line 445
    return v10

    .line 394
    .restart local v5    # "fis":Ljava/io/FileInputStream;
    :goto_13a
    :try_start_13a
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_13d
    .catchall {:try_start_13a .. :try_end_13d} :catchall_13e

    goto :goto_143

    :catchall_13e
    move-exception v0

    move-object v7, v0

    :try_start_140
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "err":Ljava/io/PrintWriter;
    .end local v3    # "file":Ljava/io/File;
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerShellCommand;
    .end local p1    # "overlay":Landroid/content/om/FabricatedOverlay;
    .end local p2    # "targetPackage":Ljava/lang/String;
    .end local p3    # "filename":Ljava/lang/String;
    :goto_143
    throw v6
    :try_end_144
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_144} :catch_86
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_140 .. :try_end_144} :catch_83

    .line 441
    .end local v5    # "fis":Ljava/io/FileInputStream;
    .restart local v1    # "err":Ljava/io/PrintWriter;
    .restart local v3    # "file":Ljava/io/File;
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerShellCommand;
    .restart local p1    # "overlay":Landroid/content/om/FabricatedOverlay;
    .restart local p2    # "targetPackage":Ljava/lang/String;
    .restart local p3    # "filename":Ljava/lang/String;
    :goto_144
    nop

    .line 442
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V

    .line 443
    return v4

    .line 438
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_149
    nop

    .line 439
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 440
    return v4
.end method

.method private getMotoDevicePolicyManager()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 3

    .line 126
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    if-nez v0, :cond_10

    .line 127
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mContext:Landroid/content/Context;

    const-class v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 128
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object v0, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 130
    :cond_10
    iget-object v0, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mMotoDevicePolicyManager:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    return-object v0
.end method

.method private isNavigationModeRestricted()Z
    .registers 11

    .line 134
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getAllArgs()[Ljava/lang/String;

    move-result-object v0

    .line 135
    .local v0, "allArgs":[Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_a

    array-length v2, v0

    if-nez v2, :cond_b

    :cond_a
    goto :goto_3c

    .line 137
    :cond_b
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->getMotoDevicePolicyManager()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    move-result-object v2

    .line 138
    .local v2, "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    if-nez v2, :cond_12

    return v1

    .line 139
    :cond_12
    const-string v3, "disallow_navigation_mode"

    invoke-virtual {v2, v3}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1b

    .line 140
    return v1

    .line 143
    :cond_1b
    const-string v3, "com.android.internal.systemui.navbar.gestural"

    .line 144
    .local v3, "gestureMode":Ljava/lang/String;
    const-string v4, "com.android.internal.systemui.navbar.threebutton"

    .line 145
    .local v4, "threeButtonMode":Ljava/lang/String;
    array-length v5, v0

    move v6, v1

    :goto_21
    if-ge v6, v5, :cond_3b

    aget-object v7, v0, v6

    .line 146
    .local v7, "arg":Ljava/lang/String;
    const-string v8, "com.android.internal.systemui.navbar.gestural"

    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_2f

    return v9

    .line 147
    :cond_2f
    const-string v8, "com.android.internal.systemui.navbar.threebutton"

    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_38

    return v9

    .line 145
    .end local v7    # "arg":Ljava/lang/String;
    :cond_38
    add-int/lit8 v6, v6, 0x1

    goto :goto_21

    .line 149
    :cond_3b
    return v1

    .line 135
    .end local v2    # "motoDevicePolicyManager":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .end local v3    # "gestureMode":Ljava/lang/String;
    .end local v4    # "threeButtonMode":Ljava/lang/String;
    :goto_3c
    return v1
.end method

.method private printListOverlay(Ljava/io/PrintWriter;Landroid/content/om/OverlayInfo;)V
    .registers 6
    .param p1, "out"    # Ljava/io/PrintWriter;
    .param p2, "oi"    # Landroid/content/om/OverlayInfo;

    .line 259
    iget v0, p2, Landroid/content/om/OverlayInfo;->state:I

    packed-switch v0, :pswitch_data_20

    .line 268
    :pswitch_5
    const-string v0, "---"

    .local v0, "status":Ljava/lang/String;
    goto :goto_e

    .line 262
    .end local v0    # "status":Ljava/lang/String;
    :pswitch_8
    const-string v0, "[x]"

    .line 263
    .restart local v0    # "status":Ljava/lang/String;
    goto :goto_e

    .line 265
    .end local v0    # "status":Ljava/lang/String;
    :pswitch_b
    const-string v0, "[ ]"

    .line 266
    .restart local v0    # "status":Ljava/lang/String;
    nop

    .line 271
    :goto_e
    invoke-virtual {p2}, Landroid/content/om/OverlayInfo;->getOverlayIdentifier()Landroid/content/om/OverlayIdentifier;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 272
    return-void

    :pswitch_data_20
    .packed-switch 0x2
        :pswitch_b
        :pswitch_8
        :pswitch_5
        :pswitch_5
        :pswitch_8
    .end packed-switch
.end method

.method private runEnableDisable(Z)I
    .registers 9
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 275
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 277
    .local v0, "err":Ljava/io/PrintWriter;
    const/4 v1, 0x0

    .line 279
    .local v1, "userId":I
    :goto_5
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "opt":Ljava/lang/String;
    const/4 v4, 0x0

    if-eqz v2, :cond_42

    .line 280
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v2

    packed-switch v2, :pswitch_data_5e

    :cond_14
    goto :goto_1e

    :pswitch_15
    const-string v2, "--user"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_1f

    :goto_1e
    const/4 v4, -0x1

    :goto_1f
    packed-switch v4, :pswitch_data_64

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error: Unknown option: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 286
    const/4 v2, 0x1

    return v2

    .line 282
    :pswitch_38
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v1

    .line 283
    nop

    .line 287
    goto :goto_5

    .line 290
    :cond_42
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/content/om/OverlayIdentifier;->fromString(Ljava/lang/String;)Landroid/content/om/OverlayIdentifier;

    move-result-object v2

    .line 291
    .local v2, "overlay":Landroid/content/om/OverlayIdentifier;
    iget-object v5, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    new-instance v6, Landroid/content/om/OverlayManagerTransaction$Builder;

    invoke-direct {v6}, Landroid/content/om/OverlayManagerTransaction$Builder;-><init>()V

    .line 292
    invoke-virtual {v6, v2, p1, v1}, Landroid/content/om/OverlayManagerTransaction$Builder;->setEnabled(Landroid/content/om/OverlayIdentifier;ZI)Landroid/content/om/OverlayManagerTransaction$Builder;

    move-result-object v6

    .line 293
    invoke-virtual {v6}, Landroid/content/om/OverlayManagerTransaction$Builder;->build()Landroid/content/om/OverlayManagerTransaction;

    move-result-object v6

    .line 291
    invoke-interface {v5, v6}, Landroid/content/om/IOverlayManager;->commit(Landroid/content/om/OverlayManagerTransaction;)V

    .line 294
    return v4

    nop

    :pswitch_data_5e
    .packed-switch 0x4f7b216b
        :pswitch_15
    .end packed-switch

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_38
    .end packed-switch
.end method

.method private runEnableExclusive()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 483
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 485
    .local v0, "err":Ljava/io/PrintWriter;
    const/4 v1, 0x0

    .line 486
    .local v1, "userId":I
    const/4 v2, 0x0

    .line 488
    .local v2, "inCategory":Z
    :goto_6
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "opt":Ljava/lang/String;
    const/4 v5, 0x1

    if-eqz v3, :cond_4f

    .line 489
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_66

    :cond_15
    goto :goto_2a

    :sswitch_16
    const-string v3, "--user"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    const/4 v3, 0x0

    goto :goto_2b

    :sswitch_20
    const-string v3, "--category"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    move v3, v5

    goto :goto_2b

    :goto_2a
    const/4 v3, -0x1

    :goto_2b
    packed-switch v3, :pswitch_data_70

    .line 497
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error: Unknown option: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 498
    return v5

    .line 494
    :pswitch_43
    const/4 v2, 0x1

    .line 495
    goto :goto_4e

    .line 491
    :pswitch_45
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v1

    .line 492
    nop

    .line 499
    :goto_4e
    goto :goto_6

    .line 501
    :cond_4f
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 502
    .local v3, "overlay":Ljava/lang/String;
    if-eqz v2, :cond_5d

    .line 503
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v3, v1}, Landroid/content/om/IOverlayManager;->setEnabledExclusiveInCategory(Ljava/lang/String;I)Z

    move-result v6

    xor-int/2addr v5, v6

    return v5

    .line 505
    :cond_5d
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v3, v5, v1}, Landroid/content/om/IOverlayManager;->setEnabledExclusive(Ljava/lang/String;ZI)Z

    move-result v6

    xor-int/2addr v5, v6

    return v5

    nop

    :sswitch_data_66
    .sparse-switch
        0x3f3229e -> :sswitch_20
        0x4f7b216b -> :sswitch_16
    .end sparse-switch

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_45
        :pswitch_43
    .end packed-switch
.end method

.method private runFabricate()I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 306
    move-object/from16 v6, p0

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v7

    .line 307
    .local v7, "err":Ljava/io/PrintWriter;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_13

    .line 308
    const-string v0, "Error: must be root to fabricate overlays through the shell"

    invoke-virtual {v7, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 309
    return v8

    .line 312
    :cond_13
    const/4 v0, 0x0

    .line 313
    .local v0, "userId":I
    const-string v1, ""

    .line 314
    .local v1, "targetPackage":Ljava/lang/String;
    const-string v2, ""

    .line 315
    .local v2, "targetOverlayable":Ljava/lang/String;
    const-string v3, ""

    .line 316
    .local v3, "name":Ljava/lang/String;
    const/4 v4, 0x0

    .line 318
    .local v4, "filename":Ljava/lang/String;
    const/4 v5, 0x0

    move v9, v0

    move-object v10, v1

    move-object v11, v2

    move-object v12, v3

    move-object v13, v4

    move-object v14, v5

    .line 319
    .end local v0    # "userId":I
    .end local v1    # "targetPackage":Ljava/lang/String;
    .end local v2    # "targetOverlayable":Ljava/lang/String;
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "filename":Ljava/lang/String;
    .local v9, "userId":I
    .local v10, "targetPackage":Ljava/lang/String;
    .local v11, "targetOverlayable":Ljava/lang/String;
    .local v12, "name":Ljava/lang/String;
    .local v13, "filename":Ljava/lang/String;
    .local v14, "config":Ljava/lang/String;
    :goto_22
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .local v15, "opt":Ljava/lang/String;
    const/16 v16, 0x0

    if-eqz v0, :cond_b6

    .line 320
    invoke-virtual {v15}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_134

    :cond_32
    goto :goto_73

    :sswitch_33
    const-string v0, "--target"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    move/from16 v16, v8

    goto :goto_75

    :sswitch_3e
    const-string v0, "--user"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_75

    :sswitch_47
    const-string v0, "--name"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const/16 v16, 0x3

    goto :goto_75

    :sswitch_52
    const-string v0, "--file"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const/16 v16, 0x4

    goto :goto_75

    :sswitch_5d
    const-string v0, "--config"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const/16 v16, 0x5

    goto :goto_75

    :sswitch_68
    const-string v0, "--target-name"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const/16 v16, 0x2

    goto :goto_75

    :goto_73
    const/16 v16, -0x1

    :goto_75
    packed-switch v16, :pswitch_data_14e

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: Unknown option: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 341
    return v8

    .line 337
    :pswitch_8d
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 338
    .end local v14    # "config":Ljava/lang/String;
    .local v0, "config":Ljava/lang/String;
    move-object v14, v0

    goto :goto_b4

    .line 334
    .end local v0    # "config":Ljava/lang/String;
    .restart local v14    # "config":Ljava/lang/String;
    :pswitch_93
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 335
    .end local v13    # "filename":Ljava/lang/String;
    .local v0, "filename":Ljava/lang/String;
    move-object v13, v0

    goto :goto_b4

    .line 331
    .end local v0    # "filename":Ljava/lang/String;
    .restart local v13    # "filename":Ljava/lang/String;
    :pswitch_99
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 332
    .end local v12    # "name":Ljava/lang/String;
    .local v0, "name":Ljava/lang/String;
    move-object v12, v0

    goto :goto_b4

    .line 328
    .end local v0    # "name":Ljava/lang/String;
    .restart local v12    # "name":Ljava/lang/String;
    :pswitch_9f
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 329
    .end local v11    # "targetOverlayable":Ljava/lang/String;
    .local v0, "targetOverlayable":Ljava/lang/String;
    move-object v11, v0

    goto :goto_b4

    .line 325
    .end local v0    # "targetOverlayable":Ljava/lang/String;
    .restart local v11    # "targetOverlayable":Ljava/lang/String;
    :pswitch_a5
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 326
    .end local v10    # "targetPackage":Ljava/lang/String;
    .local v0, "targetPackage":Ljava/lang/String;
    move-object v10, v0

    goto :goto_b4

    .line 322
    .end local v0    # "targetPackage":Ljava/lang/String;
    .restart local v10    # "targetPackage":Ljava/lang/String;
    :pswitch_ab
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v0

    .line 323
    .end local v9    # "userId":I
    .local v0, "userId":I
    move v9, v0

    .line 342
    .end local v0    # "userId":I
    .restart local v9    # "userId":I
    :goto_b4
    goto/16 :goto_22

    .line 345
    :cond_b6
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 346
    const-string v0, "Error: Missing required arg \'--name\'"

    invoke-virtual {v7, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 347
    return v8

    .line 350
    :cond_c2
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ce

    .line 351
    const-string v0, "Error: Missing required arg \'--target\'"

    invoke-virtual {v7, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    return v8

    .line 354
    :cond_ce
    if-eqz v13, :cond_dc

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getRemainingArgsCount()I

    move-result v0

    if-lez v0, :cond_dc

    .line 355
    const-string v0, "Error: When passing --file don\'t pass resource name, type, and value as well"

    invoke-virtual {v7, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 357
    return v8

    .line 359
    :cond_dc
    const-string v17, "com.android.shell"

    .line 360
    .local v17, "overlayPackageName":Ljava/lang/String;
    new-instance v0, Landroid/content/om/FabricatedOverlay;

    invoke-direct {v0, v12, v10}, Landroid/content/om/FabricatedOverlay;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v0

    .line 361
    .local v5, "overlay":Landroid/content/om/FabricatedOverlay;
    invoke-virtual {v5, v11}, Landroid/content/om/FabricatedOverlay;->setTargetOverlayable(Ljava/lang/String;)V

    .line 362
    const-string v0, "com.android.shell"

    invoke-virtual {v5, v0}, Landroid/content/om/FabricatedOverlay;->setOwningPackage(Ljava/lang/String;)V

    .line 363
    if-eqz v13, :cond_f9

    .line 364
    invoke-direct {v6, v5, v10, v13}, Lcom/android/server/om/OverlayManagerShellCommand;->addOverlayValuesFromXml(Landroid/content/om/FabricatedOverlay;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 365
    .local v0, "result":I
    if-eqz v0, :cond_f5

    .line 366
    return v0

    .line 365
    :cond_f5
    nop

    .line 368
    .end local v0    # "result":I
    move-object/from16 v21, v5

    goto :goto_11e

    .line 369
    :cond_f9
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v18

    .line 370
    .local v18, "resourceName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v19

    .line 371
    .local v19, "typeStr":Ljava/lang/String;
    const-string v0, " "

    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v20

    .line 372
    .local v20, "strData":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object v1, v5

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    move-object/from16 v21, v5

    .end local v5    # "overlay":Landroid/content/om/FabricatedOverlay;
    .local v21, "overlay":Landroid/content/om/FabricatedOverlay;
    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/android/server/om/OverlayManagerShellCommand;->addOverlayValue(Landroid/content/om/FabricatedOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_11e

    .line 373
    return v8

    .line 377
    .end local v18    # "resourceName":Ljava/lang/String;
    .end local v19    # "typeStr":Ljava/lang/String;
    .end local v20    # "strData":Ljava/lang/String;
    :cond_11e
    :goto_11e
    iget-object v0, v6, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    new-instance v1, Landroid/content/om/OverlayManagerTransaction$Builder;

    invoke-direct {v1}, Landroid/content/om/OverlayManagerTransaction$Builder;-><init>()V

    .line 378
    move-object/from16 v2, v21

    .end local v21    # "overlay":Landroid/content/om/FabricatedOverlay;
    .local v2, "overlay":Landroid/content/om/FabricatedOverlay;
    invoke-virtual {v1, v2}, Landroid/content/om/OverlayManagerTransaction$Builder;->registerFabricatedOverlay(Landroid/content/om/FabricatedOverlay;)Landroid/content/om/OverlayManagerTransaction$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/om/OverlayManagerTransaction$Builder;->build()Landroid/content/om/OverlayManagerTransaction;

    move-result-object v1

    .line 377
    invoke-interface {v0, v1}, Landroid/content/om/IOverlayManager;->commit(Landroid/content/om/OverlayManagerTransaction;)V

    .line 379
    return v16

    nop

    :sswitch_data_134
    .sparse-switch
        -0x37c14c59 -> :sswitch_68
        0x3e4cd0e2 -> :sswitch_5d
        0x4f742b1c -> :sswitch_52
        0x4f77b02b -> :sswitch_47
        0x4f7b216b -> :sswitch_3e
        0x5a8bbf31 -> :sswitch_33
    .end sparse-switch

    :pswitch_data_14e
    .packed-switch 0x0
        :pswitch_ab
        :pswitch_a5
        :pswitch_9f
        :pswitch_99
        :pswitch_93
        :pswitch_8d
    .end packed-switch
.end method

.method private runList()I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 201
    .local v0, "out":Ljava/io/PrintWriter;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 203
    .local v1, "err":Ljava/io/PrintWriter;
    const/4 v2, 0x0

    .line 205
    .local v2, "userId":I
    :goto_9
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "opt":Ljava/lang/String;
    const/4 v5, 0x0

    if-eqz v3, :cond_46

    .line 206
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v3

    packed-switch v3, :pswitch_data_b8

    :cond_18
    goto :goto_22

    :pswitch_19
    const-string v3, "--user"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    goto :goto_23

    :goto_22
    const/4 v5, -0x1

    :goto_23
    packed-switch v5, :pswitch_data_be

    .line 211
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: Unknown option: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 212
    const/4 v3, 0x1

    return v3

    .line 208
    :pswitch_3c
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v2

    .line 209
    nop

    .line 213
    goto :goto_9

    .line 216
    :cond_46
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v3

    .line 217
    .local v3, "packageName":Ljava/lang/String;
    if-eqz v3, :cond_7c

    .line 218
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v3, v2}, Landroid/content/om/IOverlayManager;->getOverlayInfosForTarget(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v6

    .line 222
    .local v6, "overlaysForTarget":Ljava/util/List;, "Ljava/util/List<Landroid/content/om/OverlayInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_64

    .line 223
    iget-object v7, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v7, v3, v2}, Landroid/content/om/IOverlayManager;->getOverlayInfo(Ljava/lang/String;I)Landroid/content/om/OverlayInfo;

    move-result-object v7

    .line 224
    .local v7, "info":Landroid/content/om/OverlayInfo;
    if-eqz v7, :cond_63

    .line 225
    invoke-direct {p0, v0, v7}, Lcom/android/server/om/OverlayManagerShellCommand;->printListOverlay(Ljava/io/PrintWriter;Landroid/content/om/OverlayInfo;)V

    .line 227
    :cond_63
    return v5

    .line 230
    .end local v7    # "info":Landroid/content/om/OverlayInfo;
    :cond_64
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 233
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 234
    .local v7, "n":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_6c
    if-ge v8, v7, :cond_7a

    .line 235
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/om/OverlayInfo;

    invoke-direct {p0, v0, v9}, Lcom/android/server/om/OverlayManagerShellCommand;->printListOverlay(Ljava/io/PrintWriter;Landroid/content/om/OverlayInfo;)V

    .line 234
    add-int/lit8 v8, v8, 0x1

    goto :goto_6c

    :cond_7a
    nop

    .line 238
    .end local v8    # "i":I
    return v5

    .line 242
    .end local v6    # "overlaysForTarget":Ljava/util/List;, "Ljava/util/List<Landroid/content/om/OverlayInfo;>;"
    .end local v7    # "n":I
    :cond_7c
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v2}, Landroid/content/om/IOverlayManager;->getAllOverlays(I)Ljava/util/Map;

    move-result-object v6

    .line 243
    .local v6, "allOverlays":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/content/om/OverlayInfo;>;>;"
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_8a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 244
    .local v8, "targetPackageName":Ljava/lang/String;
    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 246
    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 247
    .local v9, "overlaysForTarget":Ljava/util/List;, "Ljava/util/List<Landroid/content/om/OverlayInfo;>;"
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    .line 248
    .local v10, "n":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_a4
    if-ge v11, v10, :cond_b2

    .line 249
    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/om/OverlayInfo;

    invoke-direct {p0, v0, v12}, Lcom/android/server/om/OverlayManagerShellCommand;->printListOverlay(Ljava/io/PrintWriter;Landroid/content/om/OverlayInfo;)V

    .line 248
    add-int/lit8 v11, v11, 0x1

    goto :goto_a4

    :cond_b2
    nop

    .line 251
    .end local v11    # "i":I
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    .line 252
    .end local v8    # "targetPackageName":Ljava/lang/String;
    .end local v9    # "overlaysForTarget":Ljava/util/List;, "Ljava/util/List<Landroid/content/om/OverlayInfo;>;"
    .end local v10    # "n":I
    goto :goto_8a

    .line 254
    :cond_b7
    return v5

    :pswitch_data_b8
    .packed-switch 0x4f7b216b
        :pswitch_19
    .end packed-switch

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_3c
    .end packed-switch
.end method

.method private runLookup()I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 537
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 538
    .local v1, "out":Ljava/io/PrintWriter;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    .line 540
    .local v2, "err":Ljava/io/PrintWriter;
    const/4 v0, 0x0

    .line 541
    .local v0, "userId":I
    const/4 v3, 0x0

    move v4, v3

    move v3, v0

    .line 543
    .end local v0    # "userId":I
    .local v3, "userId":I
    .local v4, "verbose":Z
    :goto_c
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .local v5, "opt":Ljava/lang/String;
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_56

    .line 544
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b2

    :cond_1c
    goto :goto_30

    :sswitch_1d
    const-string v0, "--verbose"

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    move v6, v7

    goto :goto_31

    :sswitch_27
    const-string v0, "--user"

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_31

    :goto_30
    const/4 v6, -0x1

    :goto_31
    packed-switch v6, :pswitch_data_1bc

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error: Unknown option: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 553
    return v7

    .line 549
    :pswitch_49
    const/4 v0, 0x1

    .line 550
    .end local v4    # "verbose":Z
    .local v0, "verbose":Z
    move v4, v0

    goto :goto_55

    .line 546
    .end local v0    # "verbose":Z
    .restart local v4    # "verbose":Z
    :pswitch_4c
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v0

    .line 547
    .end local v3    # "userId":I
    .local v0, "userId":I
    move v3, v0

    .line 554
    .end local v0    # "userId":I
    .restart local v3    # "userId":I
    :goto_55
    goto :goto_c

    .line 557
    :cond_56
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v8

    .line 559
    .local v8, "packageToLoad":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v9

    .line 560
    .local v9, "fullyQualifiedResourceName":Ljava/lang/String;
    const-string v0, "(.*?):(.*?)/(.*?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    .line 561
    .local v10, "regex":Ljava/util/regex/Pattern;
    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 562
    .local v11, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_74

    .line 563
    const-string v0, "Error: bad resource name, doesn\'t match package:type/name"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 564
    return v7

    .line 569
    :cond_74
    move-object/from16 v12, p0

    :try_start_76
    iget-object v0, v12, Lcom/android/server/om/OverlayManagerShellCommand;->mContext:Landroid/content/Context;

    .line 570
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v13

    invoke-virtual {v0, v13, v6}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 571
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 572
    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0
    :try_end_88
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_76 .. :try_end_88} :catch_198

    move-object v13, v0

    .line 577
    .local v13, "res":Landroid/content/res/Resources;
    nop

    .line 578
    invoke-virtual {v13}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v14

    .line 580
    .local v14, "assets":Landroid/content/res/AssetManager;
    :try_start_8e
    invoke-virtual {v14, v7}, Landroid/content/res/AssetManager;->setResourceResolutionLoggingEnabled(Z)V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_18e

    .line 584
    :try_start_91
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 585
    .local v0, "value":Landroid/util/TypedValue;
    invoke-virtual {v13, v9, v0, v6}, Landroid/content/res/Resources;->getValue(Ljava/lang/String;Landroid/util/TypedValue;Z)V

    .line 586
    invoke-virtual {v0}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v15

    .line 587
    .local v15, "valueString":Ljava/lang/CharSequence;
    invoke-virtual {v14}, Landroid/content/res/AssetManager;->getLastResourceResolution()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .line 589
    .local v17, "resolution":Ljava/lang/String;
    invoke-virtual {v13, v9, v0, v7}, Landroid/content/res/Resources;->getValue(Ljava/lang/String;Landroid/util/TypedValue;Z)V

    .line 590
    invoke-virtual {v0}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v16
    :try_end_aa
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_91 .. :try_end_aa} :catch_100
    .catchall {:try_start_91 .. :try_end_aa} :catchall_f9

    move-object/from16 v18, v16

    .line 592
    .local v18, "resolvedString":Ljava/lang/CharSequence;
    if-eqz v4, :cond_bf

    .line 593
    move-object/from16 v7, v17

    .end local v17    # "resolution":Ljava/lang/String;
    .local v7, "resolution":Ljava/lang/String;
    :try_start_b0
    invoke-virtual {v1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_b3
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_b0 .. :try_end_b3} :catch_bb
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b4

    goto :goto_c1

    .line 633
    .end local v0    # "value":Landroid/util/TypedValue;
    .end local v7    # "resolution":Ljava/lang/String;
    .end local v15    # "valueString":Ljava/lang/CharSequence;
    .end local v18    # "resolvedString":Ljava/lang/CharSequence;
    :catchall_b4
    move-exception v0

    move/from16 v21, v4

    move-object/from16 v19, v5

    goto/16 :goto_193

    .line 602
    :catch_bb
    move-exception v0

    move-object/from16 v19, v5

    goto :goto_103

    .line 592
    .restart local v0    # "value":Landroid/util/TypedValue;
    .restart local v15    # "valueString":Ljava/lang/CharSequence;
    .restart local v17    # "resolution":Ljava/lang/String;
    .restart local v18    # "resolvedString":Ljava/lang/CharSequence;
    :cond_bf
    move-object/from16 v7, v17

    .line 596
    .end local v17    # "resolution":Ljava/lang/String;
    .restart local v7    # "resolution":Ljava/lang/String;
    :goto_c1
    move-object/from16 v6, v18

    .end local v18    # "resolvedString":Ljava/lang/CharSequence;
    .local v6, "resolvedString":Ljava/lang/CharSequence;
    :try_start_c3
    invoke-interface {v15, v6}, Ljava/lang/CharSequence;->equals(Ljava/lang/Object;)Z

    move-result v18
    :try_end_c7
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_c3 .. :try_end_c7} :catch_100
    .catchall {:try_start_c3 .. :try_end_c7} :catchall_f9

    if-eqz v18, :cond_d1

    .line 597
    :try_start_c9
    invoke-virtual {v1, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_cc
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_c9 .. :try_end_cc} :catch_bb
    .catchall {:try_start_c9 .. :try_end_cc} :catchall_b4

    move-object/from16 v18, v0

    move-object/from16 v19, v5

    goto :goto_ec

    .line 599
    :cond_d1
    move-object/from16 v18, v0

    .end local v0    # "value":Landroid/util/TypedValue;
    .local v18, "value":Landroid/util/TypedValue;
    :try_start_d3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    :try_end_db
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_d3 .. :try_end_db} :catch_100
    .catchall {:try_start_d3 .. :try_end_db} :catchall_f9

    move-object/from16 v19, v5

    .end local v5    # "opt":Ljava/lang/String;
    .local v19, "opt":Ljava/lang/String;
    :try_start_dd
    const-string v5, " -> "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_ec
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_dd .. :try_end_ec} :catch_f7
    .catchall {:try_start_dd .. :try_end_ec} :catchall_f2

    .line 601
    :goto_ec
    nop

    .line 633
    const/4 v5, 0x0

    invoke-virtual {v14, v5}, Landroid/content/res/AssetManager;->setResourceResolutionLoggingEnabled(Z)V

    .line 601
    return v5

    .line 633
    .end local v6    # "resolvedString":Ljava/lang/CharSequence;
    .end local v7    # "resolution":Ljava/lang/String;
    .end local v15    # "valueString":Ljava/lang/CharSequence;
    .end local v18    # "value":Landroid/util/TypedValue;
    :catchall_f2
    move-exception v0

    move/from16 v21, v4

    goto/16 :goto_193

    .line 602
    :catch_f7
    move-exception v0

    goto :goto_103

    .line 633
    .end local v19    # "opt":Ljava/lang/String;
    .restart local v5    # "opt":Ljava/lang/String;
    :catchall_f9
    move-exception v0

    move-object/from16 v19, v5

    move/from16 v21, v4

    .end local v5    # "opt":Ljava/lang/String;
    .restart local v19    # "opt":Ljava/lang/String;
    goto/16 :goto_193

    .line 602
    .end local v19    # "opt":Ljava/lang/String;
    .restart local v5    # "opt":Ljava/lang/String;
    :catch_100
    move-exception v0

    move-object/from16 v19, v5

    .line 609
    .end local v5    # "opt":Ljava/lang/String;
    .restart local v19    # "opt":Ljava/lang/String;
    :goto_103
    const/4 v5, 0x1

    :try_start_104
    invoke-virtual {v11, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 610
    .local v0, "pkg":Ljava/lang/String;
    const/4 v5, 0x2

    invoke-virtual {v11, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    .line 611
    .local v5, "type":Ljava/lang/String;
    const/4 v6, 0x3

    invoke-virtual {v11, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    .line 612
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v13, v6, v5, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 613
    .local v7, "resid":I
    if-eqz v7, :cond_166

    .line 616
    invoke-virtual {v13, v7}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v15
    :try_end_11c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_104 .. :try_end_11c} :catch_162
    .catchall {:try_start_104 .. :try_end_11c} :catchall_15e

    .line 617
    .local v15, "array":Landroid/content/res/TypedArray;
    if-eqz v4, :cond_12c

    .line 618
    move-object/from16 v18, v0

    .end local v0    # "pkg":Ljava/lang/String;
    .local v18, "pkg":Ljava/lang/String;
    :try_start_120
    invoke-virtual {v14}, Landroid/content/res/AssetManager;->getLastResourceResolution()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_127
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_120 .. :try_end_127} :catch_128
    .catchall {:try_start_120 .. :try_end_127} :catchall_f2

    goto :goto_12e

    .line 627
    .end local v5    # "type":Ljava/lang/String;
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "resid":I
    .end local v15    # "array":Landroid/content/res/TypedArray;
    .end local v18    # "pkg":Ljava/lang/String;
    :catch_128
    move-exception v0

    move/from16 v21, v4

    goto :goto_172

    .line 617
    .restart local v0    # "pkg":Ljava/lang/String;
    .restart local v5    # "type":Ljava/lang/String;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "resid":I
    .restart local v15    # "array":Landroid/content/res/TypedArray;
    :cond_12c
    move-object/from16 v18, v0

    .line 620
    .end local v0    # "pkg":Ljava/lang/String;
    .restart local v18    # "pkg":Ljava/lang/String;
    :goto_12e
    :try_start_12e
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V
    :try_end_133
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_12e .. :try_end_133} :catch_162
    .catchall {:try_start_12e .. :try_end_133} :catchall_15e

    .line 621
    .local v0, "tv":Landroid/util/TypedValue;
    const/16 v20, 0x0

    move/from16 v21, v4

    move/from16 v4, v20

    .local v4, "i":I
    .local v21, "verbose":Z
    :goto_139
    move-object/from16 v20, v5

    .end local v5    # "type":Ljava/lang/String;
    .local v20, "type":Ljava/lang/String;
    :try_start_13b
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_154

    .line 622
    invoke-virtual {v15, v4, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 623
    invoke-virtual {v0}, Landroid/util/TypedValue;->coerceToString()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 621
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, v20

    goto :goto_139

    .line 633
    .end local v0    # "tv":Landroid/util/TypedValue;
    .end local v4    # "i":I
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "resid":I
    .end local v15    # "array":Landroid/content/res/TypedArray;
    .end local v18    # "pkg":Ljava/lang/String;
    .end local v20    # "type":Ljava/lang/String;
    :catchall_150
    move-exception v0

    goto :goto_193

    .line 627
    :catch_152
    move-exception v0

    goto :goto_172

    .line 621
    .restart local v0    # "tv":Landroid/util/TypedValue;
    .restart local v4    # "i":I
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "resid":I
    .restart local v15    # "array":Landroid/content/res/TypedArray;
    .restart local v18    # "pkg":Ljava/lang/String;
    .restart local v20    # "type":Ljava/lang/String;
    :cond_154
    nop

    .line 625
    .end local v4    # "i":I
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_158
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_13b .. :try_end_158} :catch_152
    .catchall {:try_start_13b .. :try_end_158} :catchall_150

    .line 626
    nop

    .line 633
    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/content/res/AssetManager;->setResourceResolutionLoggingEnabled(Z)V

    .line 626
    return v4

    .line 633
    .end local v0    # "tv":Landroid/util/TypedValue;
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "resid":I
    .end local v15    # "array":Landroid/content/res/TypedArray;
    .end local v18    # "pkg":Ljava/lang/String;
    .end local v20    # "type":Ljava/lang/String;
    .end local v21    # "verbose":Z
    .local v4, "verbose":Z
    :catchall_15e
    move-exception v0

    move/from16 v21, v4

    .end local v4    # "verbose":Z
    .restart local v21    # "verbose":Z
    goto :goto_193

    .line 627
    .end local v21    # "verbose":Z
    .restart local v4    # "verbose":Z
    :catch_162
    move-exception v0

    move/from16 v21, v4

    .end local v4    # "verbose":Z
    .restart local v21    # "verbose":Z
    goto :goto_172

    .line 614
    .end local v21    # "verbose":Z
    .local v0, "pkg":Ljava/lang/String;
    .restart local v4    # "verbose":Z
    .restart local v5    # "type":Ljava/lang/String;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "resid":I
    :cond_166
    move-object/from16 v18, v0

    move/from16 v21, v4

    move-object/from16 v20, v5

    .end local v0    # "pkg":Ljava/lang/String;
    .end local v4    # "verbose":Z
    .end local v5    # "type":Ljava/lang/String;
    .restart local v18    # "pkg":Ljava/lang/String;
    .restart local v20    # "type":Ljava/lang/String;
    .restart local v21    # "verbose":Z
    :try_start_16c
    new-instance v0, Landroid/content/res/Resources$NotFoundException;

    invoke-direct {v0}, Landroid/content/res/Resources$NotFoundException;-><init>()V

    .end local v1    # "out":Ljava/io/PrintWriter;
    .end local v2    # "err":Ljava/io/PrintWriter;
    .end local v3    # "userId":I
    .end local v8    # "packageToLoad":Ljava/lang/String;
    .end local v9    # "fullyQualifiedResourceName":Ljava/lang/String;
    .end local v10    # "regex":Ljava/util/regex/Pattern;
    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .end local v13    # "res":Landroid/content/res/Resources;
    .end local v14    # "assets":Landroid/content/res/AssetManager;
    .end local v19    # "opt":Ljava/lang/String;
    .end local v21    # "verbose":Z
    .end local p0    # "this":Lcom/android/server/om/OverlayManagerShellCommand;
    throw v0
    :try_end_172
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_16c .. :try_end_172} :catch_152
    .catchall {:try_start_16c .. :try_end_172} :catchall_150

    .line 627
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "resid":I
    .end local v18    # "pkg":Ljava/lang/String;
    .end local v20    # "type":Ljava/lang/String;
    .restart local v1    # "out":Ljava/io/PrintWriter;
    .restart local v2    # "err":Ljava/io/PrintWriter;
    .restart local v3    # "userId":I
    .restart local v8    # "packageToLoad":Ljava/lang/String;
    .restart local v9    # "fullyQualifiedResourceName":Ljava/lang/String;
    .restart local v10    # "regex":Ljava/util/regex/Pattern;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v13    # "res":Landroid/content/res/Resources;
    .restart local v14    # "assets":Landroid/content/res/AssetManager;
    .restart local v19    # "opt":Ljava/lang/String;
    .restart local v21    # "verbose":Z
    .restart local p0    # "this":Lcom/android/server/om/OverlayManagerShellCommand;
    :goto_172
    nop

    .line 629
    .local v0, "e":Landroid/content/res/Resources$NotFoundException;
    :try_start_173
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: failed to get the resource "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_187
    .catchall {:try_start_173 .. :try_end_187} :catchall_150

    .line 630
    nop

    .line 633
    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/content/res/AssetManager;->setResourceResolutionLoggingEnabled(Z)V

    .line 630
    const/4 v4, 0x1

    return v4

    .line 633
    .end local v0    # "e":Landroid/content/res/Resources$NotFoundException;
    .end local v19    # "opt":Ljava/lang/String;
    .end local v21    # "verbose":Z
    .restart local v4    # "verbose":Z
    .local v5, "opt":Ljava/lang/String;
    :catchall_18e
    move-exception v0

    move/from16 v21, v4

    move-object/from16 v19, v5

    .end local v4    # "verbose":Z
    .end local v5    # "opt":Ljava/lang/String;
    .restart local v19    # "opt":Ljava/lang/String;
    .restart local v21    # "verbose":Z
    :goto_193
    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/content/res/AssetManager;->setResourceResolutionLoggingEnabled(Z)V

    .line 634
    throw v0

    .line 573
    .end local v13    # "res":Landroid/content/res/Resources;
    .end local v14    # "assets":Landroid/content/res/AssetManager;
    .end local v19    # "opt":Ljava/lang/String;
    .end local v21    # "verbose":Z
    .restart local v4    # "verbose":Z
    .restart local v5    # "opt":Ljava/lang/String;
    :catch_198
    move-exception v0

    move/from16 v21, v4

    move-object/from16 v19, v5

    .line 574
    .end local v4    # "verbose":Z
    .end local v5    # "opt":Ljava/lang/String;
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .restart local v19    # "opt":Ljava/lang/String;
    .restart local v21    # "verbose":Z
    nop

    .line 575
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 574
    const-string v5, "Error: failed to get resources for package %s for user %d"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 576
    const/4 v4, 0x1

    return v4

    nop

    :sswitch_data_1b2
    .sparse-switch
        0x4f7b216b -> :sswitch_27
        0x6789dfe2 -> :sswitch_1d
    .end sparse-switch

    :pswitch_data_1bc
    .packed-switch 0x0
        :pswitch_4c
        :pswitch_49
    .end packed-switch
.end method

.method private runPartitionOrder()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 299
    .local v0, "out":Ljava/io/PrintWriter;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Partition order (low to high priority): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v2}, Landroid/content/om/IOverlayManager;->getPartitionOrder()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Established by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v2}, Landroid/content/om/IOverlayManager;->isDefaultPartitionOrder()Z

    move-result v2

    if-eqz v2, :cond_33

    const-string v2, "default"

    goto :goto_35

    .line 301
    :cond_33
    const-string v2, "/product/overlay/partition_order.xml"

    :goto_35
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 302
    const/4 v1, 0x0

    return v1
.end method

.method private runSetPriority()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 510
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 512
    .local v0, "err":Ljava/io/PrintWriter;
    const/4 v1, 0x0

    .line 514
    .local v1, "userId":I
    :goto_5
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "opt":Ljava/lang/String;
    const/4 v4, 0x1

    if-eqz v2, :cond_42

    .line 515
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v2

    packed-switch v2, :pswitch_data_74

    :cond_14
    goto :goto_1f

    :pswitch_15
    const-string v2, "--user"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x0

    goto :goto_20

    :goto_1f
    const/4 v2, -0x1

    :goto_20
    packed-switch v2, :pswitch_data_7a

    .line 520
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: Unknown option: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 521
    return v4

    .line 517
    :pswitch_38
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v1

    .line 518
    nop

    .line 522
    goto :goto_5

    .line 525
    :cond_42
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 526
    .local v2, "packageName":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 527
    .local v5, "newParentPackageName":Ljava/lang/String;
    const-string/jumbo v6, "highest"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5b

    .line 528
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v2, v1}, Landroid/content/om/IOverlayManager;->setHighestPriority(Ljava/lang/String;I)Z

    move-result v6

    xor-int/2addr v4, v6

    return v4

    .line 529
    :cond_5b
    const-string/jumbo v6, "lowest"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 530
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v2, v1}, Landroid/content/om/IOverlayManager;->setLowestPriority(Ljava/lang/String;I)Z

    move-result v6

    xor-int/2addr v4, v6

    return v4

    .line 532
    :cond_6c
    iget-object v6, p0, Lcom/android/server/om/OverlayManagerShellCommand;->mInterface:Landroid/content/om/IOverlayManager;

    invoke-interface {v6, v2, v5, v1}, Landroid/content/om/IOverlayManager;->setPriority(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v6

    xor-int/2addr v4, v6

    return v4

    :pswitch_data_74
    .packed-switch 0x4f7b216b
        :pswitch_15
    .end packed-switch

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_38
    .end packed-switch
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 7
    .param p1, "cmd"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 87
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->isNavigationModeRestricted()Z

    move-result v0

    if-nez v0, :cond_d8

    .line 91
    if-nez p1, :cond_d

    .line 92
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 94
    :cond_d
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 96
    .local v0, "err":Ljava/io/PrintWriter;
    const/4 v1, -0x1

    :try_start_12
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v2, :sswitch_data_e0

    :cond_1b
    goto :goto_76

    :sswitch_1c
    const-string v2, "fabricate"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x6

    goto :goto_77

    .line 118
    :catch_26
    move-exception v2

    goto/16 :goto_a7

    .line 116
    :catch_29
    move-exception v2

    goto/16 :goto_bd

    .line 96
    :sswitch_2c
    const-string v2, "disable"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x2

    goto :goto_77

    :sswitch_36
    const-string/jumbo v2, "partition-order"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x7

    goto :goto_77

    :sswitch_41
    const-string/jumbo v2, "list"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    move v2, v4

    goto :goto_77

    :sswitch_4c
    const-string v2, "enable-exclusive"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x3

    goto :goto_77

    :sswitch_56
    const-string/jumbo v2, "lookup"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x5

    goto :goto_77

    :sswitch_61
    const-string v2, "enable"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    move v2, v3

    goto :goto_77

    :sswitch_6b
    const-string/jumbo v2, "set-priority"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/4 v2, 0x4

    goto :goto_77

    :goto_76
    move v2, v1

    :goto_77
    packed-switch v2, :pswitch_data_102

    .line 114
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 112
    :pswitch_7f
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runPartitionOrder()I

    move-result v1

    return v1

    .line 110
    :pswitch_84
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runFabricate()I

    move-result v1

    return v1

    .line 108
    :pswitch_89
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runLookup()I

    move-result v1

    return v1

    .line 106
    :pswitch_8e
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runSetPriority()I

    move-result v1

    return v1

    .line 104
    :pswitch_93
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runEnableExclusive()I

    move-result v1

    return v1

    .line 102
    :pswitch_98
    invoke-direct {p0, v4}, Lcom/android/server/om/OverlayManagerShellCommand;->runEnableDisable(Z)I

    move-result v1

    return v1

    .line 100
    :pswitch_9d
    invoke-direct {p0, v3}, Lcom/android/server/om/OverlayManagerShellCommand;->runEnableDisable(Z)I

    move-result v1

    return v1

    .line 98
    :pswitch_a2
    invoke-direct {p0}, Lcom/android/server/om/OverlayManagerShellCommand;->runList()I

    move-result v1
    :try_end_a6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_a6} :catch_29
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_a6} :catch_26

    return v1

    .line 118
    :goto_a7
    nop

    .line 119
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Remote exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d7

    .line 116
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_bd
    nop

    .line 117
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 120
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    nop

    .line 121
    :goto_d7
    return v1

    .line 88
    .end local v0    # "err":Ljava/io/PrintWriter;
    :cond_d8
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Disabled by IT Admin"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_e0
    .sparse-switch
        -0x5120f151 -> :sswitch_6b
        -0x4d6ada7d -> :sswitch_61
        -0x41645686 -> :sswitch_56
        -0x2f5d012c -> :sswitch_4c
        0x32b09e -> :sswitch_41
        0x43b156ab -> :sswitch_36
        0x639e22e8 -> :sswitch_2c
        0x78377fcd -> :sswitch_1c
    .end sparse-switch

    :pswitch_data_102
    .packed-switch 0x0
        :pswitch_a2
        :pswitch_9d
        :pswitch_98
        :pswitch_93
        :pswitch_8e
        :pswitch_89
        :pswitch_84
        :pswitch_7f
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 155
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 156
    .local v0, "out":Ljava/io/PrintWriter;
    const-string v1, "Overlay manager (overlay) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 157
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 158
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 159
    const-string v1, "  dump [--verbose] [--user USER_ID] [[FIELD] PACKAGE[:NAME]]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 160
    const-string v1, "    Print debugging information about the overlay manager."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 161
    const-string v1, "    With optional parameters PACKAGE and NAME, limit output to the specified"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 162
    const-string v1, "    overlay or target. With optional parameter FIELD, limit output to"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 163
    const-string v1, "    the corresponding SettingsItem field. Field names are all lower case"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    const-string v1, "    and omit the m prefix, i.e. \'userid\' for SettingsItem.mUserId."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 165
    const-string v1, "  list [--user USER_ID] [PACKAGE[:NAME]]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 166
    const-string v1, "    Print information about target and overlay packages."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 167
    const-string v1, "    Overlay packages are printed in priority order. With optional"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 168
    const-string v1, "    parameters PACKAGE and NAME, limit output to the specified overlay or"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 169
    const-string v1, "    target."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 170
    const-string v1, "  enable [--user USER_ID] PACKAGE[:NAME]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 171
    const-string v1, "    Enable overlay within or owned by PACKAGE with optional unique NAME."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 172
    const-string v1, "  disable [--user USER_ID] PACKAGE[:NAME]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 173
    const-string v1, "    Disable overlay within or owned by PACKAGE with optional unique NAME."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 174
    const-string v1, "  enable-exclusive [--user USER_ID] [--category] PACKAGE"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 175
    const-string v1, "    Enable overlay within or owned by PACKAGE and disable all other overlays"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 176
    const-string v1, "    for its target package. If the --category option is given, only disables"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 177
    const-string v1, "    other overlays in the same category."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 178
    const-string v1, "  set-priority [--user USER_ID] PACKAGE PARENT|lowest|highest"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 179
    const-string v1, "    Change the priority of the overlay to be just higher than"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 180
    const-string v1, "    the priority of PARENT If PARENT is the special keyword"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 181
    const-string v1, "    \'lowest\', change priority of PACKAGE to the lowest priority."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 182
    const-string v1, "    If PARENT is the special keyword \'highest\', change priority of"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 183
    const-string v1, "    PACKAGE to the highest priority."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 184
    const-string v1, "  lookup [--user USER_ID] [--verbose] PACKAGE-TO-LOAD PACKAGE:TYPE/NAME"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 185
    const-string v1, "    Load a package and print the value of a given resource"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 186
    const-string v1, "    applying the current configuration and enabled overlays."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 187
    const-string v1, "    For a more fine-grained alternative, use \'idmap2 lookup\'."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 188
    const-string v1, "  fabricate [--user USER_ID] [--target-name OVERLAYABLE] --target PACKAGE"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 189
    const-string v1, "            --name NAME [--file FILE] "

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 190
    const-string v1, "            PACKAGE:TYPE/NAME ENCODED-TYPE-ID|TYPE-NAME ENCODED-VALUE"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 191
    const-string v1, "    Create an overlay from a single resource. Caller must be root. Example:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 192
    const-string v1, "      fabricate --target android --name LighterGray \\"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 193
    const-string v1, "                android:color/lighter_gray 0x1c 0xffeeeeee"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 194
    const-string v1, "  partition-order"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 195
    const-string v1, "    Print the partition order from overlay config and how this order"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 196
    const-string v1, "    got established, by default or by /product/overlay/partition_order.xml"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 197
    return-void
.end method
