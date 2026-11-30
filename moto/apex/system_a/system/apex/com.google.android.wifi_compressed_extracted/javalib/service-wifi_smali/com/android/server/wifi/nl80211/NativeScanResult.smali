.class public final Lcom/android/server/wifi/nl80211/NativeScanResult;
.super Ljava/lang/Object;
.source "NativeScanResult.java"


# instance fields
.field public associated:Z

.field public bssid:[B

.field public capability:I

.field public frequency:I

.field public infoElement:[B

.field public radioChainInfos:Ljava/util/List;

.field public signalMbm:I

.field public ssid:[B

.field public tsf:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 262
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    .line 263
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    .line 264
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    .line 265
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/nl80211/NativeScanResult;)V
    .registers 5

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getSsid()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    const/4 v1, 0x0

    if-nez v0, :cond_10

    .line 274
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    .line 276
    :cond_10
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 277
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    .line 279
    :cond_20
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    if-nez v0, :cond_28

    new-array v0, v1, [B

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    .line 281
    :cond_28
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getInformationElements()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    if-nez v0, :cond_34

    .line 283
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    .line 285
    :cond_34
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getFrequencyMhz()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->frequency:I

    .line 286
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getSignalMbm()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->signalMbm:I

    .line 287
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getTsf()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->tsf:J

    .line 288
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getCapabilities()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->capability:I

    .line 289
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->isAssociated()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->associated:Z

    .line 290
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    .line 291
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getRadioChainInfos()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7e

    .line 293
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeScanResult;->getRadioChainInfos()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_67
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/nl80211/RadioChainInfo;

    .line 294
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    new-instance v2, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/nl80211/RadioChainInfo;-><init>(Landroid/net/wifi/nl80211/RadioChainInfo;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_67

    :cond_7e
    return-void
.end method

.method public static dumpList(Ljava/io/PrintWriter;Ljava/util/List;)V
    .registers 15

    .line 306
    const-string v8, "Associated"

    const-string v9, "SSID"

    const-string v0, "BSSID"

    const-string v1, "Frequency"

    const-string v2, "Signal"

    const-string v3, "TSF"

    const-string v4, "Capability"

    const-string v5, "ESS"

    const-string v6, "Privacy"

    const-string v7, "IE Length"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%-18s %-10s %-7s %-12s %-10s %-8s %-8s %-10s %-10s %s\n"

    invoke-virtual {p0, v1, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 310
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ee

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/nl80211/NativeScanResult;

    .line 313
    iget-object v1, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    if-eqz v1, :cond_3f

    array-length v2, v1

    const/4 v3, 0x6

    if-ne v2, v3, :cond_3f

    .line 314
    invoke-static {v1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3d
    move-object v2, v1

    goto :goto_42

    .line 318
    :cond_3f
    const-string v1, "XX:XX:XX:XX:XX:XX"

    goto :goto_3d

    .line 319
    :goto_42
    iget-object v1, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    const-string v12, ""

    if-eqz v1, :cond_51

    .line 321
    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v11, v3

    goto :goto_52

    :cond_51
    move-object v11, v12

    .line 325
    :goto_52
    iget v1, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->signalMbm:I

    div-int/lit8 v1, v1, 0x64

    .line 328
    iget-wide v3, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->tsf:J

    .line 331
    iget v5, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->capability:I

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    .line 335
    iget v5, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->capability:I

    and-int/lit8 v7, v5, 0x1

    if-eqz v7, :cond_67

    .line 336
    const-string v7, "ESS"

    goto :goto_70

    :cond_67
    and-int/lit8 v7, v5, 0x2

    if-eqz v7, :cond_6e

    .line 338
    const-string v7, "IBSS"

    goto :goto_70

    .line 340
    :cond_6e
    const-string v7, "N/A"

    :goto_70
    and-int/lit8 v5, v5, 0x10

    .line 344
    const-string v8, "No"

    const-string v9, "Yes"

    if-eqz v5, :cond_7b

    move-object v5, v8

    move-object v8, v9

    goto :goto_7c

    :cond_7b
    move-object v5, v8

    .line 347
    :goto_7c
    iget-boolean v10, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->associated:Z

    if-eqz v10, :cond_82

    move-object v10, v9

    goto :goto_83

    :cond_82
    move-object v10, v5

    .line 350
    :goto_83
    iget-object v5, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    if-eqz v5, :cond_89

    array-length v5, v5

    goto :goto_8a

    :cond_89
    const/4 v5, 0x0

    .line 354
    :goto_8a
    iget v9, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->frequency:I

    .line 356
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 357
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 358
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 362
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v3

    move-object v3, v9

    move-object v9, v4

    move-object v4, v1

    filled-new-array/range {v2 .. v11}, [Ljava/lang/Object;

    move-result-object v1

    .line 354
    const-string v2, "%-18s %-10d %-7d %-12d %-10s %-8s %-8s %-10d %-10s %s\n"

    invoke-virtual {p0, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 367
    iget-object v1, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    if-eqz v1, :cond_21

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21

    .line 369
    const-string v1, "ID"

    const-string v2, "RSSI"

    const-string v3, "Chain Info:"

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "  %-16s %-6s %-6s\n"

    invoke-virtual {p0, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 370
    iget-object v0, v0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    .line 372
    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/RadioChainInfo;->getChainId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 373
    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/RadioChainInfo;->getLevelDbm()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 372
    const-string v2, "  %-16s %-6d %-6d\n"

    invoke-virtual {p0, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_c8

    :cond_ee
    return-void
.end method


# virtual methods
.method public getBssid()Landroid/net/MacAddress;
    .registers 4

    .line 83
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception v0

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal argument "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "NativeScanResult"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCapabilities()I
    .registers 1

    .line 245
    iget p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->capability:I

    return p0
.end method

.method public getFrequencyMhz()I
    .registers 1

    .line 106
    iget p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->frequency:I

    return p0
.end method

.method public getInformationElements()[B
    .registers 1

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    return-object p0
.end method

.method public getRadioChainInfos()Ljava/util/List;
    .registers 1

    .line 255
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    return-object p0
.end method

.method public getSignalMbm()I
    .registers 1

    .line 115
    iget p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->signalMbm:I

    return p0
.end method

.method public getSsid()[B
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    return-object p0
.end method

.method public getTsf()J
    .registers 3

    .line 125
    iget-wide v0, p0, Lcom/android/server/wifi/nl80211/NativeScanResult;->tsf:J

    return-wide v0
.end method
