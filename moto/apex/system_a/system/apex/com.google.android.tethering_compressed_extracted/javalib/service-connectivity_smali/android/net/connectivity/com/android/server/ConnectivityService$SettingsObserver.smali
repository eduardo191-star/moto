.class Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;
.super Landroid/database/ContentObserver;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SettingsObserver"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mUriEventMap:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;)V
    .registers 5

    const/4 v0, 0x0

    .line 7966
    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 7967
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mUriEventMap:Ljava/util/HashMap;

    .line 7968
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mContext:Landroid/content/Context;

    .line 7969
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mHandler:Landroid/os/Handler;

    .line 7970
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    return-void
.end method

.method private sendMessage(I)V
    .registers 2

    .line 8016
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method


# virtual methods
.method observe(Landroid/net/Uri;I)V
    .registers 6

    .line 7983
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mUriEventMap:Ljava/util/HashMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;-><init>(IZ)V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7984
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    .line 7985
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    invoke-virtual {v0, p2, p1, v2, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->registerContentObserver(Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method observeForAllUsers(Landroid/net/Uri;I)V
    .registers 9

    .line 7998
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_a

    .line 7999
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->observe(Landroid/net/Uri;I)V

    return-void

    .line 8002
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mUriEventMap:Ljava/util/HashMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;-><init>(IZ)V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8003
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 8004
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    const/4 v3, 0x0

    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    move-object v4, p0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->registerContentObserverAsUser(Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;Landroid/os/UserHandle;)V

    return-void
.end method

.method public onChange(Z)V
    .registers 2

    .line 8021
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Should never be reached."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onChange(ZLandroid/net/Uri;)V
    .registers 3

    .line 8026
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mUriEventMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;

    if-eqz p1, :cond_10

    .line 8028
    iget p1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;->what:I

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->sendMessage(I)V

    return-void

    .line 8030
    :cond_10
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No matching event to send for URI="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    return-void
.end method

.method public onChange(ZLjava/util/Collection;ILandroid/os/UserHandle;)V
    .registers 5

    .line 8037
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_14

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/Uri;

    .line 8038
    invoke-virtual {p0, p1, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->onChange(ZLandroid/net/Uri;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method onUsersChanged()V
    .registers 4

    .line 8008
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->mUriEventMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;

    .line 8009
    iget-boolean v2, v1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;->forAllUsers:Z

    if-eqz v2, :cond_a

    .line 8010
    iget v1, v1, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;->what:I

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;->sendMessage(I)V

    goto :goto_a

    :cond_20
    return-void
.end method
