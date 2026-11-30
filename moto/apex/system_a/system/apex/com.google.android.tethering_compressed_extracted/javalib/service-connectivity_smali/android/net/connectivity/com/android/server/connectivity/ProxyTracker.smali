.class public Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;
.super Ljava/lang/Object;
.source "ProxyTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ProxyTracker"


# instance fields
.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mContext:Landroid/content/Context;

.field private volatile mDefaultProxy:Landroid/net/ProxyInfo;

.field private mGlobalProxy:Landroid/net/ProxyInfo;

.field private final mPacProxyManager:Landroid/net/PacProxyManager;

.field private final mProxyLock:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$6m8vCCVcNTPAS6JlLktjvATV4ik(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;Landroid/net/ProxyInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->lambda$loadGlobalProxy$0(Landroid/net/ProxyInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;I)V
    .registers 5

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    .line 80
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mDefaultProxy:Landroid/net/ProxyInfo;

    .line 106
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mContext:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    .line 108
    const-class v0, Landroid/net/PacProxyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/PacProxyManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mPacProxyManager:Landroid/net/PacProxyManager;

    if-eqz p1, :cond_2f

    .line 111
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;

    invoke-direct {v0, p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;I)V

    .line 113
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    .line 112
    invoke-virtual {p1, p0, v0}, Landroid/net/PacProxyManager;->addPacProxyInstalledListener(Ljava/util/concurrent/Executor;Landroid/net/PacProxyManager$PacProxyInstalledListener;)V

    :cond_2f
    return-void
.end method

.method private static canonicalizeProxyInfo(Landroid/net/ProxyInfo;)Landroid/net/ProxyInfo;
    .registers 3

    if-eqz p0, :cond_19

    .line 122
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 123
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 p0, 0x0

    :cond_19
    return-object p0
.end method

.method private isPacProxy(Landroid/net/ProxyInfo;)Z
    .registers 2

    if-eqz p1, :cond_a

    .line 368
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->isPacProxy()Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$loadGlobalProxy$0(Landroid/net/ProxyInfo;)V
    .registers 2

    .line 209
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mPacProxyManager:Landroid/net/PacProxyManager;

    invoke-virtual {p0, p1}, Landroid/net/PacProxyManager;->setCurrentProxyScriptUrl(Landroid/net/ProxyInfo;)V

    return-void
.end method

.method public static proxyInfoEqual(Landroid/net/ProxyInfo;Landroid/net/ProxyInfo;)Z
    .registers 3

    .line 139
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->canonicalizeProxyInfo(Landroid/net/ProxyInfo;)Landroid/net/ProxyInfo;

    move-result-object p0

    .line 140
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->canonicalizeProxyInfo(Landroid/net/ProxyInfo;)Landroid/net/ProxyInfo;

    move-result-object p1

    .line 143
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private shouldSendBroadcast(Landroid/net/ProxyInfo;)Z
    .registers 3

    .line 275
    sget-object p0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result p0

    if-lez p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getDefaultProxy()Landroid/net/ProxyInfo;
    .registers 3

    .line 159
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception p0

    goto :goto_f

    .line 161
    :cond_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mDefaultProxy:Landroid/net/ProxyInfo;

    monitor-exit v0

    return-object p0

    .line 162
    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_9

    throw p0
.end method

.method public getGlobalProxy()Landroid/net/ProxyInfo;
    .registers 2

    .line 173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 175
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public loadDeprecatedGlobalHttpProxy()Z
    .registers 6

    .line 219
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "http_proxy"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 220
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_37

    .line 221
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 222
    array-length v1, v0

    if-nez v1, :cond_1d

    return v2

    .line 226
    :cond_1d
    aget-object v1, v0, v2

    .line 228
    array-length v3, v0

    const/4 v4, 0x1

    if-le v3, v4, :cond_2b

    .line 230
    :try_start_23
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_29
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_29} :catch_2a

    goto :goto_2d

    :catch_2a
    return v2

    :cond_2b
    const/16 v0, 0x1f90

    .line 236
    :goto_2d
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 235
    invoke-static {v1, v0, v2}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 237
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->setGlobalProxy(Landroid/net/ProxyInfo;)V

    return v4

    :cond_37
    return v2
