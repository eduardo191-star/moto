.class public abstract Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;
.super Lcom/android/server/wifi/scanner/ChannelHelper;
.source "KnownBandsChannelHelper.java"


# instance fields
.field private mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;


# direct methods
.method public static synthetic $r8$lambda$C_B9qJ0AyGcWiA986RVQZjJhPYg(Landroid/net/wifi/WifiScanner$ChannelSpec;)Ljava/lang/Integer;
    .registers 1

    .line 151
    iget p0, p0, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ilbqoAQCQNJSDkCTkv9l8zBC9Rs(Landroid/net/wifi/WifiScanner$ChannelSpec;)Ljava/lang/Integer;
    .registers 1

    .line 155
    iget p0, p0, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetBandFromChannel(Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->getBandFromChannel(I)I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/ChannelHelper;-><init>()V

    return-void
.end method

.method private static copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V
    .registers 5

    const/4 v0, 0x0

    .line 121
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_10

    .line 122
    new-instance v1, Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget v2, p1, v0

    invoke-direct {v1, v2}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public static getBand(I)I
    .registers 2

    .line 259
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 261
    :cond_8
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/16 v0, 0x1478

    if-gt p0, v0, :cond_14

    const/4 p0, 0x2

    return p0

    :cond_14
    const/16 v0, 0x164e

    if-gt p0, v0, :cond_1a

    const/4 p0, 0x3

    return p0

    :cond_1a
    const/4 p0, 0x4

    return p0

    .line 269
    :cond_1c
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_30

    const/16 v0, 0x1919

    if-gt p0, v0, :cond_28

    const/4 p0, 0x5

    return p0

    :cond_28
    const/16 v0, 0x1adb

    if-gt p0, v0, :cond_2e

    const/4 p0, 0x6

    return p0

    :cond_2e
    const/4 p0, 0x7

    return p0

    :cond_30
    const/4 p0, 0x0

    return p0
.end method

.method private getBandFromChannel(I)I
    .registers 3

    .line 190
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 192
    :cond_8
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 193
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->isDfsChannel(I)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x4

    return p0

    :cond_16
    const/4 p0, 0x2

    return p0

    .line 198
    :cond_18
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result p0

    if-eqz p0, :cond_21

    const/16 p0, 0x8

    return p0

    .line 200
    :cond_21
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is60GHz(I)Z

    move-result p0

    if-eqz p0, :cond_2a

    const/16 p0, 0x10

    return p0

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method private getIndexForBand(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_17

    const/4 v0, 0x2

    if-eq p1, v0, :cond_16

    const/4 p0, 0x4

    if-eq p1, p0, :cond_15

    const/16 v0, 0x8

    if-eq p1, v0, :cond_13

    const/16 v0, 0x10

    if-eq p1, v0, :cond_12

    const/4 p0, -0x1

    :cond_12
    return p0

    :cond_13
    const/4 p0, 0x3

    return p0

    :cond_15
    return v0

    :cond_16
    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private getWifiBandIndexName(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_1d

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x2

    if-eq p1, p0, :cond_17

    const/4 p0, 0x3

    if-eq p1, p0, :cond_14

    const/4 p0, 0x4

    if-eq p1, p0, :cond_11

    .line 295
    const-string p0, "unknown band"

    return-object p0

    .line 293
    :cond_11
    const-string p0, "band  60 GHz"

    return-object p0

    .line 291
    :cond_14
    const-string p0, "band   6 GHz"

    return-object p0

    .line 289
    :cond_17
    const-string p0, "band   5 GHz (DFS only)"

    return-object p0

    .line 287
    :cond_1a
    const-string p0, "band   5 GHz"

    return-object p0

    .line 285
    :cond_1d
    const-string p0, "band 2.4 GHz"

    return-object p0
.end method

.method private isDfsChannel(I)Z
    .registers 6

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 v0, 0x2

    aget-object p0, p0, v0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, v0, :cond_15

    aget-object v3, p0, v2

    .line 181
    iget v3, v3, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    if-ne p1, v3, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_15
    return v1
.end method


# virtual methods
.method public bridge synthetic createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;
    .registers 1

    .line 54
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->createChannelCollection()Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$KnownBandsChannelCollection;

    move-result-object p0

    return-object p0
.end method

.method public createChannelCollection()Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$KnownBandsChannelCollection;
    .registers 2

    .line 483
    new-instance v0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$KnownBandsChannelCollection;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$KnownBandsChannelCollection;-><init>(Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;)V

    return-object v0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 301
    const-string p1, "Available channels:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    move p3, p1

    :goto_7
    const/4 v0, 0x5

    if-ge p3, v0, :cond_46

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    iget-object v1, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v1, v1, p3

    array-length v2, v1

    move v3, p1

    :goto_15
    if-ge v3, v2, :cond_26

    aget-object v4, v1, v3

    .line 305
    iget v4, v4, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 307
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->getWifiBandIndexName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_7

    :cond_46
    return-void
.end method

.method public estimateScanDuration(Landroid/net/wifi/WifiScanner$ScanSettings;)I
    .registers 4

    .line 166
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_a

    .line 167
    iget-object p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length p0, p0

    mul-int/lit16 p0, p0, 0xc8

    return p0

    .line 169
    :cond_a
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->getAvailableScanChannels(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    move-result-object p0

    const/4 p1, 0x0

    move v0, p1

    .line 171
    :goto_10
    array-length v1, p0

    if-ge p1, v1, :cond_1a

    .line 172
    aget-object v1, p0, p1

    array-length v1, v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_10

    :cond_1a
    mul-int/lit16 v0, v0, 0xc8

    return v0
.end method

.method public getAvailableScanChannels(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;
    .registers 7

    if-lez p1, :cond_3a

    const/16 v0, 0x1f

    if-le p1, v0, :cond_7

    goto :goto_3a

    .line 133
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    const/4 v3, 0x5

    const/4 v4, 0x1

    if-ge v2, v3, :cond_24

    shl-int v3, v4, v2

    and-int/2addr v3, p1

    if-eqz v3, :cond_21

    .line 135
    iget-object v3, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v3, v3, v2

    array-length v4, v3

    if-lez v4, :cond_21

    .line 136
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_24
    const/4 p0, 0x2

    .line 140
    new-array p0, p0, [I

    aput v1, p0, v4

    aput v1, p0, v1

    const-class p1, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-static {p1, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    return-object p0

    :cond_3a
    :goto_3a
    const/4 p0, 0x0

    return-object p0
.end method

.method public satisfies(Lcom/android/server/wifi/scanner/ChannelHelper;)Z
    .registers 7

    .line 145
    instance-of v0, p1, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 146
    :cond_6
    check-cast p1, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;

    move v0, v1

    :goto_9
    const/4 v2, 0x5

    if-ge v0, v2, :cond_4c

    .line 150
    iget-object v2, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v2, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$$ExternalSyntheticLambda0;-><init>()V

    .line 151
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 152
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    .line 153
    iget-object v3, p1, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v3, v3, v0

    invoke-static {v3}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper$$ExternalSyntheticLambda1;-><init>()V

    .line 155
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 156
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 157
    invoke-interface {v2, v3}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_49

    return v1

    :cond_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_4c
    const/4 p0, 0x1

    return p0
.end method

.method protected setBandChannels([I[I[I[I[I)V
    .registers 11

    const/4 v0, 0x5

    .line 72
    new-array v1, v0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v1, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v2, v0, :cond_12

    .line 75
    iget-object v3, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    sget-object v4, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 78
    :cond_12
    array-length v0, p1

    .line 83
    iget-object v2, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    if-eqz v0, :cond_20

    .line 79
    array-length v0, p1

    new-array v0, v0, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object v0, v2, v1

    .line 81
    invoke-static {v0, p1}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V

    goto :goto_24

    .line 83
    :cond_20
    sget-object p1, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, v2, v1

    .line 86
    :goto_24
    array-length p1, p2

    .line 91
    iget-object v0, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 v1, 0x1

    if-eqz p1, :cond_33

    .line 87
    array-length p1, p2

    new-array p1, p1, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, v0, v1

    .line 89
    invoke-static {p1, p2}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V

    goto :goto_37

    .line 91
    :cond_33
    sget-object p1, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, v0, v1

    .line 94
    :goto_37
    array-length p1, p3

    .line 99
    iget-object p2, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 v0, 0x2

    if-eqz p1, :cond_46

    .line 95
    array-length p1, p3

    new-array p1, p1, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p2, v0

    .line 97
    invoke-static {p1, p3}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V

    goto :goto_4a

    .line 99
    :cond_46
    sget-object p1, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p2, v0

    .line 102
    :goto_4a
    array-length p1, p4

    .line 107
    iget-object p2, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 p3, 0x3

    if-eqz p1, :cond_59

    .line 103
    array-length p1, p4

    new-array p1, p1, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p2, p3

    .line 105
    invoke-static {p1, p4}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V

    goto :goto_5d

    .line 107
    :cond_59
    sget-object p1, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p2, p3

    .line 110
    :goto_5d
    array-length p1, p5

    .line 115
    iget-object p0, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/4 p2, 0x4

    if-eqz p1, :cond_6c

    .line 111
    array-length p1, p5

    new-array p1, p1, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p0, p2

    .line 113
    invoke-static {p1, p5}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->copyChannels([Landroid/net/wifi/WifiScanner$ChannelSpec;[I)V

    return-void

    .line 115
    :cond_6c
    sget-object p1, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aput-object p1, p0, p2

    return-void
.end method

.method public settingsContainChannel(Landroid/net/wifi/WifiScanner$ScanSettings;I)Z
    .registers 5

    .line 229
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 230
    iget-object p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    goto :goto_1a

    .line 233
    :cond_8
    invoke-direct {p0, p2}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->getBandFromChannel(I)I

    move-result v0

    .line 235
    iget p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    and-int/2addr p1, v0

    if-nez p1, :cond_12

    return v1

    .line 239
    :cond_12
    iget-object p1, p0, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->mBandsToChannels:[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->getIndexForBand(I)I

    move-result p0

    aget-object p0, p1, p0

    :goto_1a
    move p1, v1

    .line 242
    :goto_1b
    array-length v0, p0

    if-ge p1, v0, :cond_29

    .line 243
    aget-object v0, p0, p1

    iget v0, v0, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    if-ne v0, p2, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    add-int/lit8 p1, p1, 0x1

    goto :goto_1b

    :cond_29
    return v1
.end method
