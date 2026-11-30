.class Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;
.super Ljava/lang/Object;
.source "AndroidNetworkLibrary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;,
        Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$SetFileDescriptor;,
        Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$SocketFd;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "AndroidNetworkLibrary"

.field private static blacklist sHaveAccessNetworkState:Ljava/lang/Boolean;

.field private static blacklist sHaveAccessWifiState:Ljava/lang/Boolean;


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist addTestRootCertificate([B)V
    .registers 1
    .param p0, "rootCert"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;,
            Ljava/security/KeyStoreException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 153
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/X509Util;->addTestRootCertificate([B)V

    .line 154
    return-void
.end method

.method public static blacklist clearTestRootCertificates()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/cert/CertificateException;,
            Ljava/security/KeyStoreException;
        }
    .end annotation

    .line 163
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/X509Util;->clearTestRootCertificates()V

    .line 164
    return-void
.end method

.method public static blacklist getCurrentDnsStatus()Landroid/net/http/internal/org/chromium/net/DnsStatus;
    .registers 1

    .line 466
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->getDnsStatus(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/DnsStatus;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getDnsStatus(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/DnsStatus;
    .registers 8
    .param p0, "network"    # Landroid/net/Network;

    .line 475
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->haveAccessNetworkState()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 476
    return-object v1

    .line 480
    :cond_8
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 481
    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 482
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    if-nez v0, :cond_17

    .line 483
    return-object v1

    .line 485
    :cond_17
    if-nez p0, :cond_1d

    .line 486
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object p0

    .line 488
    :cond_1d
    if-nez p0, :cond_20

    .line 489
    return-object v1

    .line 493
    :cond_20
    :try_start_20
    invoke-virtual {v0, p0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v2
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_24} :catch_3f

    .line 496
    .local v2, "linkProperties":Landroid/net/LinkProperties;
    nop

    .line 497
    if-nez v2, :cond_28

    .line 498
    return-object v1

    .line 500
    :cond_28
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v1

    .line 501
    .local v1, "dnsServersList":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v3

    .line 502
    .local v3, "searchDomains":Ljava/lang/String;
    nop

    .line 503
    new-instance v4, Landroid/net/http/internal/org/chromium/net/DnsStatus;

    .line 505
    invoke-virtual {v2}, Landroid/net/LinkProperties;->isPrivateDnsActive()Z

    move-result v5

    .line 506
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v1, v5, v6, v3}, Landroid/net/http/internal/org/chromium/net/DnsStatus;-><init>(Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V

    .line 503
    return-object v4

    .line 494
    .end local v1    # "dnsServersList":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    .end local v2    # "linkProperties":Landroid/net/LinkProperties;
    .end local v3    # "searchDomains":Ljava/lang/String;
    :catch_3f
    move-exception v2

    .line 495
    .local v2, "e":Ljava/lang/RuntimeException;
    return-object v1
.end method

.method public static blacklist getDnsStatusForNetwork(J)Landroid/net/http/internal/org/chromium/net/DnsStatus;
    .registers 4
    .param p0, "networkHandle"    # J

    .line 452
    :try_start_0
    invoke-static {p0, p1}, Landroid/net/Network;->fromNetworkHandle(J)Landroid/net/Network;

    move-result-object v0

    .line 453
    .local v0, "network":Landroid/net/Network;
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->getDnsStatus(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/DnsStatus;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v1

    .line 454
    .end local v0    # "network":Landroid/net/Network;
    :catch_9
    move-exception v0

    .line 455
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const/4 v1, 0x0

    return-object v1
.end method

.method private static blacklist getIsCaptivePortal()Z
    .registers 5

    .line 208
    nop

    .line 211
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 212
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 213
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    const/4 v1, 0x0

    if-nez v0, :cond_11

    return v1

    .line 215
    :cond_11
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 216
    .local v2, "network":Landroid/net/Network;
    if-nez v2, :cond_18

    return v1

    .line 218
    :cond_18
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    .line 219
    .local v3, "capabilities":Landroid/net/NetworkCapabilities;
    if-eqz v3, :cond_28

    .line 220
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_28

    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    nop

    .line 219
    :goto_29
    return v1
.end method

.method private static blacklist getIsRoaming()Z
    .registers 3

    .line 189
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 190
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 191
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 192
    .local v1, "networkInfo":Landroid/net/NetworkInfo;
    if-nez v1, :cond_14

    const/4 v2, 0x0

    return v2

    .line 193
    :cond_14
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isRoaming()Z

    move-result v2

    return v2
.end method

.method public static blacklist getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "extension"    # Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "foo."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URLConnection;->guessContentTypeFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getNetworkOperator()Ljava/lang/String;
    .registers 2

    .line 175
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 176
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 177
    .local v0, "telephonyManager":Landroid/telephony/TelephonyManager;
    if-nez v0, :cond_11

    const-string v1, ""

    return-object v1

    .line 178
    :cond_11
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getUserAddedRoots()[[B
    .registers 1

    .line 143
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/X509Util;->getUserAddedRoots()[[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getWifiInfo()Landroid/net/wifi/WifiInfo;
    .registers 9

    .line 230
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->haveAccessWifiState()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_54

    .line 231
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_43

    .line 235
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 236
    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 237
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v2

    .line 241
    .local v2, "allNetworks":[Landroid/net/Network;
    array-length v3, v2

    const/4 v4, 0x0

    :goto_1f
    if-ge v4, v3, :cond_42

    aget-object v5, v2, v4

    .line 242
    .local v5, "network":Landroid/net/Network;
    nop

    .line 243
    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 244
    .local v6, "networkCapabilities":Landroid/net/NetworkCapabilities;
    if-eqz v6, :cond_3f

    .line 245
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v7

    if-eqz v7, :cond_3f

    .line 247
    invoke-virtual {v6}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v7

    .line 248
    .local v7, "transportInfo":Landroid/net/TransportInfo;
    if-eqz v7, :cond_3f

    instance-of v8, v7, Landroid/net/wifi/WifiInfo;

    if-eqz v8, :cond_3f

    .line 249
    move-object v1, v7

    check-cast v1, Landroid/net/wifi/WifiInfo;

    return-object v1

    .line 241
    .end local v5    # "network":Landroid/net/Network;
    .end local v6    # "networkCapabilities":Landroid/net/NetworkCapabilities;
    .end local v7    # "transportInfo":Landroid/net/TransportInfo;
    :cond_3f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 253
    :cond_42
    return-object v1

    .line 258
    .end local v0    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v2    # "allNetworks":[Landroid/net/Network;
    :cond_43
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 259
    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 260
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    return-object v1

    .line 267
    .end local v0    # "wifiManager":Landroid/net/wifi/WifiManager;
    :cond_54
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.net.wifi.STATE_CHANGE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 270
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_6e

    .line 271
    const-string v1, "wifiInfo"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiInfo;

    return-object v1

    .line 273
    :cond_6e
    return-object v1
.end method

.method public static blacklist getWifiSSID()Ljava/lang/String;
    .registers 3

    .line 286
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->getWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 288
    .local v0, "wifiInfo":Landroid/net/wifi/WifiInfo;
    if-eqz v0, :cond_15

    .line 289
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    .line 292
    .local v1, "ssid":Ljava/lang/String;
    if-eqz v1, :cond_15

    const-string v2, "<unknown ssid>"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 293
    return-object v1

    .line 296
    .end local v1    # "ssid":Ljava/lang/String;
    :cond_15
    const-string v1, ""

    return-object v1
.end method

.method public static blacklist getWifiSignalLevel(I)I
    .registers 7
    .param p0, "countBuckets"    # I

    .line 319
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    .line 320
    return v1

    .line 322
    :cond_8
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_13

    .line 323
    return v1

    .line 329
    :cond_13
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->haveAccessWifiState()Z

    move-result v0

    const/high16 v2, -0x80000000

    if-eqz v0, :cond_27

    .line 330
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->getWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 331
    .local v0, "wifiInfo":Landroid/net/wifi/WifiInfo;
    if-nez v0, :cond_22

    .line 332
    return v1

    .line 334
    :cond_22
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    .line 335
    .local v0, "rssi":I
    goto :goto_42

    .line 336
    .end local v0    # "rssi":I
    :cond_27
    const/4 v0, 0x0

    .line 340
    .local v0, "intent":Landroid/content/Intent;
    :try_start_28
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.net.wifi.RSSI_CHANGED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 339
    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v3
    :try_end_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_38} :catch_50

    .line 347
    .end local v0    # "intent":Landroid/content/Intent;
    .local v3, "intent":Landroid/content/Intent;
    nop

    .line 348
    if-nez v3, :cond_3c

    .line 349
    return v1

    .line 351
    :cond_3c
    const-string v0, "newRssi"

    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 354
    .end local v3    # "intent":Landroid/content/Intent;
    .local v0, "rssi":I
    :goto_42
    if-ne v0, v2, :cond_45

    .line 355
    return v1

    .line 358
    :cond_45
    invoke-static {v0, p0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v2

    .line 359
    .local v2, "signalLevel":I
    if-ltz v2, :cond_4f

    if-lt v2, p0, :cond_4e

    goto :goto_4f

    .line 363
    :cond_4e
    return v2

    .line 360
    :cond_4f
    :goto_4f
    return v1

    .line 343
    .end local v2    # "signalLevel":I
    .local v0, "intent":Landroid/content/Intent;
    :catch_50
    move-exception v2

    .line 346
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    return v1
.end method

.method private static blacklist haveAccessNetworkState()Z
    .registers 4

    .line 413
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessNetworkState:Ljava/lang/Boolean;

    if-nez v0, :cond_21

    .line 417
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 419
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 420
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    .line 416
    const-string v3, "android.permission.ACCESS_NETWORK_STATE"

    invoke-static {v0, v3, v1, v2}, Landroid/net/http/internal/org/chromium/base/ApiCompatibilityUtils;->checkPermission(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 415
    :goto_1b
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessNetworkState:Ljava/lang/Boolean;

    .line 423
    :cond_21
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessNetworkState:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static blacklist haveAccessWifiState()Z
    .registers 4

    .line 429
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessWifiState:Ljava/lang/Boolean;

    if-nez v0, :cond_21

    .line 433
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 435
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 436
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    .line 432
    const-string v3, "android.permission.ACCESS_WIFI_STATE"

    invoke-static {v0, v3, v1, v2}, Landroid/net/http/internal/org/chromium/base/ApiCompatibilityUtils;->checkPermission(Landroid/content/Context;Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 431
    :goto_1b
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessWifiState:Ljava/lang/Boolean;

    .line 439
    :cond_21
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;->sHaveAccessWifiState:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static blacklist haveOnlyLoopbackAddresses()Z
    .registers 5

    .line 86
    const/4 v0, 0x0

    .line 88
    .local v0, "list":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    const/4 v1, 0x0

    :try_start_2
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_28

    .line 89
    .end local v0    # "list":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    .local v2, "list":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    if-nez v2, :cond_9

    return v1

    .line 93
    :cond_9
    nop

    .line 95
    :goto_a
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 96
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/NetworkInterface;

    .line 98
    .local v0, "netIf":Ljava/net/NetworkInterface;
    :try_start_16
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-virtual {v0}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3
    :try_end_20
    .catch Ljava/net/SocketException; {:try_start_16 .. :try_end_20} :catch_24

    if-nez v3, :cond_23

    return v1

    .line 100
    :cond_23
    goto :goto_25

    .line 99
    :catch_24
    move-exception v3

    .line 101
    .end local v0    # "netIf":Ljava/net/NetworkInterface;
    :goto_25
    goto :goto_a

    .line 102
    :cond_26
    const/4 v0, 0x1

    return v0

    .line 90
    .end local v2    # "list":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    .local v0, "list":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    :catch_28
    move-exception v2

    .line 91
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "could not get network interfaces: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AndroidNetworkLibrary"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    return v1
.end method

.method private static blacklist isCleartextPermitted(Ljava/lang/String;)Z
    .registers 3
    .param p0, "host"    # Ljava/lang/String;

    .line 404
    :try_start_0
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->getInstance()Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->isCleartextTrafficPermitted(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_8} :catch_9

    return v0

    .line 405
    :catch_9
    move-exception v0

    .line 406
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->getInstance()Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->isCleartextTrafficPermitted()Z

    move-result v1

    return v1
.end method

.method static synthetic blacklist lambda$setWifiEnabledForTesting$0(Landroid/net/wifi/WifiManager;Z)V
    .registers 2
    .param p0, "wifiManager"    # Landroid/net/wifi/WifiManager;
    .param p1, "oldValue"    # Z

    .line 306
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    return-void
.end method

.method public static blacklist registerQuicConnectionClosePayload(I[B)V
    .registers 4
    .param p0, "socket"    # I
    .param p1, "payload"    # [B

    .line 717
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 718
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 719
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;->registerQuicConnectionClosePayload(Landroid/net/ConnectivityManager;I[B)V

    .line 720
    return-void
.end method

.method private static blacklist reportBadDefaultNetwork()Z
    .registers 3

    .line 517
    nop

    .line 520
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 521
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 522
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    const/4 v1, 0x0

    if-nez v0, :cond_11

    return v1

    .line 524
    :cond_11
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/net/ConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    .line 525
    const/4 v1, 0x1

    return v1
.end method

.method public static blacklist setWifiEnabledForTesting(Z)V
    .registers 4
    .param p0, "enabled"    # Z

    .line 303
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 304
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    .line 305
    .local v1, "oldValue":Z
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 306
    new-instance v2, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiManager;Z)V

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 307
    return-void
.end method

.method private static blacklist tagSocket(III)V
    .registers 8
    .param p0, "ifd"    # I
    .param p1, "uid"    # I
    .param p2, "tag"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 668
    invoke-static {}, Landroid/net/TrafficStats;->getThreadStatsTag()I

    move-result v0

    .line 669
    .local v0, "oldTag":I
    if-eq p2, v0, :cond_9

    .line 670
    invoke-static {p2}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 672
    :cond_9
    const/4 v1, -0x1

    if-eq p1, v1, :cond_f

    .line 673
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/ThreadStatsUid;->set(I)V

    .line 687
    :cond_f
    nop

    .line 691
    invoke-static {p0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 692
    .local v2, "pfd":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    .line 695
    .local v3, "fd":Ljava/io/FileDescriptor;
    new-instance v4, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$SocketFd;

    invoke-direct {v4, v3}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$SocketFd;-><init>(Ljava/io/FileDescriptor;)V

    .line 697
    .local v4, "s":Ljava/net/Socket;
    invoke-static {v4}, Landroid/net/TrafficStats;->tagSocket(Ljava/net/Socket;)V

    .line 698
    invoke-virtual {v4}, Ljava/net/Socket;->close()V

    .line 700
    if-eqz v2, :cond_28

    .line 701
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    .line 705
    :cond_28
    if-eq p2, v0, :cond_2d

    .line 706
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 708
    :cond_2d
    if-eq p1, v1, :cond_32

    .line 709
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ThreadStatsUid;->clear()V

    .line 711
    :cond_32
    return-void
.end method

.method public static blacklist unregisterQuicConnectionClosePayload(I)V
    .registers 3
    .param p0, "socket"    # I

    .line 726
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 727
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 728
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/ConnectivityManagerShim;->unregisterQuicConnectionClosePayload(Landroid/net/ConnectivityManager;I)V

    .line 729
    return-void
.end method

.method public static blacklist verifyServerCertificates([[BLjava/lang/String;Ljava/lang/String;[B[B)Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;
    .registers 8
    .param p0, "certChain"    # [[B
    .param p1, "authType"    # Ljava/lang/String;
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "ocspResponse"    # [B
    .param p4, "sctList"    # [B

    .line 125
    const/4 v0, -0x1

    :try_start_1
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/net/X509Util;->verifyServerCertificates([[BLjava/lang/String;Ljava/lang/String;[B[B)Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;

    move-result-object v0
    :try_end_5
    .catch Ljava/security/KeyStoreException; {:try_start_1 .. :try_end_5} :catch_14
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_5} :catch_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_5} :catch_6

    return-object v0

    .line 131
    :catch_6
    move-exception v1

    .line 132
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;-><init>(I)V

    return-object v2

    .line 129
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_d
    move-exception v1

    .line 130
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v2, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;-><init>(I)V

    return-object v2

    .line 127
    .end local v1    # "e":Ljava/security/NoSuchAlgorithmException;
    :catch_14
    move-exception v1

    .line 128
    .local v1, "e":Ljava/security/KeyStoreException;
    new-instance v2, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/net/AndroidCertVerifyResult;-><init>(I)V

    return-object v2
.end method
