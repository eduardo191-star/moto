.class public Landroid/net/connectivity/com/android/server/connectivity/DnsManager;
.super Ljava/lang/Object;
.source "DnsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;,
        Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;
    }
.end annotation


# static fields
.field private static final PRIVATE_DNS_OFF:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

.field private static final TAG:Ljava/lang/String; = "DnsManager"


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

.field private final mLinkPropertiesMap:Ljava/util/Map;

.field private mMaxSamples:I

.field private mMinSamples:I

.field private final mNetworkCapabilitiesMap:Ljava/util/Map;

.field private final mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mPrivateDnsValidationMap:Ljava/util/Map;

.field private mSampleValidity:I

.field private mSuccessThreshold:I


# direct methods
.method public static synthetic $r8$lambda$uiEmHhRW-PHJ2sqkVkXThZmuwXE(Landroid/net/LinkProperties;Ljava/net/InetAddress;)Z
    .registers 2

    .line 498
    invoke-virtual {p0, p1}, Landroid/net/LinkProperties;->isReachable(Ljava/net/InetAddress;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 126
    new-instance v0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->PRIVATE_DNS_OFF:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/IDnsResolver;)V
    .registers 3

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mContext:Landroid/content/Context;

    .line 267
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mContentResolver:Landroid/content/ContentResolver;

    .line 268
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    .line 269
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 270
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    .line 271
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mLinkPropertiesMap:Ljava/util/Map;

    .line 272
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mNetworkCapabilitiesMap:Ljava/util/Map;

    return-void
.end method