.end method

.method public loadGlobalProxy()V
    .registers 6

    .line 182
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->loadDeprecatedGlobalHttpProxy()Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_7e

    .line 185
    :cond_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 186
    const-string v1, "global_http_proxy_host"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 187
    const-string v2, "global_http_proxy_port"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 188
    const-string v3, "global_http_proxy_exclusion_list"

    invoke-static {v0, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 189
    const-string v4, "global_proxy_pac_url"

    invoke-static {v0, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7e

    .line 192
    :cond_33
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_42

    .line 193
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object v1

    goto :goto_4a

    .line 196
    :cond_42
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/ProxyUtils;->exclusionStringAsList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 195
    invoke-static {v1, v2, v3}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v1

    .line 198
    :goto_4a
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->isValid()Z

    move-result v2

    if-nez v2, :cond_64

    .line 199
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid proxy properties, ignoring: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 203
    :cond_64
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v2

    .line 204
    :try_start_67
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    .line 205
    monitor-exit v2
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_7f

    .line 207
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7e

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mPacProxyManager:Landroid/net/PacProxyManager;

    if-eqz v0, :cond_7e

    .line 208
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;Landroid/net/ProxyInfo;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_7e
    :goto_7e
    return-void

    :catchall_7f
    move-exception p0

    .line 205
    :try_start_80
    monitor-exit v2
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_7f

    throw p0
.end method

.method public sendProxyBroadcast()V
    .registers 5

    .line 250
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    if-eqz v0, :cond_7

    goto :goto_10

    :cond_7
    const/4 v0, 0x0

    .line 252
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const-string v2, ""

    invoke-static {v2, v0, v1}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 254
    :goto_10
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mPacProxyManager:Landroid/net/PacProxyManager;

    if-eqz v1, :cond_17

    .line 255
    invoke-virtual {v1, v0}, Landroid/net/PacProxyManager;->setCurrentProxyScriptUrl(Landroid/net/ProxyInfo;)V

    .line 258
    :cond_17
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->shouldSendBroadcast(Landroid/net/ProxyInfo;)Z

    move-result v1

    if-nez v1, :cond_1e

    return-void

    .line 261
    :cond_1e
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sending Proxy Broadcast for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.PROXY_CHANGE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x24000000

    .line 263
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 265
    const-string v2, "android.intent.extra.PROXY_INFO"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 266
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 268
    :try_start_46
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mContext:Landroid/content/Context;

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_51

    .line 270
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_51
    move-exception p0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 271
    throw p0
.end method

.method public setDefaultProxy(Landroid/net/ProxyInfo;)V
    .registers 5

    .line 337
    const-string v0, "Invalid proxy properties, ignoring: "

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    sget-object v1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 338
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 p1, 0x0

    .line 341
    :cond_1b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v1

    .line 342
    :try_start_1e
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mDefaultProxy:Landroid/net/ProxyInfo;

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    monitor-exit v1

    return-void

    :catchall_28
    move-exception p0

    goto :goto_7b

    :cond_2a
    if-eqz p1, :cond_45

    .line 343
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->isValid()Z

    move-result v2

    if-nez v2, :cond_45

    .line 344
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    monitor-exit v1

    return-void

    .line 353
    :cond_45
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-eqz v0, :cond_6e

    if-eqz p1, :cond_6e

    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 354
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    .line 355
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    invoke-virtual {v2}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 356
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    .line 357
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->sendProxyBroadcast()V

    .line 358
    monitor-exit v1

    return-void

    .line 360
    :cond_6e
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mDefaultProxy:Landroid/net/ProxyInfo;

    .line 362
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-eqz p1, :cond_76

    monitor-exit v1

    return-void

    .line 363
    :cond_76
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->sendProxyBroadcast()V

    .line 364
    monitor-exit v1

    return-void

    :goto_7b
    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_1e .. :try_end_7c} :catchall_28

    throw p0
.end method

.method public setGlobalProxy(Landroid/net/ProxyInfo;)V
    .registers 10

    .line 284
    const-string v0, "Invalid proxy properties, ignoring: "

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v1

    .line 286
    :try_start_5
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-ne p1, v2, :cond_e

    monitor-exit v1

    return-void

    :catchall_b
    move-exception p0

    goto/16 :goto_bd

    :cond_e
    if-eqz p1, :cond_18

    .line 287
    invoke-virtual {p1, v2}, Landroid/net/ProxyInfo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    monitor-exit v1

    return-void

    .line 288
    :cond_18
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-eqz v2, :cond_24

    invoke-virtual {v2, p1}, Landroid/net/ProxyInfo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    monitor-exit v1

    return-void

    :cond_24
    if-eqz p1, :cond_88

    .line 294
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3c

    sget-object v2, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 295
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_88

    .line 296
    :cond_3c
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->isValid()Z

    move-result v2

    if-nez v2, :cond_55

    .line 297
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    monitor-exit v1

    return-void

    .line 300
    :cond_55
    new-instance v0, Landroid/net/ProxyInfo;

    invoke-direct {v0, p1}, Landroid/net/ProxyInfo;-><init>(Landroid/net/ProxyInfo;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    .line 301
    invoke-virtual {v0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 302
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    invoke-virtual {v2}, Landroid/net/ProxyInfo;->getPort()I

    move-result v2

    .line 303
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    invoke-virtual {v3}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/ProxyUtils;->exclusionListAsString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 304
    sget-object v4, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7f

    .line 305
    const-string p1, ""

    goto :goto_92

    :cond_7f
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_92

    .line 307
    :cond_88
    const-string v0, ""

    .line 309
    const-string v3, ""

    .line 310
    const-string p1, ""

    const/4 v2, 0x0

    .line 311
    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    const/4 v2, 0x0

    .line 313
    :goto_92
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 314
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_9c
    .catchall {:try_start_5 .. :try_end_9c} :catchall_b

    .line 316
    :try_start_9c
    const-string v7, "global_http_proxy_host"

    invoke-static {v4, v7, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 317
    const-string v0, "global_http_proxy_port"

    invoke-static {v4, v0, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 318
    const-string v0, "global_http_proxy_exclusion_list"

    invoke-static {v4, v0, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 319
    const-string v0, "global_proxy_pac_url"

    invoke-static {v4, v0, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_b0
    .catchall {:try_start_9c .. :try_end_b0} :catchall_b8

    .line 321
    :try_start_b0
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 324
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->sendProxyBroadcast()V

    .line 325
    monitor-exit v1

    return-void

    :catchall_b8
    move-exception p0

    .line 321
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 322
    throw p0

    .line 325
    :goto_bd
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_b0 .. :try_end_be} :catchall_b

    throw p0
.end method

.method public updateDefaultNetworkProxyPortForPAC(Landroid/net/LinkProperties;Landroid/net/Network;)V
    .registers 6

    .line 389
    const-string p2, "Unexpected discrepancy between proxy in LP of default network and default proxy. The former has a PAC URL of "

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    .line 390
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->isPacProxy(Landroid/net/ProxyInfo;)Z

    move-result v1

    if-eqz v1, :cond_5e

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->isPacProxy(Landroid/net/ProxyInfo;)Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 391
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mProxyLock:Ljava/lang/Object;

    monitor-enter v1

    .line 399
    :try_start_19
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->mGlobalProxy:Landroid/net/ProxyInfo;

    if-nez p0, :cond_57

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p0

    .line 400
    invoke-virtual {v0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_57

    .line 401
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 403
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " while the latter has "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {v0}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 401
    invoke-static {p0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    :catchall_55
    move-exception p0

    goto :goto_5c

    .line 406
    :cond_57
    :goto_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_19 .. :try_end_58} :catchall_55

    .line 410
    invoke-virtual {p1, v0}, Landroid/net/LinkProperties;->setHttpProxy(Landroid/net/ProxyInfo;)V

    return-void

    .line 406
    :goto_5c
    :try_start_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_55

    throw p0

    :cond_5e
    return-void
.end method
