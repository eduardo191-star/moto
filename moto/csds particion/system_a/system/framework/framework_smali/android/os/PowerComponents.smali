.class Landroid/os/PowerComponents;
.super Ljava/lang/Object;
.source "PowerComponents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/PowerComponents$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mData:Landroid/os/BatteryConsumer$BatteryConsumerData;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmData(Landroid/os/PowerComponents;)Landroid/os/BatteryConsumer$BatteryConsumerData;
    .registers 1

    iget-object p0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/os/BatteryConsumer$BatteryConsumerData;)V
    .registers 2
    .param p1, "data"    # Landroid/os/BatteryConsumer$BatteryConsumerData;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    .line 53
    return-void
.end method

.method constructor blacklist <init>(Landroid/os/PowerComponents$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/os/PowerComponents$Builder;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-static {p1}, Landroid/os/PowerComponents$Builder;->-$$Nest$fgetmData(Landroid/os/PowerComponents$Builder;)Landroid/os/BatteryConsumer$BatteryConsumerData;

    move-result-object v0

    iput-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    .line 49
    return-void
.end method

.method static blacklist parseXml(Lcom/android/modules/utils/TypedXmlPullParser;Landroid/os/PowerComponents$Builder;)V
    .registers 22
    .param p0, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p1, "builder"    # Landroid/os/PowerComponents$Builder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 390
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getEventType()I

    move-result v2

    .line 391
    .local v2, "eventType":I
    const/4 v3, 0x2

    if-ne v2, v3, :cond_14e

    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "power_components"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14e

    .line 396
    :goto_18
    const/4 v4, 0x3

    if-ne v2, v4, :cond_2a

    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_26

    goto :goto_2a

    :cond_26
    move/from16 v19, v2

    goto/16 :goto_14d

    :cond_2a
    :goto_2a
    const/4 v6, 0x1

    if-eq v2, v6, :cond_14b

    .line 399
    if-ne v2, v3, :cond_142

    .line 400
    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_156

    :cond_3a
    goto :goto_4f

    :sswitch_3b
    const-string v8, "custom_component"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3a

    move v7, v6

    goto :goto_50

    :sswitch_45
    const-string v8, "component"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3a

    const/4 v7, 0x0

    goto :goto_50

    :goto_4f
    const/4 v7, -0x1

    :goto_50
    const-string/jumbo v8, "power"

    const-string/jumbo v11, "id"

    const-string v12, "duration"

    packed-switch v7, :pswitch_data_160

    move/from16 v19, v2

    .end local v2    # "eventType":I
    .local v19, "eventType":I
    goto/16 :goto_144

    .line 433
    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :pswitch_5f
    const/4 v4, -0x1

    .line 434
    .local v4, "componentId":I
    const-wide/16 v13, 0x0

    .line 435
    .local v13, "powerMah":D
    const-wide/16 v15, 0x0

    .line 436
    .local v15, "durationMs":J
    const/4 v7, 0x0

    move-wide v9, v15

    .end local v15    # "durationMs":J
    .local v7, "i":I
    .local v9, "durationMs":J
    :goto_66
    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeCount()I

    move-result v3

    if-ge v7, v3, :cond_a8

    .line 437
    invoke-interface {v0, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v17

    sparse-switch v17, :sswitch_data_168

    :cond_77
    goto :goto_90

    :sswitch_78
    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    move v3, v6

    goto :goto_91

    :sswitch_80
    invoke-virtual {v3, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    const/4 v3, 0x0

    goto :goto_91

    :sswitch_88
    invoke-virtual {v3, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    const/4 v3, 0x2

    goto :goto_91

    :goto_90
    const/4 v3, -0x1

    :goto_91
    packed-switch v3, :pswitch_data_176

    goto :goto_a4

    .line 445
    :pswitch_95
    invoke-interface {v0, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(I)J

    move-result-wide v9

    goto :goto_a4

    .line 442
    :pswitch_9a
    invoke-interface {v0, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeDouble(I)D

    move-result-wide v13

    .line 443
    goto :goto_a4

    .line 439
    :pswitch_9f
    invoke-interface {v0, v7}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v3

    .line 440
    .end local v4    # "componentId":I
    .local v3, "componentId":I
    move v4, v3

    .line 436
    .end local v3    # "componentId":I
    .restart local v4    # "componentId":I
    :goto_a4
    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x2

    goto :goto_66

    .line 449
    .end local v7    # "i":I
    :cond_a8
    invoke-virtual {v1, v4, v13, v14}, Landroid/os/PowerComponents$Builder;->setConsumedPowerForCustomComponent(ID)Landroid/os/PowerComponents$Builder;

    .line 450
    invoke-virtual {v1, v4, v9, v10}, Landroid/os/PowerComponents$Builder;->setUsageDurationForCustomComponentMillis(IJ)Landroid/os/PowerComponents$Builder;

    .line 451
    move/from16 v19, v2

    goto/16 :goto_144

    .line 402
    .end local v4    # "componentId":I
    .end local v9    # "durationMs":J
    .end local v13    # "powerMah":D
    :pswitch_b2
    const/4 v3, -0x1

    .line 403
    .restart local v3    # "componentId":I
    const/4 v7, 0x0

    .line 404
    .local v7, "processState":I
    const-wide/16 v9, 0x0

    .line 405
    .local v9, "powerMah":D
    const-wide/16 v13, 0x0

    .line 406
    .local v13, "durationMs":J
    const/16 v17, 0x0

    .line 407
    .local v17, "model":I
    const/16 v18, 0x0

    move/from16 v4, v17

    move/from16 v6, v18

    .end local v17    # "model":I
    .local v4, "model":I
    .local v6, "i":I
    :goto_c0
    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeCount()I

    move-result v15

    if-ge v6, v15, :cond_131

    .line 408
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->hashCode()I

    move-result v19

    sparse-switch v19, :sswitch_data_180

    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    goto :goto_10c

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :sswitch_d4
    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    const-string/jumbo v2, "process_state"

    invoke-virtual {v15, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    const/4 v2, 0x1

    goto :goto_10d

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :sswitch_e1
    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    invoke-virtual {v15, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    const/4 v2, 0x2

    goto :goto_10d

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :sswitch_eb
    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    const-string/jumbo v2, "model"

    invoke-virtual {v15, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    const/4 v2, 0x4

    goto :goto_10d

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :sswitch_f8
    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    invoke-virtual {v15, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    const/4 v2, 0x0

    goto :goto_10d

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :sswitch_102
    move/from16 v19, v2

    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    invoke-virtual {v15, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    const/4 v2, 0x3

    goto :goto_10d

    :cond_10c
    :goto_10c
    const/4 v2, -0x1

    :goto_10d
    packed-switch v2, :pswitch_data_196

    goto :goto_12c

    .line 422
    :pswitch_111
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v2

    move v4, v2

    .end local v4    # "model":I
    .local v2, "model":I
    goto :goto_12c

    .line 419
    .end local v2    # "model":I
    .restart local v4    # "model":I
    :pswitch_117
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeLong(I)J

    move-result-wide v13

    .line 420
    goto :goto_12c

    .line 416
    :pswitch_11c
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeDouble(I)D

    move-result-wide v9

    .line 417
    goto :goto_12c

    .line 413
    :pswitch_121
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v2

    .line 414
    .end local v7    # "processState":I
    .local v2, "processState":I
    move v7, v2

    goto :goto_12c

    .line 410
    .end local v2    # "processState":I
    .restart local v7    # "processState":I
    :pswitch_127
    invoke-interface {v0, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(I)I

    move-result v2

    .line 411
    .end local v3    # "componentId":I
    .local v2, "componentId":I
    move v3, v2

    .line 407
    .end local v2    # "componentId":I
    .restart local v3    # "componentId":I
    :goto_12c
    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v19

    goto :goto_c0

    .end local v19    # "eventType":I
    .local v2, "eventType":I
    :cond_131
    move/from16 v19, v2

    .line 426
    .end local v2    # "eventType":I
    .end local v6    # "i":I
    .restart local v19    # "eventType":I
    invoke-static/range {p1 .. p1}, Landroid/os/PowerComponents$Builder;->-$$Nest$fgetmData(Landroid/os/PowerComponents$Builder;)Landroid/os/BatteryConsumer$BatteryConsumerData;

    move-result-object v2

    .line 427
    invoke-virtual {v2, v3, v7}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKey(II)Landroid/os/BatteryConsumer$Key;

    move-result-object v2

    .line 428
    .local v2, "key":Landroid/os/BatteryConsumer$Key;
    invoke-virtual {v1, v2, v9, v10, v4}, Landroid/os/PowerComponents$Builder;->setConsumedPower(Landroid/os/BatteryConsumer$Key;DI)Landroid/os/PowerComponents$Builder;

    .line 429
    invoke-virtual {v1, v2, v13, v14}, Landroid/os/PowerComponents$Builder;->setUsageDurationMillis(Landroid/os/BatteryConsumer$Key;J)Landroid/os/PowerComponents$Builder;

    .line 430
    goto :goto_144

    .line 399
    .end local v3    # "componentId":I
    .end local v4    # "model":I
    .end local v7    # "processState":I
    .end local v9    # "powerMah":D
    .end local v13    # "durationMs":J
    .end local v19    # "eventType":I
    .local v2, "eventType":I
    :cond_142
    move/from16 v19, v2

    .line 455
    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    :goto_144
    invoke-interface/range {p0 .. p0}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x2

    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    goto/16 :goto_18

    .line 396
    :cond_14b
    move/from16 v19, v2

    .line 457
    .end local v2    # "eventType":I
    .restart local v19    # "eventType":I
    :goto_14d
    return-void

    .line 393
    .end local v19    # "eventType":I
    .restart local v2    # "eventType":I
    :cond_14e
    new-instance v3, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v4, "Invalid XML parser state"

    invoke-direct {v3, v4}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v3

    :sswitch_data_156
    .sparse-switch
        -0x5370e303 -> :sswitch_45
        -0x1a183651 -> :sswitch_3b
    .end sparse-switch

    :pswitch_data_160
    .packed-switch 0x0
        :pswitch_b2
        :pswitch_5f
    .end packed-switch

    :sswitch_data_168
    .sparse-switch
        -0x76bbb26c -> :sswitch_88
        0xd1b -> :sswitch_80
        0x65e8905 -> :sswitch_78
    .end sparse-switch

    :pswitch_data_176
    .packed-switch 0x0
        :pswitch_9f
        :pswitch_9a
        :pswitch_95
    .end packed-switch

    :sswitch_data_180
    .sparse-switch
        -0x76bbb26c -> :sswitch_102
        0xd1b -> :sswitch_f8
        0x633fb29 -> :sswitch_eb
        0x65e8905 -> :sswitch_e1
        0x633976c1 -> :sswitch_d4
    .end sparse-switch

    :pswitch_data_196
    .packed-switch 0x0
        :pswitch_127
        :pswitch_121
        :pswitch_11c
        :pswitch_117
        :pswitch_111
    .end packed-switch
.end method

.method private blacklist writePowerComponentUsage(Landroid/util/proto/ProtoOutputStream;JIJJ)V
    .registers 13
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "tag"    # J
    .param p4, "componentId"    # I
    .param p5, "powerDeciCoulombs"    # J
    .param p7, "durationMs"    # J

    .line 314
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 315
    .local v0, "token":J
    const-wide v2, 0x10500000001L

    invoke-virtual {p1, v2, v3, p4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 319
    const-wide v2, 0x10300000002L

    invoke-virtual {p1, v2, v3, p5, p6}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 323
    const-wide v2, 0x10300000003L

    invoke-virtual {p1, v2, v3, p7, p8}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 327
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 328
    return-void
.end method

.method private blacklist writePowerUsageSlice(Landroid/util/proto/ProtoOutputStream;IJJI)V
    .registers 21
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "componentId"    # I
    .param p3, "powerDeciCoulombs"    # J
    .param p5, "durationMs"    # J
    .param p7, "processState"    # I

    .line 277
    move-object v9, p1

    move/from16 v10, p7

    .line 278
    const-wide v0, 0x20b00000003L

    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v11

    .line 279
    .local v11, "slicesToken":J
    const-wide v2, 0x10b00000001L

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    invoke-direct/range {v0 .. v8}, Landroid/os/PowerComponents;->writePowerComponentUsage(Landroid/util/proto/ProtoOutputStream;JIJJ)V

    .line 285
    packed-switch v10, :pswitch_data_4c

    .line 303
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown process state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 299
    :pswitch_37
    const/4 v0, 0x4

    .line 301
    .local v0, "procState":I
    goto :goto_3f

    .line 295
    .end local v0    # "procState":I
    :pswitch_39
    const/4 v0, 0x3

    .line 297
    .restart local v0    # "procState":I
    goto :goto_3f

    .line 291
    .end local v0    # "procState":I
    :pswitch_3b
    const/4 v0, 0x2

    .line 293
    .restart local v0    # "procState":I
    goto :goto_3f

    .line 287
    .end local v0    # "procState":I
    :pswitch_3d
    const/4 v0, 0x1

    .line 289
    .restart local v0    # "procState":I
    nop

    .line 306
    :goto_3f
    const-wide v1, 0x10e00000002L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 309
    invoke-virtual {p1, v11, v12}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 310
    return-void

    nop

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_3d
        :pswitch_3b
        :pswitch_39
        :pswitch_37
    .end packed-switch
.end method

.method private blacklist writeStatsProtoImpl(Landroid/util/proto/ProtoOutputStream;)Z
    .registers 24
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    .line 219
    move-object/from16 v9, p0

    const/4 v0, 0x0

    .line 221
    .local v0, "interestingData":Z
    const/4 v1, 0x0

    move v10, v1

    .local v10, "componentId":I
    :goto_5
    const/16 v1, 0x12

    const-wide/16 v11, 0x0

    const/4 v13, 0x1

    if-ge v10, v1, :cond_68

    .line 224
    iget-object v1, v9, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    invoke-virtual {v1, v10}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKeys(I)[Landroid/os/BatteryConsumer$Key;

    move-result-object v14

    .line 225
    .local v14, "keys":[Landroid/os/BatteryConsumer$Key;
    array-length v15, v14

    const/4 v1, 0x0

    move v7, v1

    :goto_15
    if-ge v7, v15, :cond_65

    aget-object v8, v14, v7

    .line 226
    .local v8, "key":Landroid/os/BatteryConsumer$Key;
    invoke-virtual {v9, v8}, Landroid/os/PowerComponents;->getConsumedPower(Landroid/os/BatteryConsumer$Key;)D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/os/BatteryConsumer;->convertMahToDeciCoulombs(D)J

    move-result-wide v16

    .line 227
    .local v16, "powerDeciCoulombs":J
    invoke-virtual {v9, v8}, Landroid/os/PowerComponents;->getUsageDurationMillis(Landroid/os/BatteryConsumer$Key;)J

    move-result-wide v18

    .line 229
    .local v18, "durationMs":J
    cmp-long v1, v16, v11

    if-nez v1, :cond_30

    cmp-long v1, v18, v11

    if-nez v1, :cond_30

    .line 231
    move/from16 v21, v7

    goto :goto_61

    .line 234
    :cond_30
    const/16 v20, 0x1

    .line 235
    .end local v0    # "interestingData":Z
    .local v20, "interestingData":Z
    if-nez p1, :cond_35

    .line 238
    return v13

    .line 241
    :cond_35
    iget v0, v8, Landroid/os/BatteryConsumer$Key;->processState:I

    if-nez v0, :cond_4e

    .line 242
    const-wide v2, 0x20b00000002L

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    move-wide/from16 v5, v16

    move/from16 v21, v7

    move-object v13, v8

    .end local v8    # "key":Landroid/os/BatteryConsumer$Key;
    .local v13, "key":Landroid/os/BatteryConsumer$Key;
    move-wide/from16 v7, v18

    invoke-direct/range {v0 .. v8}, Landroid/os/PowerComponents;->writePowerComponentUsage(Landroid/util/proto/ProtoOutputStream;JIJJ)V

    goto :goto_5f

    .line 246
    .end local v13    # "key":Landroid/os/BatteryConsumer$Key;
    .restart local v8    # "key":Landroid/os/BatteryConsumer$Key;
    :cond_4e
    move/from16 v21, v7

    move-object v13, v8

    .end local v8    # "key":Landroid/os/BatteryConsumer$Key;
    .restart local v13    # "key":Landroid/os/BatteryConsumer$Key;
    iget v7, v13, Landroid/os/BatteryConsumer$Key;->processState:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v10

    move-wide/from16 v3, v16

    move-wide/from16 v5, v18

    invoke-direct/range {v0 .. v7}, Landroid/os/PowerComponents;->writePowerUsageSlice(Landroid/util/proto/ProtoOutputStream;IJJI)V

    .line 225
    .end local v13    # "key":Landroid/os/BatteryConsumer$Key;
    .end local v16    # "powerDeciCoulombs":J
    .end local v18    # "durationMs":J
    :goto_5f
    move/from16 v0, v20

    .end local v20    # "interestingData":Z
    .restart local v0    # "interestingData":Z
    :goto_61
    add-int/lit8 v7, v21, 0x1

    const/4 v13, 0x1

    goto :goto_15

    .line 222
    .end local v14    # "keys":[Landroid/os/BatteryConsumer$Key;
    :cond_65
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 251
    .end local v10    # "componentId":I
    :cond_68
    const/4 v1, 0x0

    move v10, v1

    .local v10, "idx":I
    :goto_6a
    iget-object v1, v9, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    if-ge v10, v1, :cond_aa

    .line 252
    add-int/lit16 v13, v10, 0x3e8

    .line 253
    .local v13, "componentId":I
    nop

    .line 254
    invoke-virtual {v9, v13}, Landroid/os/PowerComponents;->getConsumedPowerForCustomComponent(I)D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/os/BatteryConsumer;->convertMahToDeciCoulombs(D)J

    move-result-wide v14

    .line 255
    .local v14, "powerDeciCoulombs":J
    invoke-virtual {v9, v13}, Landroid/os/PowerComponents;->getUsageDurationForCustomComponentMillis(I)J

    move-result-wide v16

    .line 257
    .local v16, "durationMs":J
    cmp-long v1, v14, v11

    if-nez v1, :cond_8c

    cmp-long v1, v16, v11

    if-nez v1, :cond_8c

    .line 259
    const/16 v19, 0x1

    goto :goto_a7

    .line 262
    :cond_8c
    const/16 v18, 0x1

    .line 263
    .end local v0    # "interestingData":Z
    .local v18, "interestingData":Z
    if-nez p1, :cond_93

    .line 265
    const/16 v19, 0x1

    return v19

    .line 268
    :cond_93
    const/16 v19, 0x1

    const-wide v2, 0x20b00000002L

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v13

    move-wide v5, v14

    move-wide/from16 v7, v16

    invoke-direct/range {v0 .. v8}, Landroid/os/PowerComponents;->writePowerComponentUsage(Landroid/util/proto/ProtoOutputStream;JIJJ)V

    move/from16 v0, v18

    .line 251
    .end local v13    # "componentId":I
    .end local v14    # "powerDeciCoulombs":J
    .end local v16    # "durationMs":J
    .end local v18    # "interestingData":Z
    .restart local v0    # "interestingData":Z
    :goto_a7
    add-int/lit8 v10, v10, 0x1

    goto :goto_6a

    .line 272
    .end local v10    # "idx":I
    :cond_aa
    return v0
.end method


# virtual methods
.method public blacklist dump(Ljava/io/PrintWriter;Z)V
    .registers 21
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "skipEmptyComponents"    # Z

    .line 158
    move-object/from16 v0, p0

    const-string v1, ""

    .line 159
    .local v1, "separator":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 161
    .local v2, "sb":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "componentId":I
    :goto_a
    const/16 v4, 0x12

    const-wide/16 v5, 0x0

    const-string v7, "="

    if-ge v3, v4, :cond_62

    .line 163
    iget-object v4, v0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    invoke-virtual {v4, v3}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKeys(I)[Landroid/os/BatteryConsumer$Key;

    move-result-object v4

    array-length v8, v4

    const/4 v9, 0x0

    :goto_1a
    if-ge v9, v8, :cond_5f

    aget-object v10, v4, v9

    .line 164
    .local v10, "key":Landroid/os/BatteryConsumer$Key;
    invoke-virtual {v0, v10}, Landroid/os/PowerComponents;->getConsumedPower(Landroid/os/BatteryConsumer$Key;)D

    move-result-wide v11

    .line 165
    .local v11, "componentPower":D
    invoke-virtual {v0, v10}, Landroid/os/PowerComponents;->getUsageDurationMillis(Landroid/os/BatteryConsumer$Key;)J

    move-result-wide v13

    .line 166
    .local v13, "durationMs":J
    const-wide/16 v15, 0x0

    if-eqz p2, :cond_33

    cmpl-double v17, v11, v5

    if-nez v17, :cond_33

    cmp-long v17, v13, v15

    if-nez v17, :cond_33

    .line 167
    goto :goto_5a

    .line 170
    :cond_33
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    const-string v1, " "

    .line 172
    invoke-virtual {v10}, Landroid/os/BatteryConsumer$Key;->toShortString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    invoke-static {v11, v12}, Landroid/os/BatteryStats;->formatCharge(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    cmp-long v5, v13, v15

    if-eqz v5, :cond_5a

    .line 177
    const-string v5, " ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    invoke-static {v2, v13, v14}, Landroid/os/BatteryStats;->formatTimeMsNoSpace(Ljava/lang/StringBuilder;J)V

    .line 179
    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .end local v10    # "key":Landroid/os/BatteryConsumer$Key;
    .end local v11    # "componentPower":D
    .end local v13    # "durationMs":J
    :cond_5a
    :goto_5a
    add-int/lit8 v9, v9, 0x1

    const-wide/16 v5, 0x0

    goto :goto_1a

    .line 162
    :cond_5f
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 184
    .end local v3    # "componentId":I
    :cond_62
    iget-object v3, v0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v3, v3, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v3, v3, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    .line 185
    .local v3, "customComponentCount":I
    const/16 v4, 0x3e8

    .line 186
    .local v4, "customComponentId":I
    :goto_6a
    add-int/lit16 v5, v3, 0x3e8

    if-ge v4, v5, :cond_97

    .line 189
    nop

    .line 190
    invoke-virtual {v0, v4}, Landroid/os/PowerComponents;->getConsumedPowerForCustomComponent(I)D

    move-result-wide v5

    .line 191
    .local v5, "customComponentPower":D
    if-eqz p2, :cond_7c

    const-wide/16 v8, 0x0

    cmpl-double v10, v5, v8

    if-nez v10, :cond_7e

    .line 192
    goto :goto_94

    .line 191
    :cond_7c
    const-wide/16 v8, 0x0

    .line 194
    :cond_7e
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    const-string v1, " "

    .line 196
    invoke-virtual {v0, v4}, Landroid/os/PowerComponents;->getCustomPowerComponentName(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-static {v5, v6}, Landroid/os/BatteryStats;->formatCharge(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    .end local v5    # "customComponentPower":D
    :goto_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_6a

    .line 201
    .end local v4    # "customComponentId":I
    :cond_97
    move-object/from16 v4, p1

    invoke-virtual {v4, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 202
    return-void
.end method

.method public blacklist getConsumedPower(Landroid/os/BatteryConsumer$Dimensions;)D
    .registers 8
    .param p1, "dimensions"    # Landroid/os/BatteryConsumer$Dimensions;

    .line 59
    iget v0, p1, Landroid/os/BatteryConsumer$Dimensions;->powerComponent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_18

    .line 60
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget v2, p1, Landroid/os/BatteryConsumer$Dimensions;->powerComponent:I

    iget v3, p1, Landroid/os/BatteryConsumer$Dimensions;->processState:I

    invoke-virtual {v1, v2, v3}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKeyOrThrow(II)Landroid/os/BatteryConsumer$Key;

    move-result-object v1

    iget v1, v1, Landroid/os/BatteryConsumer$Key;->mPowerColumnIndex:I

    invoke-virtual {v0, v1}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getDouble(I)D

    move-result-wide v0

    return-wide v0

    .line 62
    :cond_18
    iget v0, p1, Landroid/os/BatteryConsumer$Dimensions;->processState:I

    if-eqz v0, :cond_5d

    .line 63
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v0, v0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-boolean v0, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateDataIncluded:Z

    if-eqz v0, :cond_44

    .line 67
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v0, v0, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-object v0, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateKeys:[[Landroid/os/BatteryConsumer$Key;

    iget v1, p1, Landroid/os/BatteryConsumer$Dimensions;->processState:I

    aget-object v0, v0, v1

    .line 69
    .local v0, "keys":[Landroid/os/BatteryConsumer$Key;
    const-wide/16 v1, 0x0

    .line 70
    .local v1, "totalPowerMah":D
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_33
    if-ltz v3, :cond_43

    .line 71
    iget-object v4, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    aget-object v5, v0, v3

    iget v5, v5, Landroid/os/BatteryConsumer$Key;->mPowerColumnIndex:I

    invoke-virtual {v4, v5}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getDouble(I)D

    move-result-wide v4

    add-double/2addr v1, v4

    .line 70
    add-int/lit8 v3, v3, -0x1

    goto :goto_33

    .line 73
    .end local v3    # "i":I
    :cond_43
    return-wide v1

    .line 64
    .end local v0    # "keys":[Landroid/os/BatteryConsumer$Key;
    .end local v1    # "totalPowerMah":D
    :cond_44
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No data included in BatteryUsageStats for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_5d
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->totalConsumedPowerColumnIndex:I

    invoke-virtual {v0, v1}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getConsumedPower(Landroid/os/BatteryConsumer$Key;)D
    .registers 4
    .param p1, "key"    # Landroid/os/BatteryConsumer$Key;

    .line 87
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget v1, p1, Landroid/os/BatteryConsumer$Key;->mPowerColumnIndex:I

    invoke-virtual {v0, v1}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getDouble(I)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getConsumedPowerForCustomComponent(I)D
    .registers 6
    .param p1, "componentId"    # I

    .line 97
    add-int/lit16 v0, p1, -0x3e8

    .line 98
    .local v0, "index":I
    if-ltz v0, :cond_1a

    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    if-ge v0, v1, :cond_1a

    .line 99
    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->firstCustomConsumedPowerColumn:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getDouble(I)D

    move-result-wide v1

    return-wide v1

    .line 101
    :cond_1a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported custom power component ID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist getCustomPowerComponentName(I)Ljava/lang/String;
    .registers 7
    .param p1, "componentId"    # I

    .line 107
    add-int/lit16 v0, p1, -0x3e8

    .line 108
    .local v0, "index":I
    const-string v1, "Unsupported custom power component ID: "

    if-ltz v0, :cond_2f

    iget-object v2, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    if-ge v0, v2, :cond_2f

    .line 110
    :try_start_e
    iget-object v2, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentNames:[Ljava/lang/String;

    aget-object v1, v2, v0
    :try_end_16
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_e .. :try_end_16} :catch_17

    return-object v1

    .line 111
    :catch_17
    move-exception v2

    .line 112
    .local v2, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 116
    .end local v2    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :cond_2f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method blacklist getPowerModel(Landroid/os/BatteryConsumer$Key;)I
    .registers 4
    .param p1, "key"    # Landroid/os/BatteryConsumer$Key;

    .line 123
    iget v0, p1, Landroid/os/BatteryConsumer$Key;->mPowerModelColumnIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    .line 127
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget v1, p1, Landroid/os/BatteryConsumer$Key;->mPowerModelColumnIndex:I

    invoke-virtual {v0, v1}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getInt(I)I

    move-result v0

    return v0

    .line 124
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Power model IDs were not requested in the BatteryUsageStatsQuery"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsageDurationForCustomComponentMillis(I)J
    .registers 6
    .param p1, "componentId"    # I

    .line 148
    add-int/lit16 v0, p1, -0x3e8

    .line 149
    .local v0, "index":I
    if-ltz v0, :cond_1a

    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v1, v1, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    if-ge v0, v1, :cond_1a

    .line 150
    iget-object v1, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->firstCustomUsageDurationColumn:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getLong(I)J

    move-result-wide v1

    return-wide v1

    .line 152
    :cond_1a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported custom power component ID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist getUsageDurationMillis(Landroid/os/BatteryConsumer$Key;)J
    .registers 4
    .param p1, "key"    # Landroid/os/BatteryConsumer$Key;

    .line 138
    iget-object v0, p0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget v1, p1, Landroid/os/BatteryConsumer$Key;->mDurationColumnIndex:I

    invoke-virtual {v0, v1}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method blacklist hasStatsProtoData()Z
    .registers 2

    .line 206
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/os/PowerComponents;->writeStatsProtoImpl(Landroid/util/proto/ProtoOutputStream;)Z

    move-result v0

    return v0
.end method

.method blacklist writeStatsProto(Landroid/util/proto/ProtoOutputStream;)V
    .registers 2
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    .line 211
    invoke-direct {p0, p1}, Landroid/os/PowerComponents;->writeStatsProtoImpl(Landroid/util/proto/ProtoOutputStream;)Z

    .line 212
    return-void
.end method

.method blacklist writeToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    .registers 26
    .param p1, "serializer"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    const-string/jumbo v3, "power_components"

    invoke-interface {v1, v2, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 332
    const/4 v4, 0x0

    .local v4, "componentId":I
    :goto_c
    const/16 v5, 0x12

    const-string v6, "duration"

    const-string/jumbo v7, "power"

    const-string/jumbo v8, "id"

    const-wide/16 v11, 0x0

    if-ge v4, v5, :cond_9f

    .line 334
    iget-object v5, v0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    invoke-virtual {v5, v4}, Landroid/os/BatteryConsumer$BatteryConsumerData;->getKeys(I)[Landroid/os/BatteryConsumer$Key;

    move-result-object v5

    .line 335
    .local v5, "keys":[Landroid/os/BatteryConsumer$Key;
    array-length v13, v5

    const/4 v14, 0x0

    :goto_22
    if-ge v14, v13, :cond_96

    aget-object v15, v5, v14

    .line 336
    .local v15, "key":Landroid/os/BatteryConsumer$Key;
    move-object/from16 v17, v3

    invoke-virtual {v0, v15}, Landroid/os/PowerComponents;->getConsumedPower(Landroid/os/BatteryConsumer$Key;)D

    move-result-wide v2

    .line 337
    .local v2, "powerMah":D
    invoke-virtual {v0, v15}, Landroid/os/PowerComponents;->getUsageDurationMillis(Landroid/os/BatteryConsumer$Key;)J

    move-result-wide v9

    .line 338
    .local v9, "durationMs":J
    cmpl-double v20, v2, v11

    if-nez v20, :cond_3f

    const-wide/16 v18, 0x0

    cmp-long v20, v9, v18

    if-nez v20, :cond_3f

    .line 339
    move-object/from16 v22, v5

    move/from16 v23, v13

    goto :goto_8a

    .line 342
    :cond_3f
    const-string v11, "component"

    const/4 v12, 0x0

    invoke-interface {v1, v12, v11}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 343
    invoke-interface {v1, v12, v8, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 344
    iget v12, v15, Landroid/os/BatteryConsumer$Key;->processState:I

    if-eqz v12, :cond_5a

    .line 345
    const-string/jumbo v12, "process_state"

    move-object/from16 v22, v5

    .end local v5    # "keys":[Landroid/os/BatteryConsumer$Key;
    .local v22, "keys":[Landroid/os/BatteryConsumer$Key;
    iget v5, v15, Landroid/os/BatteryConsumer$Key;->processState:I

    move/from16 v23, v13

    const/4 v13, 0x0

    invoke-interface {v1, v13, v12, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_5f

    .line 344
    .end local v22    # "keys":[Landroid/os/BatteryConsumer$Key;
    .restart local v5    # "keys":[Landroid/os/BatteryConsumer$Key;
    :cond_5a
    move-object/from16 v22, v5

    move/from16 v23, v13

    const/4 v13, 0x0

    .line 348
    .end local v5    # "keys":[Landroid/os/BatteryConsumer$Key;
    .restart local v22    # "keys":[Landroid/os/BatteryConsumer$Key;
    :goto_5f
    const-wide/16 v20, 0x0

    cmpl-double v5, v2, v20

    if-eqz v5, :cond_68

    .line 349
    invoke-interface {v1, v13, v7, v2, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeDouble(Ljava/lang/String;Ljava/lang/String;D)Lorg/xmlpull/v1/XmlSerializer;

    .line 351
    :cond_68
    const-wide/16 v18, 0x0

    cmp-long v5, v9, v18

    if-eqz v5, :cond_71

    .line 352
    invoke-interface {v1, v13, v6, v9, v10}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 354
    :cond_71
    iget-object v5, v0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v5, v5, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget-boolean v5, v5, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->powerModelsIncluded:Z

    if-eqz v5, :cond_86

    .line 355
    nop

    .line 356
    invoke-virtual {v0, v15}, Landroid/os/PowerComponents;->getPowerModel(Landroid/os/BatteryConsumer$Key;)I

    move-result v5

    .line 355
    const-string/jumbo v12, "model"

    const/4 v13, 0x0

    invoke-interface {v1, v13, v12, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_87

    .line 354
    :cond_86
    const/4 v13, 0x0

    .line 358
    :goto_87
    invoke-interface {v1, v13, v11}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 335
    .end local v2    # "powerMah":D
    .end local v9    # "durationMs":J
    .end local v15    # "key":Landroid/os/BatteryConsumer$Key;
    :goto_8a
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v17

    move-object/from16 v5, v22

    move/from16 v13, v23

    const/4 v2, 0x0

    const-wide/16 v11, 0x0

    goto :goto_22

    .end local v22    # "keys":[Landroid/os/BatteryConsumer$Key;
    .restart local v5    # "keys":[Landroid/os/BatteryConsumer$Key;
    :cond_96
    move-object/from16 v17, v3

    move-object/from16 v22, v5

    .line 333
    .end local v5    # "keys":[Landroid/os/BatteryConsumer$Key;
    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x0

    goto/16 :goto_c

    .line 332
    :cond_9f
    move-object/from16 v17, v3

    .line 362
    .end local v4    # "componentId":I
    iget-object v2, v0, Landroid/os/PowerComponents;->mData:Landroid/os/BatteryConsumer$BatteryConsumerData;

    iget-object v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerData;->layout:Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;

    iget v2, v2, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    add-int/lit16 v2, v2, 0x3e8

    .line 364
    .local v2, "customComponentEnd":I
    const/16 v3, 0x3e8

    .line 365
    .local v3, "componentId":I
    :goto_ab
    if-ge v3, v2, :cond_e8

    .line 367
    invoke-virtual {v0, v3}, Landroid/os/PowerComponents;->getConsumedPowerForCustomComponent(I)D

    move-result-wide v4

    .line 368
    .local v4, "powerMah":D
    invoke-virtual {v0, v3}, Landroid/os/PowerComponents;->getUsageDurationForCustomComponentMillis(I)J

    move-result-wide v9

    .line 369
    .restart local v9    # "durationMs":J
    const-wide/16 v11, 0x0

    cmpl-double v13, v4, v11

    if-nez v13, :cond_c7

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-nez v13, :cond_c7

    .line 370
    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    goto :goto_e5

    .line 373
    :cond_c7
    const-string v11, "custom_component"

    const/4 v12, 0x0

    invoke-interface {v1, v12, v11}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 374
    invoke-interface {v1, v12, v8, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 375
    const-wide/16 v13, 0x0

    cmpl-double v15, v4, v13

    if-eqz v15, :cond_d9

    .line 376
    invoke-interface {v1, v12, v7, v4, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeDouble(Ljava/lang/String;Ljava/lang/String;D)Lorg/xmlpull/v1/XmlSerializer;

    .line 378
    :cond_d9
    const-wide/16 v15, 0x0

    cmp-long v18, v9, v15

    if-eqz v18, :cond_e2

    .line 379
    invoke-interface {v1, v12, v6, v9, v10}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeLong(Ljava/lang/String;Ljava/lang/String;J)Lorg/xmlpull/v1/XmlSerializer;

    .line 381
    :cond_e2
    invoke-interface {v1, v12, v11}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 366
    .end local v4    # "powerMah":D
    .end local v9    # "durationMs":J
    :goto_e5
    add-int/lit8 v3, v3, 0x1

    goto :goto_ab

    .line 365
    :cond_e8
    const/4 v12, 0x0

    .line 384
    .end local v3    # "componentId":I
    move-object/from16 v3, v17

    invoke-interface {v1, v12, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 385
    return-void
.end method
