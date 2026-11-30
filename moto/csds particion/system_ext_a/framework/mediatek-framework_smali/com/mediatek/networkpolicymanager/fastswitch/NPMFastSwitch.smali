.class public Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
.super Ljava/lang/Object;
.source "NPMFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;,
        Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;,
        Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "NPMFastSwitch"

.field private static volatile blacklist sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

.field private static final blacklist sNPMFastSwitchLock:Ljava/lang/Object;


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mGeneralReportCallback:Landroid/os/Message;

.field private final blacklist mGeneralReportCallbackLock:Ljava/lang/Object;

.field private blacklist mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

.field private blacklist mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

.field private final blacklist mListenerThreadLock:Ljava/lang/Object;

.field private final blacklist mReportWaitInMs:J

.field private final blacklist mRequestWaitInMs:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmGeneralReportCallbackLock(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallbackLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmListenerThreadLock(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThreadLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmGeneralReportCallback(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Landroid/os/Message;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmListenerHandler(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->notifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smloge(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlogi(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 57
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sNPMFastSwitchLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mContext:Landroid/content/Context;

    .line 61
    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    .line 62
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThreadLock:Ljava/lang/Object;

    .line 63
    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    .line 64
    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    .line 65
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallbackLock:Ljava/lang/Object;

    .line 66
    const-wide/16 v1, 0xa

    iput-wide v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mReportWaitInMs:J

    .line 67
    const-wide/16 v1, 0x1f4

    iput-wide v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mRequestWaitInMs:J

    .line 71
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mContext:Landroid/content/Context;

    .line 72
    new-instance v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;-><init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread-IA;)V

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    .line 73
    return-void
.end method

.method public static blacklist getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 83
    sget-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    if-nez v0, :cond_17

    .line 84
    sget-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sNPMFastSwitchLock:Ljava/lang/Object;

    monitor-enter v0

    .line 85
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    if-nez v1, :cond_12

    .line 86
    new-instance v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    .line 88
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 90
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sInstance:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    return-object v0
.end method

.method private static blacklist getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 569
    const/4 v0, 0x3

    .line 576
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z
    .registers 7
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 203
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_32

    if-nez p2, :cond_7

    goto :goto_32

    .line 209
    :cond_7
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v2

    const/16 v3, 0x20

    if-ge v2, v3, :cond_17

    .line 210
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v2

    if-ge v2, v1, :cond_16

    goto :goto_17

    .line 214
    :cond_16
    return v1

    .line 211
    :cond_17
    :goto_17
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: Unsupported group "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(ZLjava/lang/String;)V

    .line 212
    return v0

    .line 204
    :cond_32
    :goto_32
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: info is null:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_41

    move v3, v1

    goto :goto_42

    :cond_41
    move v3, v0

    :goto_42
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", service is null:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p2, :cond_50

    move v3, v1

    goto :goto_51

    :cond_50
    move v3, v0

    :goto_51
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(ZLjava/lang/String;)V

    .line 206
    return v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPMFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPMFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    return-void
.end method

.method private static blacklist loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 605
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPMFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    return-void
.end method

.method private static blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPMFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    return-void
.end method

.method private blacklist notifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V
    .registers 3
    .param p1, "request"    # Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    .line 498
    monitor-enter p1

    .line 499
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 500
    monitor-exit p1

    .line 501
    return-void

    .line 500
    :catchall_6
    move-exception v0

    monitor-exit p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_6

    throw v0
.end method

.method private blacklist processGeneralAction(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Z)Z
    .registers 12
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .param p2, "isGet"    # Z

    .line 293
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 294
    .local v0, "b":Landroid/os/Bundle;
    sget-object v1, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_BKS_SUBACT:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 295
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 296
    .local v3, "mKey":Ljava/lang/String;
    const-string v4, "parmactext"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b4

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b4

    .line 297
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 298
    .local v5, "bVal":Ljava/lang/String;
    if-eqz v5, :cond_b4

    .line 299
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 301
    .local v6, "mVal":I
    const-string v7, "JXNQRY"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_49

    .line 302
    add-int/lit8 v6, v6, 0x1

    goto :goto_53

    .line 303
    :cond_49
    const-string v7, "JXNSVR"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 304
    add-int/lit8 v6, v6, 0x2

    .line 306
    :cond_53
    :goto_53
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    invoke-virtual {p1, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->resetBundle(Landroid/os/Bundle;)V

    .line 308
    const-string v4, "TIMEOUTINMS"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_70

    .line 309
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_70

    .line 310
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_72

    :cond_70
    const-string v4, ""

    .line 311
    .local v4, "timeout":Ljava/lang/String;
    :goto_72
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[FastSwitch]: config parameter: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", value: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", subact: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", isGet: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", timeout: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->logi(Ljava/lang/String;)V

    .line 313
    if-eqz p2, :cond_b4

    .line 314
    const/4 v1, 0x1

    return v1

    .line 318
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v3    # "mKey":Ljava/lang/String;
    .end local v4    # "timeout":Ljava/lang/String;
    .end local v5    # "bVal":Ljava/lang/String;
    .end local v6    # "mVal":I
    :cond_b4
    goto/16 :goto_e

    .line 319
    :cond_b6
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist sendRequest(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;J)Z
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .param p2, "timeoutInMs"    # J

    .line 512
    const/4 v0, 0x0

    .line 513
    .local v0, "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    const/4 v1, 0x0

    .line 515
    .local v1, "msg":Landroid/os/Message;
    new-instance v2, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    invoke-direct {v2, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;-><init>(Ljava/lang/Object;)V

    move-object v0, v2

    .line 516
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThreadLock:Ljava/lang/Object;

    monitor-enter v2

    .line 517
    :try_start_b
    iget-object v3, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    const/4 v4, 0x0

    if-nez v3, :cond_17

    .line 518
    const-string v3, "[FastSwitch]: sendRequest, no listener"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 519
    monitor-exit v2

    return v4

    .line 521
    :cond_17
    iget-object v3, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    .line 522
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "parmactext"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 523
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v6

    long-to-int v7, p2

    .line 521
    invoke-virtual {v3, v5, v6, v7, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    move-object v1, v3

    .line 524
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 525
    monitor-exit v2
    :try_end_35
    .catchall {:try_start_b .. :try_end_35} :catchall_7d

    .line 527
    monitor-enter v0

    .line 528
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-ltz v2, :cond_60

    .line 530
    :try_start_3c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 531
    .local v2, "now":J
    add-long v5, v2, p2

    .line 532
    .local v5, "deadline":J
    :goto_42
    iget v7, v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_7a

    if-nez v7, :cond_5f

    cmp-long v7, v2, v5

    if-gez v7, :cond_5f

    .line 534
    sub-long v7, v5, v2

    :try_start_4c
    invoke-virtual {v0, v7, v8}, Ljava/lang/Object;->wait(J)V
    :try_end_4f
    .catch Ljava/lang/InterruptedException; {:try_start_4c .. :try_end_4f} :catch_5d
    .catchall {:try_start_4c .. :try_end_4f} :catchall_55

    .line 538
    :goto_4f
    :try_start_4f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    move-wide v2, v7

    .line 539
    goto :goto_42

    .line 538
    :catchall_55
    move-exception v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    move-wide v2, v7

    .line 539
    nop

    .end local v0    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v1    # "msg":Landroid/os/Message;
    .end local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
    .end local p1    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .end local p2    # "timeoutInMs":J
    throw v4

    .line 535
    .restart local v0    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .restart local v1    # "msg":Landroid/os/Message;
    .restart local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
    .restart local p1    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local p2    # "timeoutInMs":J
    :catch_5d
    move-exception v7

    goto :goto_4f

    .line 541
    .end local v2    # "now":J
    .end local v5    # "deadline":J
    :cond_5f
    goto :goto_6a

    .line 543
    :cond_60
    :goto_60
    iget v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I
    :try_end_62
    .catchall {:try_start_4f .. :try_end_62} :catchall_7a

    if-nez v2, :cond_6a

    .line 545
    :try_start_64
    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_67
    .catch Ljava/lang/InterruptedException; {:try_start_64 .. :try_end_67} :catch_68
    .catchall {:try_start_64 .. :try_end_67} :catchall_7a

    .line 548
    :goto_67
    goto :goto_60

    .line 546
    :catch_68
    move-exception v2

    goto :goto_67

    .line 551
    :cond_6a
    :goto_6a
    :try_start_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_7a

    .line 552
    iget v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    if-nez v2, :cond_74

    .line 553
    const-string v2, "[FastSwitch]: sendRequest: Blocking command timed out. Something has gone terribly wrong."

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 556
    :cond_74
    iget v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    if-lez v2, :cond_79

    const/4 v4, 0x1

    :cond_79
    return v4

    .line 551
    :catchall_7a
    move-exception v2

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw v2

    .line 525
    :catchall_7d
    move-exception v3

    :try_start_7e
    monitor-exit v2
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7d

    throw v3
.end method


# virtual methods
.method public blacklist addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;Landroid/os/Bundle;)V
    .registers 8
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    .param p3, "b"    # Landroid/os/Bundle;

    .line 102
    if-eqz p1, :cond_71

    if-nez p2, :cond_5

    goto :goto_71

    .line 109
    :cond_5
    :try_start_5
    invoke-interface {p2, p1, p3}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V

    .line 110
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThreadLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_59

    .line 111
    :try_start_b
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v1

    sget-object v2, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    if-ne v1, v2, :cond_1b

    .line 112
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->start()V

    goto :goto_54

    .line 113
    :cond_1b
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v1

    sget-object v2, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v1, v2, :cond_38

    .line 114
    const-string v1, "addFastSwitchListener: thread TERMINATED, re-new and start"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 115
    new-instance v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;-><init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread-IA;)V

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    .line 116
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->start()V

    goto :goto_54

    .line 118
    :cond_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addFastSwitchListener: thread state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->logi(Ljava/lang/String;)V

    .line 120
    :goto_54
    monitor-exit v0

    .line 123
    goto :goto_70

    .line 120
    :catchall_56
    move-exception v1

    monitor-exit v0
    :try_end_58
    .catchall {:try_start_b .. :try_end_58} :catchall_56

    .end local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
    .end local p1    # "listener":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .end local p2    # "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    .end local p3    # "b":Landroid/os/Bundle;
    :try_start_58
    throw v1
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_58 .. :try_end_59} :catch_59

    .line 121
    .restart local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
    .restart local p1    # "listener":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .restart local p2    # "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    .restart local p3    # "b":Landroid/os/Bundle;
    :catch_59
    move-exception v0

    .line 122
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[FastSwitch]: addFastSwitchListener fail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 124
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_70
    return-void

    .line 103
    :cond_71
    :goto_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: info is null:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_82

    move v3, v1

    goto :goto_83

    :cond_82
    move v3, v2

    :goto_83
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", service is null:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p2, :cond_90

    goto :goto_91

    :cond_90
    move v1, v2

    :goto_91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 105
    return-void
.end method

.method public blacklist configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)V
    .registers 6
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 134
    invoke-direct {p0, p1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 135
    return-void

    .line 138
    :cond_7
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->processGeneralAction(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Z)Z

    .line 141
    :try_start_b
    invoke-interface {p2, p1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    .line 144
    goto :goto_26

    .line 142
    :catch_f
    move-exception v0

    .line 143
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[FastSwitch]: configFastSwitchInfo fail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 145
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_26
    return-void
.end method

.method public blacklist configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)I
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .param p2, "service"    # Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 158
    const-string v0, "TIMEOUTINMS"

    const/4 v1, -0x1

    .line 159
    .local v1, "ret":I
    const/4 v2, 0x0

    .line 160
    .local v2, "needWait":Z
    const/4 v3, 0x0

    .line 161
    .local v3, "waitResult":Z
    invoke-direct {p0, p1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->isValid(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z

    move-result v4

    if-nez v4, :cond_c

    .line 162
    return v1

    .line 165
    :cond_c
    const/4 v4, 0x1

    invoke-direct {p0, p1, v4}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->processGeneralAction(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Z)Z

    move-result v2

    .line 168
    :try_start_11
    invoke-interface {p2, p1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v4

    move v1, v4

    .line 170
    if-eqz v2, :cond_81

    if-nez v1, :cond_81

    .line 171
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v4

    .line 172
    .local v4, "b":Landroid/os/Bundle;
    invoke-virtual {v4, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 173
    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2f

    .line 174
    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_2f
    const-string v0, "-1"
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_31} :catch_82

    .line 175
    .local v0, "timeout":Ljava/lang/String;
    :goto_31
    const/4 v5, 0x0

    .line 177
    .local v5, "timeoutInMs":I
    :try_start_32
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6
    :try_end_3a
    .catch Ljava/lang/NumberFormatException; {:try_start_32 .. :try_end_3a} :catch_3c
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3a} :catch_82

    move v5, v6

    .line 180
    goto :goto_53

    .line 178
    :catch_3c
    move-exception v6

    .line 179
    .local v6, "e":Ljava/lang/NumberFormatException;
    :try_start_3d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[FastSwitch]: configFastSwitchInfoWithIntResult e:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 182
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :goto_53
    const-wide/16 v6, 0x1f4

    if-lez v5, :cond_59

    int-to-long v8, v5

    goto :goto_5a

    :cond_59
    move-wide v8, v6

    :goto_5a
    invoke-direct {p0, p1, v8, v9}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->sendRequest(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;J)Z

    move-result v8

    move v3, v8

    .line 183
    if-nez v3, :cond_81

    .line 184
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[FastSwitch]: configFastSwitchInfoWithIntResult fail to wait callback, wait "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 185
    if-lez v5, :cond_6f

    int-to-long v6, v5

    :cond_6f
    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "ms"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 184
    invoke-static {v6}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V
    :try_end_80
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_80} :catch_82

    .line 186
    const/4 v1, -0x1

    .line 191
    .end local v0    # "timeout":Ljava/lang/String;
    .end local v4    # "b":Landroid/os/Bundle;
    .end local v5    # "timeoutInMs":I
    :cond_81
    goto :goto_99

    .line 189
    :catch_82
    move-exception v0

    .line 190
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: configFastSwitchInfoWithIntResult fail: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 192
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_99
    return v1
.end method

.method public blacklist notifyGeneralReport(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 8
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 251
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    if-nez v0, :cond_10

    .line 253
    const-wide/16 v0, 0xa

    :try_start_6
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_9} :catch_a

    .line 256
    goto :goto_b

    .line 254
    :catch_a
    move-exception v0

    .line 257
    :goto_b
    const-string v0, "[FastSwitch]: ACTION_REPORT_GEN comes earlier, wait 10ms"

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 259
    :cond_10
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallbackLock:Ljava/lang/Object;

    monitor-enter v0

    .line 260
    :try_start_13
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    if-eqz v1, :cond_83

    .line 261
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    .line 262
    .local v1, "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    iget-object v2, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->argument:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    .line 263
    .local v2, "innerreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    iget-object v3, v2, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->argument:Ljava/lang/Object;

    check-cast v3, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 264
    .local v3, "orig":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    iget-object v4, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    iget v4, v4, Landroid/os/Message;->arg1:I

    const/16 v5, 0x14

    if-ne v4, v5, :cond_45

    .line 265
    invoke-virtual {v3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v4

    if-ne v4, v5, :cond_45

    .line 266
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v4

    const/16 v5, 0x6a

    if-eq v4, v5, :cond_3c

    goto :goto_45

    .line 274
    :cond_3c
    const/4 v4, 0x1

    iput v4, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 275
    iput-object p1, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->ret:Ljava/lang/Object;

    .line 276
    invoke-direct {p0, v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->notifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V

    .line 277
    .end local v1    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v2    # "innerreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v3    # "orig":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    goto :goto_88

    .line 267
    .restart local v1    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .restart local v2    # "innerreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .restart local v3    # "orig":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_45
    :goto_45
    const/4 v4, -0x1

    iput v4, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 268
    invoke-direct {p0, v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->notifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V

    .line 269
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: actions mismatch. origact:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  reportact:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 270
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  requestact:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mGeneralReportCallback:Landroid/os/Message;

    iget v5, v5, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 269
    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 272
    monitor-exit v0

    return-void

    .line 278
    .end local v1    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v2    # "innerreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v3    # "orig":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_83
    const-string v1, "[FastSwitch]: mGeneralReportCallback is still null after 10ms"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 281
    :goto_88
    monitor-exit v0

    .line 282
    return-void

    .line 281
    :catchall_8a
    move-exception v1

    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_13 .. :try_end_8c} :catchall_8a

    throw v1
.end method

.method public blacklist stopGeneralReportListenerThread()V
    .registers 4

    .line 222
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThreadLock:Ljava/lang/Object;

    monitor-enter v0

    .line 223
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopGeneralReportListenerThread: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 224
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v1

    sget-object v2, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    if-eq v1, v2, :cond_38

    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    .line 225
    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v1

    sget-object v2, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-eq v1, v2, :cond_38

    .line 226
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->shutDown()V
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_65

    .line 229
    :cond_38
    :try_start_38
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->join()V
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3d} :catch_3e
    .catchall {:try_start_38 .. :try_end_3d} :catchall_65

    .line 232
    goto :goto_3f

    .line 230
    :catch_3e
    move-exception v1

    .line 233
    :goto_3f
    :try_start_3f
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->resetLooper()V

    .line 234
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerHandler:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopGeneralReportListenerThread done: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->mListenerThread:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;

    invoke-virtual {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->loge(Ljava/lang/String;)V

    .line 236
    monitor-exit v0

    .line 237
    return-void

    .line 236
    :catchall_65
    move-exception v1

    monitor-exit v0
    :try_end_67
    .catchall {:try_start_3f .. :try_end_67} :catchall_65

    throw v1
.end method