.method private static getDomainStrings(Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 491
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0

    :cond_a
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getIntSetting(Ljava/lang/String;I)I
    .registers 3

    .line 468
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mContentResolver:Landroid/content/ContentResolver;

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getPrivateDnsConfig(Landroid/content/Context;)Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;
    .registers 4

    .line 138
    invoke-static {p0}, Landroid/net/ConnectivitySettingsManager;->getPrivateDnsMode(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x3

    if-ne v2, v0, :cond_1d

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "private_dns_specifier"

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getStringSetting(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 145
    new-instance v0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;-><init>(Ljava/lang/String;[Ljava/net/InetAddress;)V

    return-object v0

    .line 148
    :cond_1d
    new-instance p0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-direct {p0, v1}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;-><init>(Z)V

    return-object p0
.end method

.method public static getPrivateDnsSettingsUris()[Landroid/net/Uri;
    .registers 3

    const/4 v0, 0x3

    .line 152
    new-array v0, v0, [Landroid/net/Uri;

    const-string v1, "private_dns_default_mode"

    .line 153
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "private_dns_mode"

    .line 154
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "private_dns_specifier"

    .line 155
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method private getReachableAddressList([Ljava/net/InetAddress;Landroid/net/LinkProperties;)Ljava/util/List;
    .registers 3

    .line 497
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 498
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$$ExternalSyntheticLambda0;-><init>(Landroid/net/LinkProperties;)V

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    return-object p0
.end method

.method private static getStringSetting(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 487
    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private makeDohParamsParcel(Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;Landroid/net/LinkProperties;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;
    .registers 5

    .line 505
    iget-boolean v0, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->ddrEnabled:Z

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 508
    :cond_6
    iget v0, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    .line 509
    new-instance p0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0

    .line 511
    :cond_15
    new-instance v0, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;-><init>()V

    iget-object v1, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->dohName:Ljava/lang/String;

    .line 512
    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setName(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->dohIps:[Ljava/net/InetAddress;

    .line 513
    invoke-direct {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getReachableAddressList([Ljava/net/InetAddress;Landroid/net/LinkProperties;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->makeStrings(Ljava/util/Collection;)[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setIps([Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    move-result-object p0

    iget-object p2, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->dohPath:Ljava/lang/String;

    .line 514
    invoke-virtual {p0, p2}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setDohpath(Ljava/lang/String;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    move-result-object p0

    iget p1, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->dohPort:I

    .line 515
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->setPort(I)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;

    move-result-object p0

    .line 516
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel$Builder;->build()Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object p0

    return-object p0
.end method

.method private makeStrings(Ljava/util/Collection;)[Ljava/lang/String;
    .registers 5

    .line 478
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    .line 480
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    add-int/lit8 v2, v0, 0x1

    .line 481
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p0, v0

    move v0, v2

    goto :goto_b

    :cond_21
    return-object p0
.end method

.method private updateParametersSettings()V
    .registers 6

    .line 438
    const-string v0, "dns_resolver_sample_validity_seconds"

    const/16 v1, 0x708

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getIntSetting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSampleValidity:I

    if-ltz v0, :cond_11

    const v2, 0xffff

    if-le v0, v2, :cond_2d

    .line 442
    :cond_11
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid sampleValidity="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSampleValidity:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", using default=1800"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSampleValidity:I

    .line 447
    :cond_2d
    const-string v0, "dns_resolver_success_threshold_percent"

    const/16 v1, 0x19

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getIntSetting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSuccessThreshold:I

    if-ltz v0, :cond_3d

    const/16 v2, 0x64

    if-le v0, v2, :cond_59

    .line 451
    :cond_3d
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid successThreshold="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSuccessThreshold:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", using default=25"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSuccessThreshold:I

    .line 456
    :cond_59
    const-string v0, "dns_resolver_min_samples"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getIntSetting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMinSamples:I

    .line 457
    const-string v0, "dns_resolver_max_samples"

    const/16 v2, 0x40

    invoke-direct {p0, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getIntSetting(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMaxSamples:I

    .line 458
    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMinSamples:I

    if-ltz v3, :cond_77

    if-gt v3, v0, :cond_77

    if-le v0, v2, :cond_76

    goto :goto_77

    :cond_76
    return-void

    .line 459
    :cond_77
    :goto_77
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid sample count (min, max)=("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMinSamples:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMaxSamples:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "), using default=(8, 64)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMinSamples:I

    .line 463
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMaxSamples:I

    return-void
.end method


# virtual methods
.method public flushVmDnsCache()V
    .registers 5

    .line 423
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.action.CLEAR_DNS_CACHE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x20000000

    .line 424
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x4000000

    .line 428
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 429
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 431
    :try_start_15
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_20

    .line 433
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_20
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 434
    throw p0
.end method

.method public getPrivateDnsConfig()Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;
    .registers 1

    .line 279
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getPrivateDnsConfig(Landroid/content/Context;)Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    move-result-object p0

    return-object p0
.end method

.method public getPrivateDnsConfig(Landroid/net/Network;)Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;
    .registers 3

    .line 292
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->PRIVATE_DNS_OFF:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    return-object p0
.end method

.method public noteDnsServersForNetwork(ILandroid/net/LinkProperties;)V
    .registers 5

    .line 353
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mLinkPropertiesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->sendDnsConfigurationForNetwork(I)V

    return-void
.end method

.method public removeNetwork(Landroid/net/Network;)V
    .registers 4

    .line 283
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mNetworkCapabilitiesMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mLinkPropertiesMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public sendDnsConfigurationForNetwork(I)V
    .registers 10

    .line 361
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mLinkPropertiesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    .line 362
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mNetworkCapabilitiesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_10f

    if-nez v1, :cond_1e

    goto/16 :goto_10f

    .line 364
    :cond_1e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->updateParametersSettings()V

    .line 365
    new-instance v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;

    invoke-direct {v2}, Landroid/net/connectivity/android/net/ResolverParamsParcel;-><init>()V

    .line 374
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->PRIVATE_DNS_OFF:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    .line 376
    iget v4, v3, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->mode:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v4, v5, :cond_3b

    goto :goto_3c

    :cond_3b
    move v5, v6

    .line 377
    :goto_3c
    invoke-virtual {v3}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->inStrictMode()Z

    move-result v4

    .line 379
    iput p1, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->netId:I

    .line 380
    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSampleValidity:I

    iput v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->sampleValiditySeconds:I

    .line 381
    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mSuccessThreshold:I

    iput v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->successThreshold:I

    .line 382
    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMinSamples:I

    iput v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->minSamples:I

    .line 383
    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mMaxSamples:I

    iput v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->maxSamples:I

    .line 384
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v7

    invoke-direct {p0, v7}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->makeStrings(Ljava/util/Collection;)[Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    .line 385
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getDomainStrings(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->domains:[Ljava/lang/String;

    if-eqz v4, :cond_6b

    .line 386
    iget-object v7, v3, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->hostname:Ljava/lang/String;

    goto :goto_6d

    :cond_6b
    const-string v7, ""

    :goto_6d
    iput-object v7, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    if-eqz v4, :cond_7c

    .line 388
    iget-object v4, v3, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->ips:[Ljava/net/InetAddress;

    invoke-direct {p0, v4, v0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->getReachableAddressList([Ljava/net/InetAddress;Landroid/net/LinkProperties;)Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->makeStrings(Ljava/util/Collection;)[Ljava/lang/String;

    move-result-object v4

    goto :goto_83

    :cond_7c
    if-eqz v5, :cond_81

    .line 389
    iget-object v4, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->servers:[Ljava/lang/String;

    goto :goto_83

    .line 390
    :cond_81
    new-array v4, v6, [Ljava/lang/String;

    :goto_83
    iput-object v4, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    .line 391
    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object v4

    iput-object v4, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->transportTypes:[I

    .line 392
    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->isMetered()Z

    move-result v1

    iput-boolean v1, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->meteredNetwork:Z

    .line 393
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getAllInterfaceNames()Ljava/util/List;

    move-result-object v1

    new-array v4, v6, [Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->interfaceNames:[Ljava/lang/String;

    .line 394
    invoke-direct {p0, v3, v0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->makeDohParamsParcel(Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;Landroid/net/LinkProperties;)Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    move-result-object v0

    iput-object v0, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->dohParams:Landroid/net/connectivity/android/net/resolv/aidl/DohParamsParcel;

    .line 405
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    if-eqz v5, :cond_d6

    .line 399
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c2

    .line 400
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;-><init>(Landroid/net/connectivity/com/android/server/connectivity/DnsManager-IA;)V

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    :cond_c2
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;

    iget-object v0, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsServers:[Ljava/lang/String;

    iget-object v1, v2, Landroid/net/connectivity/android/net/ResolverParamsParcel;->tlsName:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;->-$$Nest$mupdateTrackedDnses(Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;[Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_dd

    .line 405
    :cond_d6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    :goto_dd
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendDnsConfigurationForNetwork("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    :try_start_f5
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    invoke-interface {p0, v2}, Landroid/net/connectivity/android/net/IDnsResolver;->setResolverConfiguration(Landroid/net/connectivity/android/net/ResolverParamsParcel;)V
    :try_end_fa
    .catch Landroid/os/RemoteException; {:try_start_f5 .. :try_end_fa} :catch_fb
    .catch Landroid/os/ServiceSpecificException; {:try_start_f5 .. :try_end_fa} :catch_fb

    return-void

    :catch_fb
    move-exception p0

    .line 412
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error setting DNS configuration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10f
    :goto_10f
    return-void
.end method

.method public updateCapabilitiesForNetwork(ILandroid/net/NetworkCapabilities;)V
    .registers 5

    .line 342
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mNetworkCapabilitiesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->sendDnsConfigurationForNetwork(I)V

    return-void
.end method

.method public updatePrivateDns(Landroid/net/Network;Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;)Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;
    .registers 6

    .line 296
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updatePrivateDns("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz p2, :cond_33

    .line 298
    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    return-object p0

    .line 299
    :cond_33
    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    return-object p0
.end method

.method public updatePrivateDnsStatus(ILandroid/net/LinkProperties;)V
    .registers 8

    .line 305
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->PRIVATE_DNS_OFF:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    .line 308
    iget v1, v0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->mode:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_21

    .line 310
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;

    goto :goto_22

    :cond_21
    move-object p0, v2

    :goto_22
    const/4 p1, 0x0

    if-eqz p0, :cond_2d

    .line 311
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;->-$$Nest$mhasValidatedServer(Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;)Z

    move-result v1

    if-eqz v1, :cond_2d

    move v1, v3

    goto :goto_2e

    :cond_2d
    move v1, p1

    .line 312
    :goto_2e
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->inStrictMode()Z

    move-result v4

    if-eqz v4, :cond_36

    .line 313
    iget-object v2, v0, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->hostname:Ljava/lang/String;

    :cond_36
    if-nez v4, :cond_3c

    if-eqz v1, :cond_3b

    goto :goto_3c

    :cond_3b
    move v3, p1

    .line 316
    :cond_3c
    :goto_3c
    invoke-virtual {p2, v3}, Landroid/net/LinkProperties;->setUsePrivateDns(Z)V

    .line 317
    invoke-virtual {p2, v2}, Landroid/net/LinkProperties;->setPrivateDnsServerName(Ljava/lang/String;)V

    if-eqz v3, :cond_4a

    if-eqz p0, :cond_4a

    .line 319
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;->-$$Nest$mfillInValidatedPrivateDns(Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;Landroid/net/LinkProperties;)Landroid/net/LinkProperties;

    return-void

    .line 321
    :cond_4a
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p2, p0}, Landroid/net/LinkProperties;->setValidatedPrivateDnsServers(Ljava/util/Collection;)V

    return-void
.end method

.method public updatePrivateDnsValidation(Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;)V
    .registers 3

    .line 326
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->mPrivateDnsValidationMap:Ljava/util/Map;

    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;->netId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;

    if-nez p0, :cond_11

    return-void

    .line 328
    :cond_11
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;->-$$Nest$mupdateStatus(Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;)V

    return-void
.end method
