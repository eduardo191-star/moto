.class public Lcom/android/server/uwb/multchip/UwbMultichipData;
.super Ljava/lang/Object;
.source "UwbMultichipData.java"


# instance fields
.field private mChipIds:Ljava/util/List;

.field private mChipInfoParamsList:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private mDefaultChipId:Ljava/lang/String;

.field private mListener:Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const-string v0, "default"

    iput-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    .line 52
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->createBuilder()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->setChipId(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;

    move-result-object v0

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipInfoParamsList:Ljava/util/List;

    .line 53
    iget-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipIds:Ljava/util/List;

    .line 57
    iput-object p1, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mContext:Landroid/content/Context;

    return-void
.end method

.method private readConfigurationFile(Ljava/lang/String;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 137
    const-string v2, ", "

    const-string v3, "Cannot close file "

    const-string v4, "UwbMultichipData"

    const-string v5, "Default chip id is "

    const/4 v6, 0x0

    .line 139
    :try_start_d
    new-instance v7, Ljava/io/BufferedInputStream;

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_17
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_17} :catch_129
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_17} :catch_129
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_d .. :try_end_17} :catch_129
    .catchall {:try_start_d .. :try_end_17} :catchall_126

    .line 140
    :try_start_17
    invoke-static {v7}, Lcom/android/uwb/XmlParser;->read(Ljava/io/InputStream;)Lcom/android/uwb/UwbChipConfig;

    move-result-object v6

    .line 141
    invoke-virtual {v6}, Lcom/android/uwb/UwbChipConfig;->getDefaultChipId()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    .line 142
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipInfoParamsList:Ljava/util/List;

    .line 146
    invoke-virtual {v6}, Lcom/android/uwb/UwbChipConfig;->getChipGroup()Ljava/util/List;

    move-result-object v5

    .line 147
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_41
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/uwb/ChipGroupInfo;

    .line 148
    invoke-virtual {v6}, Lcom/android/uwb/ChipGroupInfo;->getChip()Ljava/util/List;

    move-result-object v6

    .line 149
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_55
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_41

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/uwb/ChipInfo;

    .line 150
    invoke-virtual {v8}, Lcom/android/uwb/ChipInfo;->getId()Ljava/lang/String;

    move-result-object v9

    .line 151
    invoke-virtual {v8}, Lcom/android/uwb/ChipInfo;->getPosition()Lcom/android/uwb/Coordinates;

    move-result-object v8

    const-wide/16 v10, 0x0

    if-nez v8, :cond_70

    move-wide v12, v10

    move-wide v14, v12

    goto :goto_a4

    .line 158
    :cond_70
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getX()Ljava/math/BigDecimal;

    move-result-object v12

    if-nez v12, :cond_78

    move-wide v12, v10

    goto :goto_80

    :cond_78
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getX()Ljava/math/BigDecimal;

    move-result-object v12

    invoke-virtual {v12}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v12

    .line 159
    :goto_80
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getY()Ljava/math/BigDecimal;

    move-result-object v14

    if-nez v14, :cond_88

    move-wide v14, v10

    goto :goto_90

    :cond_88
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getY()Ljava/math/BigDecimal;

    move-result-object v14

    invoke-virtual {v14}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v14

    .line 160
    :goto_90
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getZ()Ljava/math/BigDecimal;

    move-result-object v16

    if-nez v16, :cond_97

    goto :goto_9f

    :cond_97
    invoke-virtual {v8}, Lcom/android/uwb/Coordinates;->getZ()Ljava/math/BigDecimal;

    move-result-object v8

    invoke-virtual {v8}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v10

    :goto_9f
    move-wide/from16 v17, v12

    move-wide v12, v10

    move-wide/from16 v10, v17

    .line 162
    :goto_a4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v5

    const-string v5, "Chip with id "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has position "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14, v15}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12, v13}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object v5, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipInfoParamsList:Ljava/util/List;

    .line 165
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->createBuilder()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v8

    .line 166
    invoke-virtual {v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->setChipId(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v8

    .line 167
    invoke-virtual {v8, v10, v11}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->setPositionX(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v8

    .line 168
    invoke-virtual {v8, v14, v15}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->setPositionY(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v8

    .line 169
    invoke-virtual {v8, v12, v13}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->setPositionZ(D)Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;

    move-result-object v8

    .line 165
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v16

    goto/16 :goto_55

    :catchall_ef
    move-exception v0

    move-object v2, v0

    move-object v6, v7

    goto :goto_14c

    :catch_f3
    move-exception v0

    move-object v6, v7

    goto :goto_12a

    .line 172
    :cond_f6
    iget-object v2, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipInfoParamsList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v5, Lcom/android/server/uwb/multchip/UwbMultichipData$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/uwb/multchip/UwbMultichipData$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 173
    invoke-static {}, Ljava/util/stream/Collectors;->toUnmodifiableList()Ljava/util/stream/Collector;

    move-result-object v5

    .line 172
    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iput-object v2, v0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipIds:Ljava/util/List;
    :try_end_111
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_17 .. :try_end_111} :catch_f3
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_111} :catch_f3
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_17 .. :try_end_111} :catch_f3
    .catchall {:try_start_17 .. :try_end_111} :catchall_ef

    .line 179
    :try_start_111
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_114
    .catch Ljava/io/IOException; {:try_start_111 .. :try_end_114} :catch_115

    return-void

    :catch_115
    move-exception v0

    .line 181
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_11b
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_14b

    :catchall_126
    move-exception v0

    move-object v2, v0

    goto :goto_14c

    :catch_129
    move-exception v0

    .line 175
    :goto_12a
    :try_start_12a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot read file "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_13e
    .catchall {:try_start_12a .. :try_end_13e} :catchall_126

    if-eqz v6, :cond_14b

    .line 179
    :try_start_140
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_143
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_143} :catch_144

    goto :goto_14b

    :catch_144
    move-exception v0

    .line 181
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_11b

    :cond_14b
    :goto_14b
    return-void

    :goto_14c
    if-eqz v6, :cond_162

    .line 179
    :try_start_14e
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_151
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_151} :catch_152

    goto :goto_162

    :catch_152
    move-exception v0

    .line 181
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    :cond_162
    :goto_162
    throw v2
.end method


# virtual methods
.method public getChipIds()Ljava/util/List;
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipIds:Ljava/util/List;

    return-object p0
.end method

.method public getChipInfos()Ljava/util/List;
    .registers 1

    .line 103
    iget-object p0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mChipInfoParamsList:Ljava/util/List;

    return-object p0
.end method

.method public getDefaultChipId()Ljava/lang/String;
    .registers 1

    .line 126
    iget-object p0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mDefaultChipId:Ljava/lang/String;

    return-object p0
.end method

.method public initialize()V
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 69
    iget-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020006

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 70
    iget-object v0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mContext:Landroid/content/Context;

    .line 71
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f040000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Strings;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 73
    const-string v0, "UwbMultichipData"

    const-string v1, "Multichip is set to true, but configuration file is not defined."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_34

    .line 75
    :cond_31
    invoke-direct {p0, v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->readConfigurationFile(Ljava/lang/String;)V

    .line 80
    :cond_34
    :goto_34
    iget-object p0, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mListener:Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;

    if-eqz p0, :cond_3b

    .line 81
    invoke-interface {p0}, Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;->onInitialized()V

    :cond_3b
    return-void
.end method

.method public setOnInitializedListener(Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;)V
    .registers 2

    .line 133
    iput-object p1, p0, Lcom/android/server/uwb/multchip/UwbMultichipData;->mListener:Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;

    return-void
.end method
