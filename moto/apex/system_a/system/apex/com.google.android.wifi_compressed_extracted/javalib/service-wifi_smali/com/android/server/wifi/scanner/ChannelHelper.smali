.class public abstract Lcom/android/server/wifi/scanner/ChannelHelper;
.super Ljava/lang/Object;
.source "ChannelHelper.java"


# static fields
.field protected static final NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 44
    new-array v0, v0, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    sput-object v0, Lcom/android/server/wifi/scanner/ChannelHelper;->NO_CHANNELS:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bandToString(I)Ljava/lang/String;
    .registers 4

    .line 342
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, " & "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 343
    const-string v1, "unspecified"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->setEmptyValue(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_15

    .line 346
    const-string v1, "24Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_15
    and-int/lit8 v1, p0, 0x6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2d

    const/4 v2, 0x4

    if-eq v1, v2, :cond_27

    const/4 v2, 0x6

    if-eq v1, v2, :cond_21

    goto :goto_32

    .line 358
    :cond_21
    const-string v1, "5Ghz (DFS incl)"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_32

    .line 355
    :cond_27
    const-string v1, "5Ghz (DFS only)"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_32

    .line 352
    :cond_2d
    const-string v1, "5Ghz (no DFS)"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :goto_32
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_3b

    .line 364
    const-string v1, "6Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_3b
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_44

    .line 369
    const-string v1, "60Ghz"

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_44
    and-int/lit8 p0, p0, -0x20

    if-eqz p0, :cond_4b

    .line 373
    const-string p0, "Invalid band"

    return-object p0

    .line 375
    :cond_4b
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static is6GhzBandIncluded(I)Z
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static toString(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;
    .registers 2

    .line 277
    iget v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_b

    .line 278
    iget-object p0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/ChannelHelper;->toString([Landroid/net/wifi/WifiScanner$ChannelSpec;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 280
    :cond_b
    invoke-static {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->bandToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/wifi/WifiNative$BucketSettings;)Ljava/lang/String;
    .registers 2

    .line 290
    iget v0, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    if-nez v0, :cond_d

    .line 291
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    iget p0, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->num_channels:I

    invoke-static {v0, p0}, Lcom/android/server/wifi/scanner/ChannelHelper;->toString([Lcom/android/server/wifi/WifiNative$ChannelSettings;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 293
    :cond_d
    invoke-static {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->bandToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toString([Landroid/net/wifi/WifiScanner$ChannelSpec;)Ljava/lang/String;
    .registers 4

    if-nez p0, :cond_5

    .line 299
    const-string p0, "null"

    return-object p0

    .line 302
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 304
    :goto_d
    array-length v2, p0

    if-ge v1, v2, :cond_24

    .line 305
    aget-object v2, p0, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 306
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_21

    .line 307
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 310
    :cond_24
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toString([Lcom/android/server/wifi/WifiNative$ChannelSettings;I)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    .line 316
    const-string p0, "null"

    return-object p0

    .line 319
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_d
    if-ge v1, p1, :cond_22

    .line 322
    aget-object v2, p0, v1

    iget v2, v2, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, p1, -0x1

    if-eq v1, v2, :cond_1f

    .line 324
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 327
    :cond_22
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;
.end method

.method protected abstract dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract estimateScanDuration(Landroid/net/wifi/WifiScanner$ScanSettings;)I
.end method

.method public abstract getAvailableScanChannels(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;
.end method

.method public abstract satisfies(Lcom/android/server/wifi/scanner/ChannelHelper;)Z
.end method

.method public abstract settingsContainChannel(Landroid/net/wifi/WifiScanner$ScanSettings;I)Z
.end method

.method public abstract updateChannels()V
.end method
