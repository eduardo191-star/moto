.class public abstract Lcom/android/server/wifi/coex/CoexUtils;
.super Ljava/lang/Object;
.source "CoexUtils.java"


# static fields
.field public static final CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

.field public static final CHANNEL_SET_5_GHZ_160_MHZ:Ljava/util/NavigableSet;

.field public static final CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

.field public static final CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

.field public static final CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

.field private static final DEPENDENT_MAP_5_GHZ:Landroid/util/SparseIntArray;

.field static final INVALID_BAND:I = -0x1

.field static final INVALID_FREQ:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 62
    invoke-static {}, Lcom/android/server/wifi/coex/CoexUtils;->create5g20MhzChannels()Ljava/util/NavigableSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    .line 63
    invoke-static {}, Lcom/android/server/wifi/coex/CoexUtils;->create5g40MhzChannels()Ljava/util/NavigableSet;

    move-result-object v1

    sput-object v1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

    .line 64
    invoke-static {}, Lcom/android/server/wifi/coex/CoexUtils;->create5g80MhzChannels()Ljava/util/NavigableSet;

    move-result-object v2

    sput-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

    .line 65
    invoke-static {}, Lcom/android/server/wifi/coex/CoexUtils;->create5g160MhzChannels()Ljava/util/NavigableSet;

    move-result-object v3

    sput-object v3, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_160_MHZ:Ljava/util/NavigableSet;

    .line 66
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    sput-object v4, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

    .line 68
    invoke-interface {v4, v0}, Ljava/util/NavigableSet;->addAll(Ljava/util/Collection;)Z

    .line 69
    invoke-interface {v4, v1}, Ljava/util/NavigableSet;->addAll(Ljava/util/Collection;)Z

    .line 70
    invoke-interface {v4, v2}, Ljava/util/NavigableSet;->addAll(Ljava/util/Collection;)Z

    .line 71
    invoke-interface {v4, v3}, Ljava/util/NavigableSet;->addAll(Ljava/util/Collection;)Z

    .line 73
    invoke-static {}, Lcom/android/server/wifi/coex/CoexUtils;->create5gDependentChannelMap()Landroid/util/SparseIntArray;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/coex/CoexUtils;->DEPENDENT_MAP_5_GHZ:Landroid/util/SparseIntArray;

    return-void
.end method

.method private static create5g160MhzChannels()Ljava/util/NavigableSet;
    .registers 2

    .line 116
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/16 v1, 0x32

    .line 117
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x72

    .line 118
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static create5g20MhzChannels()Ljava/util/NavigableSet;
    .registers 3

    .line 76
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/16 v1, 0x20

    :goto_7
    const/16 v2, 0x44

    if-gt v1, v2, :cond_15

    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x4

    goto :goto_7

    :cond_15
    const/16 v1, 0x60

    :goto_17
    const/16 v2, 0x90

    if-gt v1, v2, :cond_25

    .line 81
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x4

    goto :goto_17

    :cond_25
    const/16 v1, 0x95

    :goto_27
    const/16 v2, 0xad

    if-gt v1, v2, :cond_35

    .line 84
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x4

    goto :goto_27

    :cond_35
    return-object v0
.end method

.method private static create5g40MhzChannels()Ljava/util/NavigableSet;
    .registers 3

    .line 90
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/16 v1, 0x22

    .line 91
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x26

    :goto_10
    const/16 v2, 0x3e

    if-gt v1, v2, :cond_1e

    .line 93
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x8

    goto :goto_10

    :cond_1e
    const/16 v1, 0x66

    :goto_20
    const/16 v2, 0x8e

    if-gt v1, v2, :cond_2e

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x8

    goto :goto_20

    :cond_2e
    const/16 v1, 0x97

    :goto_30
    const/16 v2, 0x9f

    if-gt v1, v2, :cond_3e

    .line 99
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x8

    goto :goto_30

    :cond_3e
    return-object v0
.end method

.method private static create5g80MhzChannels()Ljava/util/NavigableSet;
    .registers 2

    .line 105
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/16 v1, 0x2a

    .line 106
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x3a

    .line 107
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x6a

    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x7a

    .line 109
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8a

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x9b

    .line 111
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/NavigableSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static create5gDependentChannelMap()Landroid/util/SparseIntArray;
    .registers 4

    .line 127
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 129
    sget-object v1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_160_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v1}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v3, v2, -0x8

    .line 130
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v3, v2, 0x8

    .line 131
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_b

    .line 134
    :cond_26
    sget-object v1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v1}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v3, v2, -0x4

    .line 135
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v3, v2, 0x4

    .line 136
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_2c

    .line 140
    :cond_47
    sget-object v1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v1}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v3, v2, -0x2

    .line 141
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v3, v2, 0x2

    .line 142
    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_4d

    :cond_68
    return-object v0
