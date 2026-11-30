.class public Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;
.super Ljava/lang/Object;
.source "SatelliteServiceUtils.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist fromNtnSignalStrength(Landroid/telephony/satellite/stub/NtnSignalStrength;)Landroid/telephony/satellite/NtnSignalStrength;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 220
    new-instance v0, Landroid/telephony/satellite/NtnSignalStrength;

    iget p0, p0, Landroid/telephony/satellite/stub/NtnSignalStrength;->signalStrengthLevel:I

    invoke-direct {v0, p0}, Landroid/telephony/satellite/NtnSignalStrength;-><init>(I)V

    return-object v0
.end method

.method public static blacklist fromPointingInfo(Landroid/telephony/satellite/stub/PointingInfo;)Landroid/telephony/satellite/PointingInfo;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 198
    :cond_4
    new-instance v0, Landroid/telephony/satellite/PointingInfo;

    iget v1, p0, Landroid/telephony/satellite/stub/PointingInfo;->satelliteAzimuth:F

    iget p0, p0, Landroid/telephony/satellite/stub/PointingInfo;->satelliteElevation:F

    invoke-direct {v0, v1, p0}, Landroid/telephony/satellite/PointingInfo;-><init>(FF)V

    return-object v0
.end method

.method public static blacklist fromSatelliteCapabilities(Landroid/telephony/satellite/stub/SatelliteCapabilities;)Landroid/telephony/satellite/SatelliteCapabilities;
    .registers 8
    .param p0    # Landroid/telephony/satellite/stub/SatelliteCapabilities;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 169
    :cond_4
    iget-object v0, p0, Landroid/telephony/satellite/stub/SatelliteCapabilities;->supportedRadioTechnologies:[I

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 170
    new-array v0, v1, [I

    .line 172
    :cond_b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 173
    iget-object v3, p0, Landroid/telephony/satellite/stub/SatelliteCapabilities;->antennaPositionKeys:[I

    .line 174
    iget-object v4, p0, Landroid/telephony/satellite/stub/SatelliteCapabilities;->antennaPositionValues:[Landroid/telephony/satellite/AntennaPosition;

    if-eqz v3, :cond_2d

    if-eqz v4, :cond_2d

    .line 175
    array-length v5, v3

    array-length v6, v4

    if-ne v5, v6, :cond_2d

    .line 177
    :goto_1c
    array-length v5, v3

    if-ge v1, v5, :cond_2d

    .line 178
    aget v5, v3, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget-object v6, v4, v1

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 182
    :cond_2d
    new-instance v1, Landroid/telephony/satellite/SatelliteCapabilities;

    .line 183
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils$$ExternalSyntheticLambda0;-><init>()V

    .line 184
    invoke-interface {v0, v3}, Ljava/util/stream/IntStream;->map(Ljava/util/function/IntUnaryOperator;)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 185
    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iget-boolean v3, p0, Landroid/telephony/satellite/stub/SatelliteCapabilities;->isPointingRequired:Z

    iget p0, p0, Landroid/telephony/satellite/stub/SatelliteCapabilities;->maxBytesPerOutgoingDatagram:I

    invoke-direct {v1, v0, v3, p0, v2}, Landroid/telephony/satellite/SatelliteCapabilities;-><init>(Ljava/util/Set;ZILjava/util/Map;)V

    return-object v1
.end method

.method public static blacklist fromSatelliteDatagram(Landroid/telephony/satellite/stub/SatelliteDatagram;)Landroid/telephony/satellite/SatelliteDatagram;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 209
    :cond_4
    iget-object p0, p0, Landroid/telephony/satellite/stub/SatelliteDatagram;->data:[B

    if-nez p0, :cond_b

    const/4 p0, 0x0

    new-array p0, p0, [B

    .line 210
    :cond_b
    new-instance v0, Landroid/telephony/satellite/SatelliteDatagram;

    invoke-direct {v0, p0}, Landroid/telephony/satellite/SatelliteDatagram;-><init>([B)V

    return-object v0
.end method

.method public static blacklist fromSatelliteError(I)I
    .registers 4

    const/4 v0, 0x3

    packed-switch p0, :pswitch_data_4a

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received invalid satellite service error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    return v0

    :pswitch_19
    const/16 p0, 0x13

    return p0

    :pswitch_1c
    const/16 p0, 0x12

    return p0

    :pswitch_1f
    const/16 p0, 0x11

    return p0

    :pswitch_22
    const/16 p0, 0x10

    return p0

    :pswitch_25
    const/16 p0, 0xf

    return p0

    :pswitch_28
    const/16 p0, 0xe

    return p0

    :pswitch_2b
    const/16 p0, 0xd

    return p0

    :pswitch_2e
    const/16 p0, 0xc

    return p0

    :pswitch_31
    const/16 p0, 0xb

    return p0

    :pswitch_34
    const/16 p0, 0xa

    return p0

    :pswitch_37
    const/16 p0, 0x9

    return p0

    :pswitch_3a
    const/16 p0, 0x8

    return p0

    :pswitch_3d
    const/4 p0, 0x7

    return p0

    :pswitch_3f
    const/4 p0, 0x5

    return p0

    :pswitch_41
    const/4 p0, 0x4

    return p0

    :pswitch_43
    return v0

    :pswitch_44
    const/4 p0, 0x2

    return p0

    :pswitch_46
    const/4 p0, 0x1

    return p0

    :pswitch_48
    const/4 p0, 0x0

    return p0

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_48
        :pswitch_46
        :pswitch_44
        :pswitch_43
        :pswitch_41
        :pswitch_3f
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
    .end packed-switch
.end method

.method public static blacklist fromSatelliteModemState(I)I
    .registers 3

    packed-switch p0, :pswitch_data_2a

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received invalid modem state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    :pswitch_19
    const/4 p0, 0x7

    return p0

    :pswitch_1b
    const/4 p0, 0x6

    return p0

    :pswitch_1d
    const/4 p0, 0x5

    return p0

    :pswitch_1f
    const/4 p0, 0x4

    return p0

    :pswitch_21
    const/4 p0, 0x3

    return p0

    :pswitch_23
    const/4 p0, 0x2

    return p0

    :pswitch_25
    const/4 p0, 0x1

    return p0

    :pswitch_27
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_27
        :pswitch_25
        :pswitch_23
        :pswitch_21
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
        :pswitch_19
    .end packed-switch
.end method

.method public static blacklist fromSatelliteRadioTechnology(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_25

    const/4 v1, 0x2

    if-eq p0, v0, :cond_24

    const/4 v0, 0x3

    if-eq p0, v1, :cond_23

    if-eq p0, v0, :cond_21

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received invalid radio technology: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_21
    const/4 p0, 0x4

    return p0

    :cond_23
    return v0

    :cond_24
    return v1

    :cond_25
    return v0
.end method

.method public static blacklist getPhone()Lcom/android/internal/telephony/Phone;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 376
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getPhone(I)Lcom/android/internal/telephony/Phone;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 385
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I
    .registers 5
    .param p0    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 247
    iget-object v0, p0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    goto :goto_45

    .line 251
    :cond_6
    instance-of v1, v0, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    if-eqz v1, :cond_2b

    .line 252
    check-cast v0, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    invoke-virtual {v0}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;->getErrorCode()I

    move-result v0

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " SatelliteException: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    move p0, v0

    goto :goto_45

    .line 255
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " unknown exception: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 258
    :goto_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " error: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->logd(Ljava/lang/String;)V

    return p0
.end method

.method public static blacklist getValidSatelliteSubId(ILandroid/content/Context;)I
    .registers 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 269
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 271
    :try_start_4
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v2

    .line 272
    invoke-virtual {p1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-virtual {v2, p0, v3, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isActiveSubId(ILjava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_35

    if-eqz p1, :cond_1a

    .line 278
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :cond_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 280
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getValidSatelliteSubId: use DEFAULT_SUBSCRIPTION_ID for subId="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->logd(Ljava/lang/String;)V

    const p0, 0x7fffffff

    return p0

    :catchall_35
    move-exception p0

    .line 278
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 279
    throw p0
.end method

.method public static blacklist isLastSosMessage(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x4

    if-eq p0, v0, :cond_9

    const/4 v0, 0x5

    if-ne p0, v0, :cond_7

    goto :goto_9

    :cond_7
    const/4 p0, 0x0

    goto :goto_a

    :cond_9
    :goto_9
    const/4 p0, 0x1

    :goto_a
    return p0
.end method

.method public static blacklist isSosMessage(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    const/4 v1, 0x4

    if-eq p0, v1, :cond_b

    const/4 v1, 0x5

    if-ne p0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :cond_b
    :goto_b
    return v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 389
    const-string v0, "SatelliteServiceUtils"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 393
    const-string v0, "SatelliteServiceUtils"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist mergeStrLists(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 329
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 330
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 331
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 332
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist mergeStrLists(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 342
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 343
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 344
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 345
    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 346
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist parseSupportedSatelliteServices(Landroid/os/PersistableBundle;)Ljava/util/Map;
    .registers 11
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/PersistableBundle;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p0, :cond_b5

    .line 298
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_b5

    .line 302
    :cond_f
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 303
    invoke-static {v2}, Lcom/android/internal/telephony/util/TelephonyUtils;->isValidPlmn(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9f

    .line 304
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 305
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_34
    if-ge v6, v5, :cond_65

    aget v7, v4, v6

    .line 306
    invoke-static {v7}, Lcom/android/internal/telephony/util/TelephonyUtils;->isValidService(I)Z

    move-result v8

    if-eqz v8, :cond_46

    .line 307
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 309
    :cond_46
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "parseSupportedSatelliteServices: invalid service type="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " for plmn="

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    :goto_62
    add-int/lit8 v6, v6, 0x1

    goto :goto_34

    .line 313
    :cond_65
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "parseSupportedSatelliteServices: plmn="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", supportedServicesSet="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/SimultaneousCallingTracker$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/android/internal/telephony/SimultaneousCallingTracker$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    const-string v6, ","

    .line 315
    invoke-static {v6}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    .line 314
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 313
    invoke-static {v4}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->logd(Ljava/lang/String;)V

    .line 316
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_17

    .line 318
    :cond_9f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "parseSupportedSatelliteServices: invalid plmn="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->loge(Ljava/lang/String;)V

    goto/16 :goto_17

    :cond_b5
    :goto_b5
    return-object v0
.end method

.method public static blacklist toSatelliteDatagram(Landroid/telephony/satellite/SatelliteDatagram;)Landroid/telephony/satellite/stub/SatelliteDatagram;
    .registers 2
    .param p0    # Landroid/telephony/satellite/SatelliteDatagram;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 230
    new-instance v0, Landroid/telephony/satellite/stub/SatelliteDatagram;

    invoke-direct {v0}, Landroid/telephony/satellite/stub/SatelliteDatagram;-><init>()V

    .line 232
    invoke-virtual {p0}, Landroid/telephony/satellite/SatelliteDatagram;->getSatelliteDatagram()[B

    move-result-object p0

    iput-object p0, v0, Landroid/telephony/satellite/stub/SatelliteDatagram;->data:[B

    return-object v0
.end method
