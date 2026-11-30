.class Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierAutoDetect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ConnectivityManagerDelegate"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mConnectivityManager:Landroid/net/ConnectivityManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 205
    const-class v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 218
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 219
    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    nop

    .line 211
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 212
    return-void
.end method

.method private blacklist processActiveNetworkInfo(Landroid/net/NetworkInfo;)Landroid/net/NetworkInfo;
    .registers 5
    .param p1, "networkInfo"    # Landroid/net/NetworkInfo;

    .line 226
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 227
    return-object v0

    .line 230
    :cond_4
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 231
    return-object p1

    .line 238
    :cond_b
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v1

    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->BLOCKED:Landroid/net/NetworkInfo$DetailedState;

    if-eq v1, v2, :cond_14

    .line 241
    return-object v0

    .line 244
    :cond_14
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getStateForApplication()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1c

    .line 247
    return-object v0

    .line 249
    :cond_1c
    return-object p1
.end method


# virtual methods
.method protected blacklist getAllNetworksUnfiltered()[Landroid/net/Network;
    .registers 3

    .line 370
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    .line 372
    .local v0, "networks":[Landroid/net/Network;
    if-nez v0, :cond_c

    const/4 v1, 0x0

    new-array v1, v1, [Landroid/net/Network;

    goto :goto_d

    :cond_c
    move-object v1, v0

    :goto_d
    return-object v1
.end method

.method blacklist getConnectionType(Landroid/net/Network;)I
    .registers 5
    .param p1, "network"    # Landroid/net/Network;

    .line 356
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 357
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 358
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v2

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$smconvertToConnectionType(II)I

    move-result v1

    return v1

    .line 360
    :cond_19
    const/4 v1, 0x6

    return v1
.end method

.method blacklist getDefaultNetwork()Landroid/net/Network;
    .registers 11

    .line 459
    const/4 v0, 0x0

    .line 460
    .local v0, "defaultNetwork":Landroid/net/Network;
    nop

    .line 461
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 464
    if-eqz v0, :cond_b

    .line 465
    return-object v0

    .line 472
    :cond_b
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 473
    .local v1, "defaultNetworkInfo":Landroid/net/NetworkInfo;
    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 474
    return-object v2

    .line 476
    :cond_15
    invoke-static {p0, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$smgetAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v2

    .line 477
    .local v2, "networks":[Landroid/net/Network;
    array-length v3, v2

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v3, :cond_60

    aget-object v5, v2, v4

    .line 478
    .local v5, "network":Landroid/net/Network;
    invoke-virtual {p0, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getRawNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 479
    .local v6, "networkInfo":Landroid/net/NetworkInfo;
    if-eqz v6, :cond_5d

    .line 480
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v8

    if-eq v7, v8, :cond_37

    .line 487
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    const/16 v8, 0x11

    if-ne v7, v8, :cond_5d

    .line 492
    :cond_37
    if-eqz v0, :cond_51

    .line 494
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v7

    sget-object v8, Landroid/net/NetworkInfo$DetailedState;->CONNECTING:Landroid/net/NetworkInfo$DetailedState;

    if-ne v7, v8, :cond_42

    .line 496
    goto :goto_5d

    .line 499
    :cond_42
    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getRawNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v7

    .line 500
    .local v7, "prevDefaultNetworkInfo":Landroid/net/NetworkInfo;
    if-eqz v7, :cond_51

    .line 501
    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v8

    sget-object v9, Landroid/net/NetworkInfo$DetailedState;->CONNECTING:Landroid/net/NetworkInfo$DetailedState;

    if-ne v8, v9, :cond_51

    .line 503
    const/4 v0, 0x0

    .line 506
    .end local v7    # "prevDefaultNetworkInfo":Landroid/net/NetworkInfo;
    :cond_51
    if-eqz v0, :cond_5c

    .line 509
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v7

    const-string v8, "There should not be multiple connected networks of the same type. At least as of Android Marshmallow this is not supported. If this becomes supported this assertion may trigger."

    invoke-static {v7, v8}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    :cond_5c
    move-object v0, v5

    .line 477
    .end local v5    # "network":Landroid/net/Network;
    .end local v6    # "networkInfo":Landroid/net/NetworkInfo;
    :cond_5d
    :goto_5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 519
    :cond_60
    return-object v0
.end method

.method protected blacklist getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .registers 6
    .param p1, "network"    # Landroid/net/Network;

    .line 409
    const/4 v0, 0x2

    .line 410
    .local v0, "retryCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    const/4 v2, 0x2

    if-ge v1, v2, :cond_15

    .line 414
    :try_start_5
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 415
    invoke-virtual {v3, p1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;-><init>(Landroid/net/NetworkCapabilities;)V
    :try_end_10
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_10} :catch_11

    .line 414
    return-object v2

    .line 416
    :catch_11
    move-exception v2

    .line 410
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 420
    .end local v1    # "i":I
    :cond_15
    const/4 v1, 0x0

    return-object v1
.end method

.method blacklist getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;
    .registers 5
    .param p1, "network"    # Landroid/net/Network;

    .line 343
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getRawNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 344
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/16 v2, 0x11

    if-ne v1, v2, :cond_14

    .line 348
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 350
    :cond_14
    return-object v0
.end method

.method blacklist getNetworkState(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    .registers 15
    .param p1, "wifiManagerDelegate"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 254
    const/4 v0, 0x0

    .line 256
    .local v0, "network":Landroid/net/Network;
    nop

    .line 257
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    .line 258
    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 262
    .local v1, "networkInfo":Landroid/net/NetworkInfo;
    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->processActiveNetworkInfo(Landroid/net/NetworkInfo;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 263
    if-nez v1, :cond_1e

    .line 264
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    const/4 v8, 0x0

    const-string v9, ""

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    return-object v2

    .line 267
    :cond_1e
    const/4 v2, 0x1

    if-eqz v0, :cond_71

    .line 268
    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    move-result-object v3

    .line 269
    .local v3, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    if-eqz v3, :cond_30

    .line 271
    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasCapability(I)Z

    move-result v4

    if-nez v4, :cond_30

    goto :goto_31

    :cond_30
    const/4 v2, 0x0

    :goto_31
    move v8, v2

    .line 273
    .local v8, "isMetered":Z
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->getDnsStatus(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/DnsStatus;

    move-result-object v2

    .line 274
    .local v2, "dnsStatus":Landroid/net/http/internal/org/chromium/net/DnsStatus;
    if-nez v2, :cond_52

    .line 275
    new-instance v4, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 277
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v6

    .line 278
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v7

    .line 280
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const-string v11, ""

    const/4 v5, 0x1

    invoke-direct/range {v4 .. v11}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    .line 275
    return-object v4

    .line 284
    :cond_52
    new-instance v4, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 286
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v6

    .line 287
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v7

    .line 289
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    .line 290
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/DnsStatus;->getPrivateDnsActive()Z

    move-result v10

    .line 291
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/DnsStatus;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v11

    const/4 v5, 0x1

    invoke-direct/range {v4 .. v11}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    .line 284
    return-object v4

    .line 294
    .end local v2    # "dnsStatus":Landroid/net/http/internal/org/chromium/net/DnsStatus;
    .end local v3    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .end local v8    # "isMetered":Z
    :cond_71
    nop

    .line 296
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v3

    if-ne v3, v2, :cond_be

    .line 298
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a1

    const-string v2, ""

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a1

    .line 299
    new-instance v3, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 301
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v5

    .line 302
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v6

    .line 304
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const-string v10, ""

    const/4 v4, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    .line 299
    return-object v3

    .line 309
    :cond_a1
    new-instance v4, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 311
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v6

    .line 312
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v7

    .line 314
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;->getWifiSsid()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const-string v11, ""

    const/4 v5, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    .line 309
    return-object v4

    .line 318
    :cond_be
    new-instance v5, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 319
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v8

    const/4 v11, 0x0

    const-string v12, ""

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;-><init>(ZIIZLjava/lang/String;ZLjava/lang/String;)V

    .line 318
    return-object v5
.end method

.method blacklist getRawNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;
    .registers 5
    .param p1, "network"    # Landroid/net/Network;

    .line 329
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 330
    :catch_7
    move-exception v0

    .line 333
    .local v0, "firstException":Ljava/lang/NullPointerException;
    :try_start_8
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v1
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_e} :catch_f

    return-object v1

    .line 334
    :catch_f
    move-exception v1

    .line 335
    .local v1, "secondException":Ljava/lang/NullPointerException;
    const/4 v2, 0x0

    return-object v2
.end method

.method blacklist registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 4
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 448
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1, p2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 449
    return-void
.end method

.method blacklist registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 7
    .param p1, "networkRequest"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 430
    nop

    .line 431
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowDiskReads()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v0

    .line 434
    .local v0, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_5
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, p1, p2, p3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_11

    .line 436
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 431
    .end local v0    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :cond_f
    nop

    .line 440
    return-void

    .line 431
    .restart local v0    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :catchall_11
    move-exception v1

    if-eqz v0, :cond_1c

    :try_start_14
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_1c

    :catchall_18
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1c
    :goto_1c
    throw v1
.end method

.method blacklist unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 3
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 453
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 454
    return-void
.end method

.method protected blacklist vpnAccessible(Landroid/net/Network;)Z
    .registers 6
    .param p1, "network"    # Landroid/net/Network;

    .line 383
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 386
    .local v0, "s":Ljava/net/Socket;
    :try_start_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowAllVmPolicies()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_2c
    .catchall {:try_start_5 .. :try_end_9} :catchall_25

    .line 389
    .local v1, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_9
    invoke-virtual {p1, v0}, Landroid/net/Network;->bindSocket(Ljava/net/Socket;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_19

    .line 390
    if-eqz v1, :cond_11

    :try_start_e
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_11} :catch_2c
    .catchall {:try_start_e .. :try_end_11} :catchall_25

    .line 395
    .end local v1    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :cond_11
    :try_start_11
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_14} :catch_15

    .line 398
    goto :goto_17

    .line 396
    :catch_15
    move-exception v1

    .line 399
    nop

    .line 400
    :goto_17
    const/4 v1, 0x1

    return v1

    .line 386
    .restart local v1    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :catchall_19
    move-exception v2

    if-eqz v1, :cond_24

    :try_start_1c
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v3

    :try_start_21
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "s":Ljava/net/Socket;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    .end local p1    # "network":Landroid/net/Network;
    :cond_24
    :goto_24
    throw v2
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_25} :catch_2c
    .catchall {:try_start_21 .. :try_end_25} :catchall_25

    .line 394
    .end local v1    # "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    .restart local v0    # "s":Ljava/net/Socket;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    .restart local p1    # "network":Landroid/net/Network;
    :catchall_25
    move-exception v1

    .line 395
    :try_start_26
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_2a

    .line 398
    goto :goto_2b

    .line 396
    :catch_2a
    move-exception v2

    .line 399
    :goto_2b
    throw v1

    .line 390
    :catch_2c
    move-exception v1

    .line 392
    .local v1, "e":Ljava/io/IOException;
    nop

    .line 395
    :try_start_2e
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    .line 398
    goto :goto_33

    .line 396
    :catch_32
    move-exception v2

    .line 392
    :goto_33
    const/4 v2, 0x0

    return v2
.end method
