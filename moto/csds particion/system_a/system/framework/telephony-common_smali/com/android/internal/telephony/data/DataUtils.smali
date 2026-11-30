.class public Lcom/android/internal/telephony/data/DataUtils;
.super Ljava/lang/Object;
.source "DataUtils.java"


# static fields
.field public static final blacklist NET_CAPABILITY_NOT_BANDWIDTH_CONSTRAINED:I = 0x25

.field private static final blacklist TIME_FORMAT:Ljava/text/SimpleDateFormat;


# direct methods
.method public static synthetic blacklist $r8$lambda$NVKzFl_szK0_nbn2i6s1iZEORUw(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataUtils;->lambda$getGroupedNetworkRequestList$4(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$XL0qZSme6PJM01fto2eWYDpjNkw(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->lambda$getGroupedNetworkRequestList$2(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$c8l4SU8uiuonOy3hd23ZRSrh7C8(Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->lambda$getGroupedNetworkRequestList$0(Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$iaFW5gtHch1G8X3tAHDTvN9E3vY(Ljava/util/Set;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->lambda$getGroupedNetworkRequestList$1(Ljava/util/Set;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$j1jJU96Toym8baWOwKhKnueCojo(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->lambda$getGroupedNetworkRequestList$3(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 64
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/android/internal/telephony/data/DataUtils;->TIME_FORMAT:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist apnTypeToNetworkCapability(I)I
    .registers 1

    .line 0
    sparse-switch p0, :sswitch_data_2c

    const/4 p0, -0x1

    goto :goto_2a

    :sswitch_5
    const/16 p0, 0x8

    goto :goto_2a

    :sswitch_8
    const/16 p0, 0x1d

    goto :goto_2a

    :sswitch_b
    const/16 p0, 0x1f

    goto :goto_2a

    :sswitch_e
    const/16 p0, 0x1e

    goto :goto_2a

    :sswitch_11
    const/16 p0, 0x9

    goto :goto_2a

    :sswitch_14
    const/16 p0, 0x17

    goto :goto_2a

    :sswitch_17
    const/16 p0, 0xa

    goto :goto_2a

    :sswitch_1a
    const/4 p0, 0x7

    goto :goto_2a

    :sswitch_1c
    const/4 p0, 0x5

    goto :goto_2a

    :sswitch_1e
    const/4 p0, 0x4

    goto :goto_2a

    :sswitch_20
    const/4 p0, 0x3

    goto :goto_2a

    :sswitch_22
    const/16 p0, 0xc

    goto :goto_2a

    :sswitch_25
    const/4 p0, 0x2

    goto :goto_2a

    :sswitch_27
    const/4 p0, 0x1

    goto :goto_2a

    :sswitch_29
    const/4 p0, 0x0

    :goto_2a
    return p0

    nop

    :sswitch_data_2c
    .sparse-switch
        0x2 -> :sswitch_29
        0x4 -> :sswitch_27
        0x8 -> :sswitch_25
        0x11 -> :sswitch_22
        0x20 -> :sswitch_20
        0x40 -> :sswitch_1e
        0x80 -> :sswitch_1c
        0x100 -> :sswitch_1a
        0x200 -> :sswitch_17
        0x400 -> :sswitch_14
        0x800 -> :sswitch_11
        0x1000 -> :sswitch_e
        0x2000 -> :sswitch_b
        0x4000 -> :sswitch_8
        0x8000 -> :sswitch_5
    .end sparse-switch
.end method

.method public static blacklist connectivityTransportToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_3c

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3a

    .line 210
    :pswitch_1a
    const-string p0, "SATELLITE"

    goto :goto_3a

    .line 209
    :pswitch_1d
    const-string p0, "THREAD"

    goto :goto_3a

    .line 208
    :pswitch_20
    const-string p0, "USB"

    goto :goto_3a

    .line 207
    :pswitch_23
    const-string p0, "TEST"

    goto :goto_3a

    .line 206
    :pswitch_26
    const-string p0, "LOWPAN"

    goto :goto_3a

    .line 205
    :pswitch_29
    const-string p0, "WIFI_AWARE"

    goto :goto_3a

    .line 204
    :pswitch_2c
    const-string p0, "VPN"

    goto :goto_3a

    .line 203
    :pswitch_2f
    const-string p0, "ETHERNET"

    goto :goto_3a

    .line 202
    :pswitch_32
    const-string p0, "BLUETOOTH"

    goto :goto_3a

    .line 201
    :pswitch_35
    const-string p0, "WIFI"

    goto :goto_3a

    .line 200
    :pswitch_38
    const-string p0, "CELLULAR"

    :goto_3a
    return-object p0

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method public static blacklist connectivityTransportsToString([I)Ljava/lang/String;
    .registers 2
    .param p0    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 186
    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, "|"

    .line 187
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static blacklist dataActivityToString(I)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_48

    const/4 v0, 0x1

    if-eq p0, v0, :cond_45

    const/4 v0, 0x2

    if-eq p0, v0, :cond_42

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3c

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown data activity("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UNKNOWN("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4a

    .line 518
    :cond_3c
    const-string p0, "DORMANT"

    goto :goto_4a

    .line 517
    :cond_3f
    const-string p0, "INOUT"

    goto :goto_4a

    .line 516
    :cond_42
    const-string p0, "OUT"

    goto :goto_4a

    .line 515
    :cond_45
    const-string p0, "IN"

    goto :goto_4a

    .line 514
    :cond_48
    const-string p0, "NONE"

    :goto_4a
    return-object p0
.end method

.method public static blacklist elapsedTimeToString(J)Ljava/lang/String;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_15

    .line 358
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 359
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    add-long/2addr v0, p0

    .line 358
    invoke-static {v0, v1}, Lcom/android/internal/telephony/data/DataUtils;->systemTimeToString(J)Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    .line 359
    :cond_15
    const-string p0, "never"

    :goto_17
    return-object p0
.end method

.method public static blacklist getGroupedNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/flags/FeatureFlags;)Ljava/util/List;
    .registers 9
    .param p0    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;",
            ">;"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 403
    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result p1

    if-eqz p1, :cond_83

    .line 408
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    .line 409
    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 410
    new-instance v2, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;

    .line 411
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v3

    .line 412
    invoke-interface {v3}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v3

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 413
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v4

    .line 414
    invoke-virtual {v4}, Landroid/net/NetworkRequest;->getEnterpriseIds()[I

    move-result-object v4

    .line 413
    invoke-static {v4}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v4

    .line 415
    invoke-interface {v4}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v4

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 416
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getTransportTypes()[I

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v5

    .line 417
    invoke-interface {v5}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v5

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    new-instance v3, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda1;-><init>()V

    .line 410
    invoke-interface {p1, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 419
    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    goto :goto_14

    .line 421
    :cond_7a
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_120

    .line 424
    :cond_83
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    .line 425
    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_bd

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 426
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v2

    .line 427
    invoke-interface {v2}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    new-instance v3, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda2;-><init>()V

    .line 426
    invoke-interface {p1, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 428
    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    goto :goto_8c

    .line 431
    :cond_bd
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_120

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 432
    invoke-virtual {p1}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda3;-><init>()V

    .line 433
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 435
    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 436
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_ec

    .line 437
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c5

    .line 441
    :cond_ec
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    .line 442
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_118

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 443
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilityDifferentiator()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda4;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 444
    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    goto :goto_f5

    .line 446
    :cond_118
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_c5

    .line 450
    :cond_120
    :goto_120
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda5;-><init>()V

    .line 451
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 453
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static blacklist getNetworkCapabilitiesFromString(Ljava/lang/String;)Ljava/util/Set;
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 112
    const-string v0, "(\\s*[a-zA-Z_]+\\s*)(\\|\\s*[a-zA-Z_]+\\s*)*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 p0, -0x1

    .line 113
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 115
    :cond_12
    const-string v0, "\\s*\\|\\s*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule$$ExternalSyntheticLambda0;-><init>()V

    .line 116
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda17;-><init>()V

    .line 117
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 118
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public static blacklist getNetworkCapabilityFromString(Ljava/lang/String;)I
    .registers 14
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/16 v2, 0xc

    const/4 v3, 0x5

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/16 v10, 0xa

    const/16 v11, 0x8

    const/4 v12, -0x1

    sparse-switch v1, :sswitch_data_108

    goto/16 :goto_c9

    :sswitch_1e
    const-string v1, "INTERNET"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v11

    goto/16 :goto_ca

    :sswitch_29
    const-string v1, "PRIORITIZE_LATENCY"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/16 v0, 0xe

    goto/16 :goto_ca

    :sswitch_35
    const-string v1, "XCAP"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/4 v0, 0x6

    goto/16 :goto_ca

    :sswitch_40
    const-string v1, "VSIM"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v10

    goto/16 :goto_ca

    :sswitch_4b
    const-string v1, "SUPL"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v9

    goto/16 :goto_ca

    :sswitch_56
    const-string v1, "FOTA"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v8

    goto/16 :goto_ca

    :sswitch_61
    const-string v1, "EIMS"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/4 v0, 0x7

    goto/16 :goto_ca

    :sswitch_6c
    const-string v1, "RCS"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/16 v0, 0xf

    goto :goto_ca

    :sswitch_77
    const-string v1, "MMS"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v7

    goto :goto_ca

    :sswitch_81
    const-string v1, "MCX"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v6

    goto :goto_ca

    :sswitch_8b
    const-string v1, "IMS"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v5

    goto :goto_ca

    :sswitch_95
    const-string v1, "DUN"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v4

    goto :goto_ca

    :sswitch_9f
    const-string v1, "CBS"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v3

    goto :goto_ca

    :sswitch_a9
    const-string v1, "BIP"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/16 v0, 0xb

    goto :goto_ca

    :sswitch_b4
    const-string v1, "ENTERPRISE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    move v0, v2

    goto :goto_ca

    :sswitch_be
    const-string v1, "PRIORITIZE_BANDWIDTH"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/16 v0, 0xd

    goto :goto_ca

    :cond_c9
    :goto_c9
    move v0, v12

    :goto_ca
    packed-switch v0, :pswitch_data_14a

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal network capability: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    move v2, v12

    goto :goto_106

    :pswitch_e3
    move v2, v11

    goto :goto_106

    :pswitch_e5
    const/16 v2, 0x22

    goto :goto_106

    :pswitch_e8
    const/16 v2, 0x23

    goto :goto_106

    :pswitch_eb
    const/16 v2, 0x1d

    goto :goto_106

    :pswitch_ee
    const/16 v2, 0x1f

    goto :goto_106

    :pswitch_f1
    const/16 v2, 0x1e

    goto :goto_106

    :pswitch_f4
    const/16 v2, 0x17

    goto :goto_106

    :pswitch_f7
    move v2, v10

    goto :goto_106

    :pswitch_f9
    move v2, v6

    goto :goto_106

    :pswitch_fb
    move v2, v3

    goto :goto_106

    :pswitch_fd
    move v2, v5

    goto :goto_106

    :pswitch_ff
    move v2, v8

    goto :goto_106

    :pswitch_101
    move v2, v4

    goto :goto_106

    :pswitch_103
    move v2, v9

    goto :goto_106

    :pswitch_105
    move v2, v7

    :goto_106
    :pswitch_106
    return v2

    nop

    :sswitch_data_108
    .sparse-switch
        -0x1c2137ef -> :sswitch_be
        -0x12eee09f -> :sswitch_b4
        0x100e9 -> :sswitch_a9
        0x103d4 -> :sswitch_9f
        0x109dd -> :sswitch_95
        0x11baf -> :sswitch_8b
        0x12982 -> :sswitch_81
        0x12ab3 -> :sswitch_77
        0x13c42 -> :sswitch_6c
        0x20794a -> :sswitch_61
        0x2104f6 -> :sswitch_56
        0x2703de -> :sswitch_4b
        0x2858a1 -> :sswitch_40
        0x29045a -> :sswitch_35
        0x360eb05e -> :sswitch_29
        0x50a5b741 -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_14a
    .packed-switch 0x0
        :pswitch_105
        :pswitch_103
        :pswitch_101
        :pswitch_ff
        :pswitch_fd
        :pswitch_fb
        :pswitch_f9
        :pswitch_f7
        :pswitch_106
        :pswitch_f4
        :pswitch_f1
        :pswitch_ee
        :pswitch_eb
        :pswitch_e8
        :pswitch_e5
        :pswitch_e3
    .end packed-switch
.end method

.method public static blacklist getTargetTransport(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    const/4 v0, 0x2

    :cond_4
    return v0
.end method

.method public static blacklist imsFeatureToString(I)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const/4 v0, 0x1

    if-eq p0, v0, :cond_37

    const/4 v0, 0x2

    if-eq p0, v0, :cond_34

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown IMS feature("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_39

    .line 383
    :cond_34
    const-string p0, "RCS"

    goto :goto_39

    .line 382
    :cond_37
    const-string p0, "MMTEL"

    :goto_39
    return-object p0
.end method

.method public static blacklist isValidAccessNetwork(I)Z
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_8

    const/4 p0, 0x0

    goto :goto_6

    :pswitch_5
    const/4 p0, 0x1

    :goto_6
    return p0

    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method private static synthetic blacklist lambda$getGroupedNetworkRequestList$0(Lcom/android/internal/telephony/data/DataUtils$1NetworkCapabilitiesKey;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 419
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    return-object p0
.end method

.method private static synthetic blacklist lambda$getGroupedNetworkRequestList$1(Ljava/util/Set;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 428
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    return-object p0
.end method

.method private static synthetic blacklist lambda$getGroupedNetworkRequestList$2(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    const/16 v0, 0x1d

    .line 433
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$getGroupedNetworkRequestList$3(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 1

    .line 444
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    return-object p0
.end method

.method private static synthetic blacklist lambda$getGroupedNetworkRequestList$4(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)I
    .registers 3

    const/4 v0, 0x0

    .line 452
    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getPriority()I

    move-result p1

    invoke-virtual {p0, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getPriority()I

    move-result p0

    .line 451
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static blacklist linkStatusToString(I)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const/4 v0, -0x1

    if-eq p0, v0, :cond_42

    if-eqz p0, :cond_3f

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_39

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown link status("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UNKNOWN("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_44

    .line 481
    :cond_39
    const-string p0, "ACTIVE"

    goto :goto_44

    .line 482
    :cond_3c
    const-string p0, "DORMANT"

    goto :goto_44

    .line 480
    :cond_3f
    const-string p0, "INACTIVE"

    goto :goto_44

    .line 479
    :cond_42
    const-string p0, "UNKNOWN"

    :goto_44
    return-object p0
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2

    .line 527
    const-string v0, "DataUtils"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist networkCapabilitiesToString(Ljava/util/Collection;)Ljava/lang/String;
    .registers 3
    .param p0    # Ljava/util/Collection;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_39

    .line 226
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_39

    .line 227
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda3;-><init>()V

    .line 228
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v1, "|"

    .line 229
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 226
    :cond_39
    :goto_39
    const-string p0, ""

    return-object p0
.end method

.method public static blacklist networkCapabilitiesToString([I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-nez p0, :cond_5

    .line 242
    const-string p0, ""

    return-object p0

    .line 243
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataUtils$$ExternalSyntheticLambda0;-><init>()V

    .line 244
    invoke-interface {p0, v1}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v1, "|"

    .line 245
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist networkCapabilityToApnType(I)I
    .registers 4

    .line 0
    const/4 v0, 0x2

    if-eqz p0, :cond_4a

    const/4 v1, 0x1

    const/4 v2, 0x4

    if-eq p0, v1, :cond_49

    if-eq p0, v0, :cond_46

    const/4 v0, 0x3

    if-eq p0, v0, :cond_43

    if-eq p0, v2, :cond_40

    const/4 v0, 0x5

    if-eq p0, v0, :cond_3d

    const/16 v0, 0xc

    if-eq p0, v0, :cond_3a

    const/16 v0, 0x17

    if-eq p0, v0, :cond_37

    packed-switch p0, :pswitch_data_4c

    packed-switch p0, :pswitch_data_58

    const/4 v0, 0x0

    goto :goto_4a

    :pswitch_21
    const/16 v0, 0x2000

    goto :goto_4a

    :pswitch_24
    const/16 v0, 0x1000

    goto :goto_4a

    :pswitch_27
    const/16 v0, 0x4000

    goto :goto_4a

    :pswitch_2a
    const/16 v0, 0x200

    goto :goto_4a

    :pswitch_2d
    const/16 v0, 0x800

    goto :goto_4a

    :pswitch_30
    const v0, 0x8000

    goto :goto_4a

    :pswitch_34
    const/16 v0, 0x100

    goto :goto_4a

    :cond_37
    const/16 v0, 0x400

    goto :goto_4a

    :cond_3a
    const/16 v0, 0x11

    goto :goto_4a

    :cond_3d
    const/16 v0, 0x80

    goto :goto_4a

    :cond_40
    const/16 v0, 0x40

    goto :goto_4a

    :cond_43
    const/16 v0, 0x20

    goto :goto_4a

    :cond_46
    const/16 v0, 0x8

    goto :goto_4a

    :cond_49
    move v0, v2

    :cond_4a
    :goto_4a
    return v0

    nop

    :pswitch_data_4c
    .packed-switch 0x7
        :pswitch_34
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
    .end packed-switch

    :pswitch_data_58
    .packed-switch 0x1d
        :pswitch_27
        :pswitch_24
        :pswitch_21
    .end packed-switch
.end method

.method public static blacklist networkCapabilityToString(I)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_ac

    .line 171
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown network capability("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_ab

    .line 169
    :pswitch_32
    const-string p0, "NOT_BANDWIDTH_CONSTRAINED"

    goto/16 :goto_ab

    .line 168
    :pswitch_36
    const-string p0, "PRIORITIZE_BANDWIDTH"

    goto/16 :goto_ab

    .line 167
    :pswitch_3a
    const-string p0, "PRIORITIZE_LATENCY"

    goto/16 :goto_ab

    .line 166
    :pswitch_3e
    const-string p0, "MMTEL"

    goto/16 :goto_ab

    .line 165
    :pswitch_42
    const-string p0, "HEAD_UNIT"

    goto/16 :goto_ab

    .line 164
    :pswitch_46
    const-string p0, "BIP"

    goto/16 :goto_ab

    .line 163
    :pswitch_4a
    const-string p0, "VSIM"

    goto/16 :goto_ab

    .line 162
    :pswitch_4e
    const-string p0, "ENTERPRISE"

    goto/16 :goto_ab

    .line 161
    :pswitch_52
    const-string p0, "NOT_VCN_MANAGED"

    goto/16 :goto_ab

    .line 160
    :pswitch_56
    const-string p0, "VEHICLE_INTERNAL"

    goto/16 :goto_ab

    .line 159
    :pswitch_5a
    const-string p0, "OEM_PRIVATE"

    goto/16 :goto_ab

    .line 158
    :pswitch_5e
    const-string p0, "TEMPORARILY_NOT_METERED"

    goto :goto_ab

    .line 156
    :pswitch_61
    const-string p0, "PARTIAL_CONNECTIVITY"

    goto :goto_ab

    .line 155
    :pswitch_64
    const-string p0, "MCX"

    goto :goto_ab

    .line 154
    :pswitch_67
    const-string p0, "OEM_PAID"

    goto :goto_ab

    .line 153
    :pswitch_6a
    const-string p0, "NOT_SUSPENDED"

    goto :goto_ab

    .line 152
    :pswitch_6d
    const-string p0, "NOT_CONGESTED"

    goto :goto_ab

    .line 151
    :pswitch_70
    const-string p0, "FOREGROUND"

    goto :goto_ab

    .line 150
    :pswitch_73
    const-string p0, "NOT_ROAMING"

    goto :goto_ab

    .line 149
    :pswitch_76
    const-string p0, "CAPTIVE_PORTAL"

    goto :goto_ab

    .line 148
    :pswitch_79
    const-string p0, "VALIDATED"

    goto :goto_ab

    .line 147
    :pswitch_7c
    const-string p0, "NOT_VPN"

    goto :goto_ab

    .line 146
    :pswitch_7f
    const-string p0, "TRUSTED"

    goto :goto_ab

    .line 145
    :pswitch_82
    const-string p0, "NOT_RESTRICTED"

    goto :goto_ab

    .line 144
    :pswitch_85
    const-string p0, "INTERNET"

    goto :goto_ab

    .line 143
    :pswitch_88
    const-string p0, "NOT_METERED"

    goto :goto_ab

    .line 142
    :pswitch_8b
    const-string p0, "EIMS"

    goto :goto_ab

    .line 141
    :pswitch_8e
    const-string p0, "XCAP"

    goto :goto_ab

    .line 140
    :pswitch_91
    const-string p0, "RCS"

    goto :goto_ab

    .line 139
    :pswitch_94
    const-string p0, "IA"

    goto :goto_ab

    .line 138
    :pswitch_97
    const-string p0, "WIFI_P2P"

    goto :goto_ab

    .line 137
    :pswitch_9a
    const-string p0, "CBS"

    goto :goto_ab

    .line 136
    :pswitch_9d
    const-string p0, "IMS"

    goto :goto_ab

    .line 135
    :pswitch_a0
    const-string p0, "FOTA"

    goto :goto_ab

    .line 134
    :pswitch_a3
    const-string p0, "DUN"

    goto :goto_ab

    .line 133
    :pswitch_a6
    const-string p0, "SUPL"

    goto :goto_ab

    .line 132
    :pswitch_a9
    const-string p0, "MMS"

    :goto_ab
    return-object p0

    :pswitch_data_ac
    .packed-switch 0x0
        :pswitch_a9
        :pswitch_a6
        :pswitch_a3
        :pswitch_a0
        :pswitch_9d
        :pswitch_9a
        :pswitch_97
        :pswitch_94
        :pswitch_91
        :pswitch_8e
        :pswitch_8b
        :pswitch_88
        :pswitch_85
        :pswitch_82
        :pswitch_7f
        :pswitch_7c
        :pswitch_79
        :pswitch_76
        :pswitch_73
        :pswitch_70
        :pswitch_6d
        :pswitch_6a
        :pswitch_67
        :pswitch_64
        :pswitch_61
        :pswitch_5e
        :pswitch_5a
        :pswitch_56
        :pswitch_52
        :pswitch_4e
        :pswitch_4a
        :pswitch_46
        :pswitch_42
        :pswitch_3e
        :pswitch_3a
        :pswitch_36
        :pswitch_3
        :pswitch_32
    .end packed-switch
.end method

.method public static blacklist networkTypeToAccessNetworkType(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_12

    :pswitch_3
    const/4 p0, 0x0

    goto :goto_10

    :pswitch_5
    const/4 p0, 0x6

    goto :goto_10

    :pswitch_7
    const/4 p0, 0x5

    goto :goto_10

    :pswitch_9
    const/4 p0, 0x3

    goto :goto_10

    :pswitch_b
    const/4 p0, 0x4

    goto :goto_10

    :pswitch_d
    const/4 p0, 0x2

    goto :goto_10

    :pswitch_f
    const/4 p0, 0x1

    :goto_10
    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_f
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_3
        :pswitch_b
        :pswitch_9
        :pswitch_b
        :pswitch_d
        :pswitch_f
        :pswitch_d
        :pswitch_7
        :pswitch_9
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist systemTimeToString(J)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_11

    .line 370
    sget-object v0, Lcom/android/internal/telephony/data/DataUtils;->TIME_FORMAT:Ljava/text/SimpleDateFormat;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_13

    :cond_11
    const-string p0, "never"

    :goto_13
    return-object p0
.end method

.method public static blacklist validationStatusToString(I)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const/4 v0, 0x1

    if-eq p0, v0, :cond_37

    const/4 v0, 0x2

    if-eq p0, v0, :cond_34

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown validation status("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->loge(Ljava/lang/String;)V

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UNKNOWN("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_39

    .line 258
    :cond_34
    const-string p0, "INVALID"

    goto :goto_39

    .line 257
    :cond_37
    const-string p0, "VALID"

    :goto_39
    return-object p0
.end method
