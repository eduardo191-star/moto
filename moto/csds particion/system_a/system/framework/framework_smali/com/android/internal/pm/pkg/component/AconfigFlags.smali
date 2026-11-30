.class public Lcom/android/internal/pm/pkg/component/AconfigFlags;
.super Ljava/lang/Object;
.source "AconfigFlags.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "AconfigFlags"

.field private static final blacklist sTextProtoFilesOnDevice:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mFlagValues:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 57
    const-string v0, "/product/etc/aconfig_flags.pb"

    const-string v1, "/vendor/etc/aconfig_flags.pb"

    const-string v2, "/system/etc/aconfig_flags.pb"

    const-string v3, "/system_ext/etc/aconfig_flags.pb"

    invoke-static {v2, v3, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->sTextProtoFilesOnDevice:Ljava/util/List;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 7

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    .line 66
    invoke-static {}, Landroid/content/res/Flags;->manifestFlagging()Z

    move-result v0

    const-string v1, "AconfigFlags"

    if-nez v0, :cond_18

    .line 67
    const-string v0, "Feature disabled, skipped all loading"

    invoke-static {v1, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return-void

    .line 70
    :cond_18
    sget-object v0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->sTextProtoFilesOnDevice:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 71
    .local v2, "fileName":Ljava/lang/String;
    :try_start_2a
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2f} :catch_44

    .line 72
    .local v3, "inputStream":Ljava/io/FileInputStream;
    :try_start_2f
    invoke-virtual {v3}, Ljava/io/FileInputStream;->readAllBytes()[B

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->loadAconfigDefaultValues([B)V
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_3a

    .line 73
    :try_start_36
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_44

    .line 75
    .end local v3    # "inputStream":Ljava/io/FileInputStream;
    goto :goto_5b

    .line 71
    .restart local v3    # "inputStream":Ljava/io/FileInputStream;
    :catchall_3a
    move-exception v4

    :try_start_3b
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v5

    :try_start_40
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "fileName":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/internal/pm/pkg/component/AconfigFlags;
    :goto_43
    throw v4
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_44} :catch_44

    .line 73
    .end local v3    # "inputStream":Ljava/io/FileInputStream;
    .restart local v2    # "fileName":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/internal/pm/pkg/component/AconfigFlags;
    :catch_44
    move-exception v3

    .line 74
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to read Aconfig values from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .end local v2    # "fileName":Ljava/lang/String;
    .end local v3    # "e":Ljava/io/IOException;
    :goto_5b
    goto :goto_1e

    .line 77
    :cond_5c
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_67

    .line 80
    invoke-direct {p0}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->loadServerOverrides()V

    .line 82
    :cond_67
    return-void
.end method

.method private blacklist loadAconfigDefaultValues([B)V
    .registers 12
    .param p1, "fileContents"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    invoke-static {p1}, Landroid/aconfig/nano/Aconfig$parsed_flags;->parseFrom([B)Landroid/aconfig/nano/Aconfig$parsed_flags;

    move-result-object v0

    .line 181
    .local v0, "parsedFlags":Landroid/aconfig/nano/Aconfig$parsed_flags;
    iget-object v1, v0, Landroid/aconfig/nano/Aconfig$parsed_flags;->parsedFlag:[Landroid/aconfig/nano/Aconfig$parsed_flag;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v2, :cond_5e

    aget-object v5, v1, v4

    .line 182
    .local v5, "flag":Landroid/aconfig/nano/Aconfig$parsed_flag;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v5, Landroid/aconfig/nano/Aconfig$parsed_flag;->package_:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Landroid/aconfig/nano/Aconfig$parsed_flag;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 183
    .local v6, "flagPackageAndName":Ljava/lang/String;
    iget v7, v5, Landroid/aconfig/nano/Aconfig$parsed_flag;->state:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_2e

    goto :goto_2f

    :cond_2e
    move v8, v3

    :goto_2f
    move v7, v8

    .line 184
    .local v7, "flagValue":Z
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Read Aconfig default flag value "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "AconfigFlags"

    invoke-static {v9, v8}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v8, p0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .end local v5    # "flag":Landroid/aconfig/nano/Aconfig$parsed_flag;
    .end local v6    # "flagPackageAndName":Ljava/lang/String;
    .end local v7    # "flagValue":Z
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 188
    :cond_5e
    return-void
.end method

.method private blacklist loadServerOverrides()V
    .registers 23

    .line 104
    move-object/from16 v1, p0

    const-string v2, "AconfigFlags"

    const-string v0, "staged/"

    const-string v3, "device_config_overrides/"

    new-instance v4, Ljava/io/File;

    const/4 v5, 0x0

    invoke-static {v5}, Landroid/os/Environment;->getUserSystemDirectory(I)Ljava/io/File;

    move-result-object v5

    const-string v6, "settings_config.xml"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 106
    .local v4, "settingsFile":Ljava/io/File;
    :try_start_14
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_19} :catch_1ca
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_14 .. :try_end_19} :catch_1ca

    .line 107
    .local v5, "inputStream":Ljava/io/FileInputStream;
    :try_start_19
    invoke-static {v5}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v6

    .line 108
    .local v6, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v7

    const/4 v8, 0x3

    if-eq v7, v8, :cond_1b2

    const-string v7, "settings"

    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1b2

    .line 109
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 110
    .local v7, "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v9

    .line 112
    .local v9, "outerDepth":I
    :goto_39
    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v10
    :try_end_3d
    .catchall {:try_start_19 .. :try_end_3d} :catchall_1bc

    move v11, v10

    .local v11, "type":I
    const/4 v12, 0x1

    if-eq v10, v12, :cond_1ab

    if-ne v11, v8, :cond_54

    .line 113
    :try_start_43
    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v10
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_4e

    if-le v10, v9, :cond_4a

    goto :goto_54

    :cond_4a
    move-object/from16 v19, v4

    goto/16 :goto_1b6

    .line 106
    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v7    # "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v9    # "outerDepth":I
    .end local v11    # "type":I
    :catchall_4e
    move-exception v0

    move-object v3, v0

    move-object/from16 v19, v4

    goto/16 :goto_1c0

    .line 114
    .restart local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v7    # "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v9    # "outerDepth":I
    .restart local v11    # "type":I
    :cond_54
    :goto_54
    if-eq v11, v8, :cond_19e

    const/4 v10, 0x4

    if-ne v11, v10, :cond_5a

    .line 115
    goto :goto_39

    .line 117
    :cond_5a
    :try_start_5a
    const-string v10, "setting"

    invoke-interface {v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_67

    .line 118
    goto :goto_39

    .line 120
    :cond_67
    const-string v10, "name"

    const/4 v12, 0x0

    invoke-interface {v6, v12, v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 121
    .local v10, "name":Ljava/lang/String;
    const-string v13, "value"

    invoke-interface {v6, v12, v13}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 122
    .local v12, "value":Ljava/lang/String;
    if-eqz v10, :cond_191

    if-nez v12, :cond_79

    .line 123
    goto :goto_39

    .line 126
    :cond_79
    const-string v13, "false"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13
    :try_end_7f
    .catchall {:try_start_5a .. :try_end_7f} :catchall_1bc

    if-nez v13, :cond_8a

    :try_start_81
    const-string v13, "true"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13
    :try_end_87
    .catchall {:try_start_81 .. :try_end_87} :catchall_4e

    if-nez v13, :cond_8a

    .line 127
    goto :goto_39

    .line 129
    :cond_8a
    move-object v13, v3

    .line 130
    .local v13, "overridePrefix":Ljava/lang/String;
    move-object v14, v0

    .line 131
    .local v14, "stagedPrefix":Ljava/lang/String;
    :try_start_8c
    const-string v15, "/"

    .line 132
    .local v15, "separator":Ljava/lang/String;
    const-string v16, "default"

    .line 133
    .local v16, "prefix":Ljava/lang/String;
    const/16 v17, 0x0

    .line 134
    .local v17, "priority":I
    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_1bc

    if-eqz v18, :cond_af

    .line 135
    move-object/from16 v16, v3

    .line 136
    :try_start_9a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v10, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    move-object v10, v8

    .line 137
    const-string v8, ":"
    :try_end_a5
    .catchall {:try_start_9a .. :try_end_a5} :catchall_4e

    move-object v15, v8

    .line 138
    const/16 v17, 0x14

    move-object/from16 v8, v16

    move-object/from16 v16, v0

    move/from16 v0, v17

    goto :goto_d2

    .line 139
    :cond_af
    :try_start_af
    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_b3
    .catchall {:try_start_af .. :try_end_b3} :catchall_1bc

    if-eqz v8, :cond_cc

    .line 140
    move-object/from16 v16, v0

    .line 141
    :try_start_b7
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v10, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    move-object v10, v8

    .line 142
    const-string v8, "*"
    :try_end_c2
    .catchall {:try_start_b7 .. :try_end_c2} :catchall_4e

    move-object v15, v8

    .line 143
    const/16 v17, 0xa

    move-object/from16 v8, v16

    move-object/from16 v16, v0

    move/from16 v0, v17

    goto :goto_d2

    .line 139
    :cond_cc
    move-object/from16 v8, v16

    move-object/from16 v16, v0

    move/from16 v0, v17

    .line 145
    .end local v16    # "prefix":Ljava/lang/String;
    .end local v17    # "priority":I
    .local v0, "priority":I
    .local v8, "prefix":Ljava/lang/String;
    :goto_d2
    :try_start_d2
    invoke-static {v10, v15}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->parseFlagPackageAndName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_1bc

    move-object/from16 v19, v17

    .line 146
    .local v19, "flagPackageAndName":Ljava/lang/String;
    move-object/from16 v17, v3

    move-object/from16 v3, v19

    .end local v19    # "flagPackageAndName":Ljava/lang/String;
    .local v3, "flagPackageAndName":Ljava/lang/String;
    if-nez v3, :cond_e5

    .line 147
    move-object/from16 v0, v16

    move-object/from16 v3, v17

    const/4 v8, 0x3

    goto/16 :goto_39

    .line 151
    :cond_e5
    move-object/from16 v19, v4

    .end local v4    # "settingsFile":Ljava/io/File;
    .local v19, "settingsFile":Ljava/io/File;
    :try_start_e7
    iget-object v4, v1, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f8

    .line 152
    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v19

    const/4 v8, 0x3

    goto/16 :goto_39

    .line 154
    :cond_f8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v6

    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .local v20, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    const-string v6, "Found "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " Aconfig flag value for "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-virtual {v7, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 157
    .local v4, "currentPriority":Ljava/lang/Integer;
    if-eqz v4, :cond_16b

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lt v6, v0, :cond_16b

    .line 158
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v9

    .end local v9    # "outerDepth":I
    .local v21, "outerDepth":I
    const-string v9, "Skipping "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " flag "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " because of the existing one with priority "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v19

    move-object/from16 v6, v20

    move/from16 v9, v21

    const/4 v8, 0x3

    goto/16 :goto_39

    .line 157
    .end local v21    # "outerDepth":I
    .restart local v9    # "outerDepth":I
    :cond_16b
    move/from16 v21, v9

    .line 162
    .end local v9    # "outerDepth":I
    .restart local v21    # "outerDepth":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v3, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    iget-object v6, v1, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    invoke-static {v12}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v6, v3, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_181
    .catchall {:try_start_e7 .. :try_end_181} :catchall_18e

    .line 164
    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v19

    move-object/from16 v6, v20

    move/from16 v9, v21

    const/4 v8, 0x3

    .end local v0    # "priority":I
    .end local v3    # "flagPackageAndName":Ljava/lang/String;
    .end local v4    # "currentPriority":Ljava/lang/Integer;
    .end local v8    # "prefix":Ljava/lang/String;
    .end local v10    # "name":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    .end local v13    # "overridePrefix":Ljava/lang/String;
    .end local v14    # "stagedPrefix":Ljava/lang/String;
    .end local v15    # "separator":Ljava/lang/String;
    goto/16 :goto_39

    .line 106
    .end local v7    # "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v11    # "type":I
    .end local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v21    # "outerDepth":I
    :catchall_18e
    move-exception v0

    move-object v3, v0

    goto :goto_1c0

    .line 122
    .end local v19    # "settingsFile":Ljava/io/File;
    .local v4, "settingsFile":Ljava/io/File;
    .restart local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v7    # "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v9    # "outerDepth":I
    .restart local v10    # "name":Ljava/lang/String;
    .restart local v11    # "type":I
    .restart local v12    # "value":Ljava/lang/String;
    :cond_191
    move-object/from16 v16, v0

    move-object/from16 v17, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move/from16 v21, v9

    .end local v4    # "settingsFile":Ljava/io/File;
    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v9    # "outerDepth":I
    .restart local v19    # "settingsFile":Ljava/io/File;
    .restart local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v21    # "outerDepth":I
    const/4 v8, 0x3

    goto/16 :goto_39

    .line 114
    .end local v10    # "name":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    .end local v19    # "settingsFile":Ljava/io/File;
    .end local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v21    # "outerDepth":I
    .restart local v4    # "settingsFile":Ljava/io/File;
    .restart local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v9    # "outerDepth":I
    :cond_19e
    move-object/from16 v16, v0

    move-object/from16 v17, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move/from16 v21, v9

    .end local v4    # "settingsFile":Ljava/io/File;
    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v9    # "outerDepth":I
    .restart local v19    # "settingsFile":Ljava/io/File;
    .restart local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v21    # "outerDepth":I
    const/4 v8, 0x3

    goto/16 :goto_39

    .line 112
    .end local v19    # "settingsFile":Ljava/io/File;
    .end local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v21    # "outerDepth":I
    .restart local v4    # "settingsFile":Ljava/io/File;
    .restart local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v9    # "outerDepth":I
    :cond_1ab
    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move/from16 v21, v9

    .end local v4    # "settingsFile":Ljava/io/File;
    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v9    # "outerDepth":I
    .restart local v19    # "settingsFile":Ljava/io/File;
    .restart local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v21    # "outerDepth":I
    goto :goto_1b6

    .line 108
    .end local v7    # "flagPriority":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v11    # "type":I
    .end local v19    # "settingsFile":Ljava/io/File;
    .end local v20    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v21    # "outerDepth":I
    .restart local v4    # "settingsFile":Ljava/io/File;
    .restart local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    :cond_1b2
    move-object/from16 v19, v4

    move-object/from16 v20, v6

    .line 166
    .end local v4    # "settingsFile":Ljava/io/File;
    .end local v6    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v19    # "settingsFile":Ljava/io/File;
    :goto_1b6
    :try_start_1b6
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_1b9
    .catch Ljava/io/IOException; {:try_start_1b6 .. :try_end_1b9} :catch_1ba
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1b6 .. :try_end_1b9} :catch_1ba

    .line 168
    .end local v5    # "inputStream":Ljava/io/FileInputStream;
    goto :goto_1d2

    .line 166
    :catch_1ba
    move-exception v0

    goto :goto_1cd

    .line 106
    .end local v19    # "settingsFile":Ljava/io/File;
    .restart local v4    # "settingsFile":Ljava/io/File;
    .restart local v5    # "inputStream":Ljava/io/FileInputStream;
    :catchall_1bc
    move-exception v0

    move-object/from16 v19, v4

    move-object v3, v0

    .end local v4    # "settingsFile":Ljava/io/File;
    .restart local v19    # "settingsFile":Ljava/io/File;
    :goto_1c0
    :try_start_1c0
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_1c3
    .catchall {:try_start_1c0 .. :try_end_1c3} :catchall_1c4

    goto :goto_1c9

    :catchall_1c4
    move-exception v0

    move-object v4, v0

    :try_start_1c6
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v19    # "settingsFile":Ljava/io/File;
    .end local p0    # "this":Lcom/android/internal/pm/pkg/component/AconfigFlags;
    :goto_1c9
    throw v3
    :try_end_1ca
    .catch Ljava/io/IOException; {:try_start_1c6 .. :try_end_1ca} :catch_1ba
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1c6 .. :try_end_1ca} :catch_1ba

    .line 166
    .end local v5    # "inputStream":Ljava/io/FileInputStream;
    .restart local v4    # "settingsFile":Ljava/io/File;
    .restart local p0    # "this":Lcom/android/internal/pm/pkg/component/AconfigFlags;
    :catch_1ca
    move-exception v0

    move-object/from16 v19, v4

    .line 167
    .end local v4    # "settingsFile":Ljava/io/File;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v19    # "settingsFile":Ljava/io/File;
    :goto_1cd
    const-string v3, "Failed to read Aconfig values from settings_config.xml"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1d2
    return-void
.end method

.method private static blacklist parseFlagPackageAndName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "fullName"    # Ljava/lang/String;
    .param p1, "separator"    # Ljava/lang/String;

    .line 172
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 173
    .local v0, "index":I
    if-gez v0, :cond_8

    .line 174
    const/4 v1, 0x0

    return-object v1

    .line 176
    :cond_8
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public blacklist addFlagValuesForTesting(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 242
    .local p1, "flagValues":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    iget-object v0, p0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 243
    return-void
.end method

.method public blacklist getFlagValue(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 5
    .param p1, "flagPackageAndName"    # Ljava/lang/String;

    .line 197
    iget-object v0, p0, Lcom/android/internal/pm/pkg/component/AconfigFlags;->mFlagValues:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 198
    .local v0, "value":Ljava/lang/Boolean;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Aconfig flag value for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AconfigFlags"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    return-object v0
.end method

.method public blacklist skipCurrentElement(Landroid/content/res/XmlResourceParser;)Z
    .registers 10
    .param p1, "parser"    # Landroid/content/res/XmlResourceParser;

    .line 208
    invoke-static {}, Landroid/content/res/Flags;->manifestFlagging()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 209
    return v1

    .line 211
    :cond_8
    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v2, "featureFlag"

    invoke-interface {p1, v0, v2}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 212
    .local v0, "featureFlag":Ljava/lang/String;
    if-nez v0, :cond_13

    .line 213
    return v1

    .line 215
    :cond_13
    invoke-virtual {v0}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v0

    .line 216
    const/4 v2, 0x0

    .line 217
    .local v2, "negated":Z
    const-string v3, "!"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2a

    .line 218
    const/4 v2, 0x1

    .line 219
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v0

    .line 221
    :cond_2a
    invoke-virtual {p0, v0}, Lcom/android/internal/pm/pkg/component/AconfigFlags;->getFlagValue(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    .line 222
    .local v3, "flagValue":Ljava/lang/Boolean;
    const-string v5, "Skipping element "

    const-string v6, "AconfigFlags"

    if-nez v3, :cond_57

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " due to unknown feature flag "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return v4

    .line 228
    :cond_57
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-ne v7, v2, :cond_8a

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " behind feature flag "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    return v4

    .line 233
    :cond_8a
    return v1
.end method
