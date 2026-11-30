.class public abstract Lcom/android/server/ranging/common/RangingUtils;
.super Ljava/lang/Object;
.source "RangingUtils.java"


# direct methods
.method public static bitset(Ljava/util/Collection;)I
    .registers 2

    .line 246
    invoke-static {}, Ljava/util/function/IntUnaryOperator;->identity()Ljava/util/function/IntUnaryOperator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/ranging/common/RangingUtils;->bitset(Ljava/util/Collection;Ljava/util/function/IntUnaryOperator;)I

    move-result p0

    return p0
.end method

.method public static bitset(Ljava/util/Collection;Ljava/util/function/IntUnaryOperator;)I
    .registers 5

    .line 254
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    .line 255
    invoke-interface {p1, v1}, Ljava/util/function/IntUnaryOperator;->applyAsInt(I)I

    move-result v1

    shl-int v1, v2, v1

    or-int/2addr v0, v1

    goto :goto_5

    :cond_1e
    return v0
.end method

.method public static bitset(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 2

    .line 230
    invoke-static {}, Ljava/util/function/IntUnaryOperator;->identity()Ljava/util/function/IntUnaryOperator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/ranging/common/RangingUtils;->bitset(ILjava/util/function/IntUnaryOperator;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public static bitset(ILjava/util/function/IntUnaryOperator;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 6

    .line 237
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->builder()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    if-eqz p0, :cond_1c

    and-int/lit8 v2, p0, 0x1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_17

    .line 239
    invoke-interface {p1, v1}, Ljava/util/function/IntUnaryOperator;->applyAsInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    :cond_17
    add-int/lit8 v1, v1, 0x1

    ushr-int/lit8 p0, p0, 0x1

    goto :goto_5

    .line 242
    :cond_1c
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public static byteArrayToIntegerList([B)Ljava/util/List;
    .registers 5

    if-nez p0, :cond_8

    .line 263
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 265
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 266
    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_1e

    aget-byte v3, p0, v2

    .line 267
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1e
    return-object v0
.end method

.method public static convertBluetoothReasonCode(I)I
    .registers 6

    .line 0
    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p0, v1, :cond_20

    const/4 v2, 0x2

    if-eq p0, v2, :cond_20

    if-eq p0, v0, :cond_20

    const/4 v3, 0x6

    if-eq p0, v3, :cond_1f

    const/16 v4, 0x9

    if-eq p0, v4, :cond_1f

    const/16 v4, 0x514

    if-eq p0, v4, :cond_1d

    packed-switch p0, :pswitch_data_22

    const/4 p0, 0x0

    return p0

    :pswitch_19
    return v2

    :pswitch_1a
    const/4 p0, 0x4

    return p0

    :pswitch_1c
    return v1

    :cond_1d
    :pswitch_1d
    const/4 p0, 0x5

    return p0

    :cond_1f
    :pswitch_1f
    return v3

    :cond_20
    :pswitch_20
    return v0

    nop

    :pswitch_data_22
    .packed-switch 0xb
        :pswitch_20
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1d
        :pswitch_1c
        :pswitch_1a
        :pswitch_19
        :pswitch_1a
        :pswitch_1f
        :pswitch_20
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1d
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
    .end packed-switch
.end method

.method public static convertNanosToMillis(J)J
    .registers 4

    const-wide/32 v0, 0xf4240

    .line 112
    div-long/2addr p0, v0

    return-wide p0
.end method

.method public static macAddressToBytes(Ljava/lang/String;)[B
    .registers 6

    .line 74
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45

    const/4 v0, 0x6

    .line 78
    new-array v1, v0, [B

    const/16 v2, 0x3a

    .line 79
    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/base/Splitter;->on(C)Lcom/android/x/ranging/com/google/common/base/Splitter;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/android/x/ranging/com/google/common/base/Splitter;->splitToList(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p0

    .line 80
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v0, :cond_3e

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v0, :cond_3d

    .line 84
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "0x"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_3d
    return-object v1

    .line 81
    :cond_3e
    const-string p0, "Invalid MAC address format"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_43
    const/4 p0, 0x0

    return-object p0

    .line 75
    :cond_45
    const-string p0, "MAC address cannot be empty"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_43
.end method

.method public static macAddressToString([B)Ljava/lang/String;
    .registers 6

    if-eqz p0, :cond_3b

    .line 54
    array-length v0, p0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3b

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 58
    array-length v1, p0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_32

    aget-byte v3, p0, v2

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_1e

    const/16 v4, 0x3a

    .line 60
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 62
    :cond_1e
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 64
    :cond_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Ascii;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :cond_3b
    const-string p0, "Invalid mac address byte array"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static privateAddressIfUserBuild(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 199
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "00:00:00:00:00:00"

    :cond_c
    return-object p0
.end method

.method public static setMeasurementsLimitTimeout(Landroid/app/AlarmManager;Landroid/app/AlarmManager$OnAlarmListener;II)V
    .registers 15

    if-nez p0, :cond_3

    return-void

    .line 124
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    int-to-long p2, p3

    mul-long/2addr v2, p2

    add-long v6, v0, v2

    const-string v8, "measurementTimeLimitExceeded"

    const/4 v10, 0x0

    const/4 v5, 0x2

    move-object v4, p0

    move-object v9, p1

    .line 122
    invoke-virtual/range {v4 .. v10}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method public static technologyBitset(Ljava/util/Collection;)Lcom/android/server/ranging/oob/packets/TechnologySet;
    .registers 4

    .line 203
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;-><init>()V

    .line 204
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    :pswitch_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingTechnology;

    .line 205
    sget-object v2, Lcom/android/server/ranging/common/RangingUtils$1;->$SwitchMap$com$android$server$ranging$RangingTechnology:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_3c

    goto :goto_9

    .line 210
    :pswitch_22
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiPd(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    goto :goto_9

    .line 209
    :pswitch_26
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleRssi(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    goto :goto_9

    .line 208
    :pswitch_2a
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiNanRtt(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    goto :goto_9

    .line 207
    :pswitch_2e
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleCs(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    goto :goto_9

    .line 206
    :pswitch_32
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setUwb(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    goto :goto_9

    .line 216
    :cond_36
    invoke-virtual {v0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->build()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_32
        :pswitch_2e
        :pswitch_2a
        :pswitch_26
        :pswitch_22
        :pswitch_9
    .end packed-switch
.end method

.method public static technologyBitset(Lcom/android/server/ranging/oob/packets/TechnologySet;)Ljava/util/EnumSet;
    .registers 3

    .line 220
    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 221
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getUwb()Z

    move-result v1

    if-eqz v1, :cond_11

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_11
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getBleCs()Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_1c
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getWifiNanRtt()Z

    move-result v1

    if-eqz v1, :cond_27

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_27
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getBleRssi()Z

    move-result v1

    if-eqz v1, :cond_32

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 225
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getWifiPd()Z

    move-result p0

    if-eqz p0, :cond_3d

    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->WIFI_PD:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, p0}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_3d
    return-object v0
.end method