.end method

.method public static get2gHarmonicCoexUnsafeChannels(IIIII)Ljava/util/List;
    .registers 10

    .line 416
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 417
    div-int/lit8 p1, p1, 0x2

    sub-int v1, p0, p1

    mul-int/2addr v1, p2

    add-int/2addr p0, p1

    mul-int/2addr p0, p2

    .line 420
    invoke-static {v1}, Lcom/android/server/wifi/coex/CoexUtils;->get2gLowestOverlapChannel(I)I

    move-result p1

    .line 421
    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexUtils;->get2gHighestOverlapChannel(I)I

    move-result p2

    const/4 v2, -0x1

    if-eq p1, v2, :cond_51

    if-eq p2, v2, :cond_51

    if-gt p1, p2, :cond_51

    :goto_1b
    const/16 v2, 0xe

    const/4 v3, 0x1

    if-gt p1, v2, :cond_31

    .line 426
    invoke-static {p1, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    .line 427
    invoke-static {p1, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v4

    .line 425
    invoke-static {v1, p0, v2, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getOverlapPercent(IIII)I

    move-result v2

    if-ge v2, p3, :cond_31

    add-int/lit8 p1, p1, 0x1

    goto :goto_1b

    :cond_31
    :goto_31
    if-lt p2, v3, :cond_44

    .line 433
    invoke-static {p2, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    .line 434
    invoke-static {p2, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v4

    .line 432
    invoke-static {v1, p0, v2, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getOverlapPercent(IIII)I

    move-result v2

    if-ge v2, p3, :cond_44

    add-int/lit8 p2, p2, -0x1

    goto :goto_31

    :cond_44
    :goto_44
    if-gt p1, p2, :cond_51

    .line 440
    new-instance p0, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {p0, v3, p1, p4}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_44

    :cond_51
    return-object v0
.end method

.method private static get2gHighestOverlapChannel(I)I
    .registers 4

    const/16 v0, 0xe

    const/4 v1, 0x1

    .line 200
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_a

    return v0

    :cond_a
    const/16 v0, 0xd

    .line 203
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_13

    return v0

    .line 206
    :cond_13
    invoke-static {v1, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v0

    if-le p0, v0, :cond_1f

    sub-int/2addr p0, v0

    .line 208
    invoke-static {v1, p0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_1f
    const/4 p0, -0x1

    return p0
.end method

.method private static get2gLowestOverlapChannel(I)I
    .registers 4

    const/4 v0, 0x1

    .line 222
    invoke-static {v0, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v1

    if-ge p0, v1, :cond_8

    return v0

    :cond_8
    const/16 v1, 0xd

    .line 225
    invoke-static {v1, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    if-ge p0, v2, :cond_16

    sub-int/2addr p0, v2

    .line 227
    invoke-static {v1, p0, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_16
    const/16 v1, 0xe

    .line 229
    invoke-static {v1, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v0

    if-ge p0, v0, :cond_1f

    return v1

    :cond_1f
    const/4 p0, -0x1

    return p0
.end method

.method public static get5gHarmonicCoexUnsafeChannels(IIIII)Ljava/util/List;
    .registers 15

    const/16 v0, 0x22

    .line 497
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    .line 493
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 455
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x2

    .line 456
    div-int/2addr p1, v4

    sub-int v5, p0, p1

    mul-int/2addr v5, p2

    add-int/2addr p0, p1

    mul-int/2addr p0, p2

    .line 459
    invoke-static {v5}, Lcom/android/server/wifi/coex/CoexUtils;->get5gLowestOverlap20MhzChannel(I)I

    move-result p1

    .line 460
    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexUtils;->get5gHighestOverlap20MhzChannel(I)I

    move-result p2

    const/4 v6, -0x1

    if-eq p1, v6, :cond_fa

    if-eq p2, v6, :cond_fa

    if-gt p1, p2, :cond_fa

    .line 463
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 465
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 466
    invoke-static {p1, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v8

    .line 467
    invoke-static {p1, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v9

    .line 465
    invoke-static {v5, p0, v8, v9}, Lcom/android/server/wifi/coex/CoexUtils;->getOverlapPercent(IIII)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 470
    invoke-static {p2, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v8

    .line 471
    invoke-static {p2, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v9

    .line 469
    invoke-static {v5, p0, v8, v9}, Lcom/android/server/wifi/coex/CoexUtils;->getOverlapPercent(IIII)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v6, v7, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    sget-object p0, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    .line 474
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 473
    invoke-interface {p0, p1, v1, p2, v1}, Ljava/util/NavigableSet;->subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_84

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    const/16 p2, 0x64

    .line 475
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v6, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6b

    .line 479
    :cond_84
    :goto_84
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_fa

    .line 480
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 481
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_97
    :goto_97
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 482
    invoke-interface {v6, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-lt p2, p3, :cond_bb

    .line 485
    new-instance v7, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v7, v4, v5, p4}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    :cond_bb
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->DEPENDENT_MAP_5_GHZ:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v5, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v7

    if-eqz v7, :cond_df

    .line 492
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    div-int/lit8 v9, p2, 0x2

    .line 493
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p0, v7, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v9, v7

    .line 492
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_df
    const/16 v7, 0x24

    if-ne v5, v7, :cond_97

    .line 497
    div-int/lit8 p2, p2, 0x2

    .line 498
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr p2, v5

    .line 497
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_97

    :cond_f8
    move-object v6, p0

    goto :goto_84

    :cond_fa
    return-object v3
.end method

.method private static get5gHighestOverlap20MhzChannel(I)I
    .registers 5

    const/16 v0, 0xad

    const/4 v1, 0x2

    .line 245
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_a

    return v0

    :cond_a
    const/16 v0, 0x95

    .line 248
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    const/4 v3, 0x4

    if-le p0, v2, :cond_19

    sub-int/2addr p0, v2

    .line 250
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_19
    const/16 v0, 0x90

    .line 253
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_22

    return v0

    :cond_22
    const/16 v0, 0x60

    .line 256
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_30

    sub-int/2addr p0, v2

    .line 258
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_30
    const/16 v0, 0x44

    .line 261
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v2

    if-le p0, v2, :cond_39

    return v0

    :cond_39
    const/16 v0, 0x20

    .line 264
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v1

    if-le p0, v1, :cond_47

    sub-int/2addr p0, v1

    .line 266
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_47
    const/4 p0, -0x1

    return p0
.end method

.method private static get5gLowestOverlap20MhzChannel(I)I
    .registers 5

    const/16 v0, 0x20

    const/4 v1, 0x2

    .line 281
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    if-ge p0, v2, :cond_a

    return v0

    :cond_a
    const/16 v0, 0x44

    .line 284
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    const/4 v3, 0x4

    if-ge p0, v2, :cond_19

    sub-int/2addr p0, v2

    .line 286
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_19
    const/16 v0, 0x60

    .line 289
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    if-ge p0, v2, :cond_22

    return v0

    :cond_22
    const/16 v0, 0x90

    .line 292
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    if-ge p0, v2, :cond_30

    sub-int/2addr p0, v2

    .line 294
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_30
    const/16 v0, 0x95

    .line 297
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v2

    if-ge p0, v2, :cond_39

    return v0

    :cond_39
    const/16 v0, 0xad

    .line 300
    invoke-static {v0, v1}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v1

    if-ge p0, v1, :cond_47

    sub-int/2addr p0, v1

    .line 302
    invoke-static {v0, p0, v3}, Lcom/android/server/wifi/coex/CoexUtils;->getOffsetChannel(III)I

    move-result p0

    return p0

    :cond_47
    const/4 p0, -0x1

    return p0
.end method

.method private static getChannelEdgeKhz(IIZ)I
    .registers 5

    .line 152
    invoke-static {p0, p1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    return v1

    :cond_8
    const/4 v1, 0x1

    if-ne p1, v1, :cond_e

    const/16 p0, 0xb

    goto :goto_42

    :cond_e
    const/4 v1, 0x2

    if-ne p1, v1, :cond_41

    .line 161
    sget-object p1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/NavigableSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/16 p0, 0xa

    goto :goto_42

    .line 163
    :cond_20
    sget-object p1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/NavigableSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    const/16 p0, 0x14

    goto :goto_42

    .line 165
    :cond_2f
    sget-object p1, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/NavigableSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3e

    const/16 p0, 0x28

    goto :goto_42

    :cond_3e
    const/16 p0, 0x50

    goto :goto_42

    :cond_41
    const/4 p0, 0x0

    :goto_42
    if-eqz p2, :cond_45

    neg-int p0, p0

    :cond_45
    add-int/2addr v0, p0

    mul-int/lit16 v0, v0, 0x3e8

    return v0
.end method

.method public static getCoexUnsafeChannelsForGpsL1(III)Ljava/util/List;
    .registers 11

    .line 553
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    move v2, v1

    :goto_7
    const/16 v3, 0xe

    const/4 v4, -0x1

    if-gt v2, v3, :cond_28

    .line 556
    invoke-static {v2, v1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v3

    if-ne v3, v4, :cond_13

    goto :goto_25

    :cond_13
    mul-int/lit16 v3, v3, 0x3e8

    const/16 v4, 0x55f0

    .line 560
    invoke-static {p0, p1, v3, v4, p2}, Lcom/android/server/wifi/coex/CoexUtils;->isGpsL1ImpactedByCellAndWifi(IIIII)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 562
    new-instance v3, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v3, v1, v2}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_25
    :goto_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 565
    :cond_28
    sget-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v2}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e
    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_59

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 567
    invoke-static {v3, v5}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v5

    if-ne v5, v4, :cond_46

    goto :goto_2e

    :cond_46
    mul-int/lit16 v5, v5, 0x3e8

    const/16 v6, 0x4e20

    .line 571
    invoke-static {p0, p1, v5, v6, p2}, Lcom/android/server/wifi/coex/CoexUtils;->isGpsL1ImpactedByCellAndWifi(IIIII)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 573
    new-instance v5, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v5, v1, v3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 576
    :cond_59
    sget-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v2}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5f
    :goto_5f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 578
    invoke-static {v3, v5}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v6

    if-ne v6, v4, :cond_76

    goto :goto_5f

    :cond_76
    mul-int/lit16 v6, v6, 0x3e8

    const v7, 0x9c40

    .line 582
    invoke-static {p0, p1, v6, v7, p2}, Lcom/android/server/wifi/coex/CoexUtils;->isGpsL1ImpactedByCellAndWifi(IIIII)Z

    move-result v6

    if-eqz v6, :cond_5f

    .line 584
    new-instance v6, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v6, v1, v3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 587
    :cond_8a
    sget-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v2}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_90
    :goto_90
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bb

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 589
    invoke-static {v3, v5}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v6

    if-ne v6, v4, :cond_a7

    goto :goto_90

    :cond_a7
    mul-int/lit16 v6, v6, 0x3e8

    const v7, 0x13880

    .line 593
    invoke-static {p0, p1, v6, v7, p2}, Lcom/android/server/wifi/coex/CoexUtils;->isGpsL1ImpactedByCellAndWifi(IIIII)Z

    move-result v6

    if-eqz v6, :cond_90

    .line 595
    new-instance v6, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v6, v1, v3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_90

    .line 598
    :cond_bb
    sget-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_160_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v2}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c1
    :goto_c1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ec

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 600
    invoke-static {v3, v5}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result v6

    if-ne v6, v4, :cond_d8

    goto :goto_c1

    :cond_d8
    mul-int/lit16 v6, v6, 0x3e8

    const v7, 0x27100

    .line 604
    invoke-static {p0, p1, v6, v7, p2}, Lcom/android/server/wifi/coex/CoexUtils;->isGpsL1ImpactedByCellAndWifi(IIIII)Z

    move-result v6

    if-eqz v6, :cond_c1

    .line 606
    new-instance v6, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v6, v1, v3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c1

    :cond_ec
    return-object v0
.end method

.method public static getIntermodCoexUnsafeChannels(IIIIIIIII)Ljava/util/List;
    .registers 21

    move/from16 v0, p7

    .line 516
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x2

    .line 517
    div-int/2addr p1, v2

    sub-int v3, p0, p1

    add-int/2addr p0, p1

    .line 519
    div-int/lit8 p1, p3, 0x2

    sub-int v4, p2, p1

    add-int/2addr p1, p2

    .line 522
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    const/4 v6, 0x1

    if-ne v0, v6, :cond_27

    :goto_19
    const/16 v2, 0xe

    if-gt v6, v2, :cond_2e

    .line 525
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    :cond_27
    if-ne v0, v2, :cond_2e

    .line 528
    sget-object v2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

    invoke-interface {v5, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 531
    :cond_2e
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 532
    invoke-static {v5, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getLowerFreqKhz(II)I

    move-result v6

    .line 533
    invoke-static {v5, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getUpperFreqKhz(II)I

    move-result v7

    mul-int v8, p4, v3

    mul-int v9, p4, p0

    .line 534
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    mul-int v6, v6, p5

    mul-int v7, v7, p5

    .line 535
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v11

    add-int/2addr v10, v11

    .line 536
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 537
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/2addr v8, v6

    .line 538
    invoke-static {v10, v8, v4, p1}, Lcom/android/server/wifi/coex/CoexUtils;->getOverlapPercent(IIII)I

    move-result v6

    move/from16 v7, p6

    if-lt v6, v7, :cond_77

    .line 540
    new-instance v6, Landroid/net/wifi/CoexUnsafeChannel;

    move/from16 v8, p8

    invoke-direct {v6, v0, v5, v8}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_32

    :cond_77
    move/from16 v8, p8

    goto :goto_32

    :cond_7a
    return-object v1
.end method

.method static getLowerFreqKhz(II)I
    .registers 3

    const/4 v0, 0x1

    .line 181
    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getChannelEdgeKhz(IIZ)I

    move-result p0

    return p0
.end method

.method public static getNeighboringCoexUnsafeChannels(IIII)Ljava/util/List;
    .registers 10

    .line 358
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    .line 359
    div-int/2addr p1, v1

    sub-int v2, p0, p1

    sub-int/2addr v2, p2

    add-int/2addr p0, p1

    add-int/2addr p0, p2

    .line 363
    invoke-static {v2}, Lcom/android/server/wifi/coex/CoexUtils;->get2gLowestOverlapChannel(I)I

    move-result p1

    .line 364
    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexUtils;->get2gHighestOverlapChannel(I)I

    move-result p2

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eq p1, v4, :cond_29

    if-eq p2, v4, :cond_29

    if-gt p1, p2, :cond_29

    :goto_1c
    if-gt p1, p2, :cond_29

    .line 370
    new-instance v5, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v5, v3, p1, p3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1c

    .line 376
    :cond_29
    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexUtils;->get5gHighestOverlap20MhzChannel(I)I

    move-result p0

    .line 377
    invoke-static {v2}, Lcom/android/server/wifi/coex/CoexUtils;->get5gLowestOverlap20MhzChannel(I)I

    move-result p1

    if-eq p1, v4, :cond_9b

    if-eq p0, v4, :cond_9b

    if-gt p1, p0, :cond_9b

    .line 382
    sget-object p2, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    .line 383
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 384
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 382
    invoke-interface {p2, p1, v3, p0, v3}, Ljava/util/NavigableSet;->subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object p0

    .line 385
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 387
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4e
    :goto_4e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_5e
    if-eqz v2, :cond_4e

    .line 389
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6b

    goto :goto_4e

    .line 393
    :cond_6b
    new-instance v3, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {v3, v1, v2, p3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 397
    sget-object v3, Lcom/android/server/wifi/coex/CoexUtils;->DEPENDENT_MAP_5_GHZ:Landroid/util/SparseIntArray;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    goto :goto_5e

    :cond_7b
    const/16 p2, 0x24

    .line 401
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9b

    const/16 p0, 0x22

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9b

    .line 402
    new-instance p1, Landroid/net/wifi/CoexUnsafeChannel;

    invoke-direct {p1, v1, p0, p3}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9b
    return-object v0
.end method

.method static getOffsetChannel(III)I
    .registers 5

    mul-int/lit16 v0, p2, 0x1388

    .line 323
    div-int v1, p1, v0

    .line 325
    rem-int v0, p1, v0

    if-nez v0, :cond_11

    if-lez p1, :cond_d

    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    :cond_d
    if-gez p1, :cond_11

    add-int/lit8 v1, v1, 0x1

    :cond_11
    :goto_11
    mul-int/2addr v1, p2

    add-int/2addr p0, v1

    return p0
.end method

.method private static getOverlapPercent(IIII)I
    .registers 5

    sub-int v0, p3, p2

    .line 342
    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 343
    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr p1, p0

    const/4 p0, 0x0

    if-gez p1, :cond_f

    move p1, p0

    :cond_f
    if-nez v0, :cond_12

    return p0

    :cond_12
    mul-int/lit8 p1, p1, 0x64

    .line 350
    div-int/2addr p1, v0

    return p1
.end method

.method static getUpperFreqKhz(II)I
    .registers 3

    const/4 v0, 0x0

    .line 187
    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/coex/CoexUtils;->getChannelEdgeKhz(IIZ)I

    move-result p0

    return p0
.end method

.method public static isGpsL1ImpactedByCellAndWifi(IIIII)Z
    .registers 7

    .line 619
    div-int/lit8 p1, p1, 0x2

    sub-int v0, p0, p1

    add-int/2addr p1, p0

    .line 621
    div-int/lit8 p3, p3, 0x2

    sub-int v1, p2, p3

    add-int/2addr p3, p2

    if-le p2, p0, :cond_f

    sub-int/2addr v1, p1

    sub-int/2addr p3, v0

    goto :goto_14

    :cond_f
    sub-int p0, v0, p3

    sub-int p3, p1, v1

    move v1, p0

    :goto_14
    const p0, 0x1809fc

    sub-int p1, p0, p4

    add-int/2addr p4, p0

    if-gt v1, p4, :cond_20

    if-lt p3, p1, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method
