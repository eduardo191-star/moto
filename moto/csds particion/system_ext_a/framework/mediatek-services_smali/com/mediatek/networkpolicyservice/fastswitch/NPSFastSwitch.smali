.class public Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;
.super Ljava/lang/Object;
.source "NPSFastSwitch.java"


# static fields
.field private static final FEATURE_STATE_PROPERTY:Ljava/lang/String; = "persist.vendor.jxnps.fastswitch.enabled"

.field private static final FLAG_APK_PAU_MONITOR:I = 0x10

.field private static final FLAG_APK_RES_MONITOR:I = 0x8

.field private static final FLAG_APK_STP_MONITOR:I = 0x20

.field private static final FLAG_APK_STR_MONITOR:I = 0x4

.field private static final FLAG_FPP_PAU_MONITOR:I = 0x1

.field private static final FLAG_FPP_RES_MONITOR:I = 0x2

.field private static final FLAG_INIT_MONITOR:I = 0x0

.field private static final IFASTSWITCH_LISTENER_MAX:I = 0x64

.field private static final TAG:Ljava/lang/String; = "NPSFastSwitch"

.field private static final sIFastSwitchListenerLock:Ljava/lang/Object;

.field private static sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
            ">;"
        }
    .end annotation
.end field

.field private static sInited:Z

.field private static volatile sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

.field private static sListenerPids:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sListenerSource:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sListenerVersions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sNFSSL:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;

.field private static final sNPSFastSwitchLock:Ljava/lang/Object;

.field private static sNPSSM:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

.field private static sPidIfNames:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sPidListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;",
            ">;"
        }
    .end annotation
.end field

.field private static sPidNetTypes:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sPidOperFlag:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sPidUids:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sPidVersions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsIFastSwitchListenerLock()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerPids:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsListenerSource()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerVersions:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidIfNames:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidListeners()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidListeners:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidUids:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidVersions:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsInited(Z)V
    .registers 1

    sput-boolean p0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInited:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smloge(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smlogi(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smremoveAllIFastSwitchListenerFromRemoteCallbackList()V
    .registers 0

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeAllIFastSwitchListenerFromRemoteCallbackList()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 70
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNPSFastSwitchLock:Ljava/lang/Object;

    .line 77
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInited:Z

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    .line 81
    new-instance v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$1;

    invoke-direct {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$1;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 132
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    .line 133
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidVersions:Landroid/util/ArrayMap;

    .line 134
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidIfNames:Landroid/util/ArrayMap;

    .line 135
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidUids:Landroid/util/ArrayMap;

    .line 136
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidListeners:Landroid/util/ArrayMap;

    .line 138
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerPids:Landroid/util/ArrayMap;

    .line 140
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerVersions:Landroid/util/ArrayMap;

    .line 142
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    .line 147
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    .line 157
    new-instance v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$2;

    invoke-direct {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$2;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNPSSM:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    .line 190
    new-instance v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$3;

    invoke-direct {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$3;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNFSSL:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->mContext:Landroid/content/Context;

    .line 315
    iput-object p1, p0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->mContext:Landroid/content/Context;

    .line 316
    return-void
.end method

.method private cacheSDKListenerInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 9
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 957
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_22

    .line 958
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: cacheSDKListenerInfo wrong usage for action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 959
    return-void

    .line 962
    :cond_22
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 963
    .local v0, "b":Landroid/os/Bundle;
    if-eqz v0, :cond_1b9

    .line 964
    const-string v1, ""

    .line 965
    .local v1, "source":Ljava/lang/String;
    const-string v2, ""

    .line 966
    .local v2, "pid":Ljava/lang/String;
    const-string v3, "requestsource"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5a

    .line 967
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_40

    .line 968
    const-string v3, "[FastSwitch]: reqestsource in bundle, but no value"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 970
    return-void

    .line 972
    :cond_40
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 973
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: reqestsource in bundle, source: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 976
    :cond_5a
    const-string v3, "apkpid"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_88

    .line 977
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6e

    .line 978
    const-string v3, "[FastSwitch]: apkpid in bundle, but no value"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 980
    return-void

    .line 982
    :cond_6e
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 983
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: apkpid in bundle, pid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 986
    :cond_88
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1b9

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1b9

    .line 987
    sget-object v3, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidListeners:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    .line 989
    .local v3, "l":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    if-eqz v3, :cond_17c

    if-eqz v3, :cond_ac

    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17c

    .line 990
    :cond_ac
    const-string v4, "sdk"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b6

    goto/16 :goto_17c

    .line 1000
    :cond_b6
    const-string v4, "apkcapability"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ee

    .line 1001
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_ca

    .line 1002
    const-string v4, "[FastSwitch]: apkcapability in bundle, but no value"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_ee

    .line 1004
    :cond_ca
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1005
    .local v4, "v":Ljava/lang/String;
    sget-object v5, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1006
    sget-object v5, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidVersions:Landroid/util/ArrayMap;

    invoke-virtual {v5, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: apkcapability in bundle, cap: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1010
    .end local v4    # "v":Ljava/lang/String;
    :cond_ee
    :goto_ee
    const-string v4, "interfacename"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_121

    .line 1011
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_102

    .line 1012
    const-string v4, "[FastSwitch]: interfacename in bundle, but no value"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_121

    .line 1014
    :cond_102
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1015
    .restart local v4    # "v":Ljava/lang/String;
    sget-object v5, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-virtual {v5, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1016
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: interfacename in bundle, name: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1019
    .end local v4    # "v":Ljava/lang/String;
    :cond_121
    :goto_121
    const-string v4, "apkuid"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_154

    .line 1020
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_135

    .line 1021
    const-string v4, "[FastSwitch]: apkuid in bundle, but no value"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_154

    .line 1023
    :cond_135
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1024
    .restart local v4    # "v":Ljava/lang/String;
    sget-object v5, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidUids:Landroid/util/ArrayMap;

    invoke-virtual {v5, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: apkuid in bundle, uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1028
    .end local v4    # "v":Ljava/lang/String;
    :cond_154
    :goto_154
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1029
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: networktype, type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    goto :goto_1b9

    .line 991
    :cond_17c
    :goto_17c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: skip cache, l: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", pid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", source: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", ls: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    .line 992
    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 991
    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 997
    return-void

    .line 1032
    .end local v1    # "source":Ljava/lang/String;
    .end local v2    # "pid":Ljava/lang/String;
    .end local v3    # "l":Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    :cond_1b9
    :goto_1b9
    return-void
.end method

.method private configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 4
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 1167
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1168
    :try_start_3
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->resetOperFlag(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    .line 1169
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_f

    .line 1170
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->convertJavaInfoToNative(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    move-result-object v0

    .line 1171
    .local v0, "i":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V

    .line 1172
    return-void

    .line 1169
    .end local v0    # "i":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    :catchall_f
    move-exception v1

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 4
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 1182
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->convertJavaInfoToNative(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    move-result-object v0

    .line 1183
    .local v0, "i":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method private convertJavaInfoToNative(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .registers 14
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 1054
    new-instance v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    invoke-direct {v0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;-><init>()V

    .line 1055
    .local v0, "i":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    .line 1056
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    .line 1057
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getMonitorState()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorState:I

    .line 1058
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getMonitorSensitivity()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorSensitivity:I

    .line 1059
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getLocalLinkQuality()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mLocalLinkQuality:I

    .line 1060
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getFullLinkQuality()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mFullLinkQuality:I

    .line 1061
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSignalStrength()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSignalStrength:I

    .line 1062
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getUid()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mUid:I

    .line 1063
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-eqz v1, :cond_42

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v1

    goto :goto_43

    :cond_42
    move-object v1, v2

    :goto_43
    iput-object v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 1064
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_50

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v1

    goto :goto_51

    :cond_50
    move-object v1, v2

    :goto_51
    iput-object v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 1065
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcPort()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcPort:I

    .line 1066
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getDstPort()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstPort:I

    .line 1067
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getProto()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mProto:I

    .line 1068
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 1069
    .local v1, "b":Landroid/os/Bundle;
    const-string v3, ""

    .line 1070
    .local v3, "bstr":Ljava/lang/String;
    if-eqz v1, :cond_391

    .line 1071
    const-string v4, "apkcapability"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b2

    .line 1072
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_81

    .line 1073
    const-string v4, "[FastSwitch]: apkcapability in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_b2

    .line 1075
    :cond_81
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "apkcapability:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1076
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1077
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: apkcapability in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1080
    :cond_b2
    :goto_b2
    const-string v4, "apkpid"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const-string v6, ":"

    const-string v7, ","

    if-eqz v5, :cond_10a

    .line 1081
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_ca

    .line 1082
    const-string v4, "[FastSwitch]: apkpid in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_10a

    .line 1084
    :cond_ca
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_db

    move-object v8, v2

    goto :goto_dc

    :cond_db
    move-object v8, v7

    :goto_dc
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1085
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1086
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: apkpid in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1089
    :cond_10a
    :goto_10a
    const-string v4, "interfacename"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15e

    .line 1090
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_11e

    .line 1091
    const-string v4, "[FastSwitch]: interfacename in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_15e

    .line 1093
    :cond_11e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_12f

    move-object v8, v2

    goto :goto_130

    :cond_12f
    move-object v8, v7

    :goto_130
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1094
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1095
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: interfacename in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1098
    :cond_15e
    :goto_15e
    const-string v4, "requestsource"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b2

    .line 1099
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_172

    .line 1100
    const-string v4, "[FastSwitch]: reqestsource in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_1b2

    .line 1102
    :cond_172
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_183

    move-object v8, v2

    goto :goto_184

    :cond_183
    move-object v8, v7

    :goto_184
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1103
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1104
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: reqestsource in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1107
    :cond_1b2
    :goto_1b2
    const-string v4, "interfaceindex"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_206

    .line 1108
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1c6

    .line 1109
    const-string v4, "[FastSwitch]: interfaceindex in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_206

    .line 1111
    :cond_1c6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1d7

    move-object v8, v2

    goto :goto_1d8

    :cond_1d7
    move-object v8, v7

    :goto_1d8
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1112
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1113
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: interfaceindex in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1116
    :cond_206
    :goto_206
    const-string v4, "apkuid"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_25a

    .line 1117
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_21a

    .line 1118
    const-string v4, "[FastSwitch]: apkuid in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_25a

    .line 1120
    :cond_21a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_22b

    move-object v8, v2

    goto :goto_22c

    :cond_22b
    move-object v8, v7

    :goto_22c
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1121
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1122
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: apkuid in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1125
    :cond_25a
    :goto_25a
    const-string v4, "networktype"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2ae

    .line 1126
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_26e

    .line 1127
    const-string v4, "[FastSwitch]: networktype in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_2ae

    .line 1129
    :cond_26e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_27f

    move-object v8, v2

    goto :goto_280

    :cond_27f
    move-object v8, v7

    :goto_280
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1130
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: networktype in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1134
    :cond_2ae
    :goto_2ae
    const-string v4, "screenstate"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_302

    .line 1135
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2c2

    .line 1136
    const-string v4, "[FastSwitch]: screenstate in bundle, but value is null"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_302

    .line 1138
    :cond_2c2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2d3

    move-object v8, v2

    goto :goto_2d4

    :cond_2d3
    move-object v8, v7

    :goto_2d4
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1139
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1140
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: screenstate in bundle, bstr: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1143
    :cond_302
    :goto_302
    sget-object v4, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_BKS_SUBACT:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_30c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_391

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 1144
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 1145
    .local v8, "kstr":Ljava/lang/String;
    invoke-virtual {v1, v8}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_38f

    .line 1146
    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "[FastSwitch]: "

    if-nez v9, :cond_347

    .line 1147
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " in bundle, but value is null"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_38f

    .line 1149
    :cond_347
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_358

    move-object v11, v2

    goto :goto_359

    :cond_358
    move-object v11, v7

    :goto_359
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1150
    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1151
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " in bundle, bstr: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 1154
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v8    # "kstr":Ljava/lang/String;
    :cond_38f
    :goto_38f
    goto/16 :goto_30c

    .line 1156
    :cond_391
    invoke-direct {p0, v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->transferToStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    .line 1157
    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 326
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    if-nez v0, :cond_17

    .line 327
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNPSFastSwitchLock:Ljava/lang/Object;

    monitor-enter v0

    .line 328
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    if-nez v1, :cond_12

    .line 329
    new-instance v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    .line 331
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 333
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInstance:Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;

    return-object v0
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 1207
    const/4 v0, 0x3

    .line 1214
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method public static init()V
    .registers 2

    .line 344
    sget-boolean v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInited:Z

    if-nez v0, :cond_19

    .line 347
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNPSSM:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->addNativeFastSwitchServiceMonitor(Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;)V

    .line 348
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sNFSSL:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->addFastSwitchListener(Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;)Z

    move-result v0

    .line 349
    .local v0, "ret":Z
    if-eqz v0, :cond_19

    .line 350
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sInited:Z

    .line 351
    const-string v1, "[FastSwitch]: init done"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 354
    .end local v0    # "ret":Z
    :cond_19
    return-void
.end method

.method private isFastSwitchEnabled()Z
    .registers 5

    .line 782
    const/4 v0, 0x0

    .line 784
    .local v0, "ret":Ljava/lang/String;
    :try_start_1
    const-string v1, "persist.vendor.jxnps.fastswitch.enabled"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 785
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1b

    .line 786
    const-string v1, "[FastSwitch]: Feature is available"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 787
    return v2

    .line 789
    :cond_1b
    const-string v1, "[FastSwitch]: Feature is unavailable"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_20} :catch_39
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_20} :catch_21

    goto :goto_5a

    .line 793
    :catch_21
    move-exception v1

    .line 795
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: Feature is unavailable, e: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    goto :goto_5b

    .line 791
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_39
    move-exception v1

    .line 792
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: Feature is unavailable, wrong flags "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " e: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 796
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :goto_5a
    nop

    .line 797
    :goto_5b
    const/4 v1, 0x0

    return v1
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 1243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1244
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitch"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    return-void
.end method

.method private static removeAllIFastSwitchListenerFromRemoteCallbackList()V
    .registers 4

    .line 288
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 289
    .local v0, "n":I
    const/4 v1, 0x1

    if-ge v0, v1, :cond_f

    .line 290
    const-string v1, "[FastSwitch]: removeAllIFastSwitchListenerFromRemoteCallbackList, No IFastSwitchListener"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 292
    return-void

    .line 295
    :cond_f
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_11
    if-ltz v1, :cond_53

    .line 296
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: removeAllIFastSwitchListenerFromRemoteCallbackList: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 297
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 296
    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 298
    sget-object v2, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    sget-object v3, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 299
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    .line 298
    invoke-virtual {v2, v3}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 295
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    .line 301
    .end local v1    # "i":I
    :cond_53
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 302
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 303
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidVersions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 304
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 305
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidUids:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 306
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidListeners:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 307
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 308
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 309
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 310
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 311
    return-void
.end method

.method private resetOperFlag(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 12
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 858
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 859
    .local v0, "b":Landroid/os/Bundle;
    const/4 v1, -0x1

    if-nez v0, :cond_d

    .line 861
    const-string v2, "[FastSwitch]: no bundle info for reset flag"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 862
    return v1

    .line 865
    :cond_d
    const-string v2, "requestsource"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 866
    .local v2, "source":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 868
    const-string v3, "[FastSwitch]: no source info for reset flag"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 869
    return v1

    .line 872
    :cond_1f
    const-string v3, "sdk"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 873
    const-string v4, "fwservice"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 875
    const-string v3, "[FastSwitch]: non sdk/fwservice source"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 876
    return v1

    .line 879
    :cond_35
    const/4 v4, 0x0

    .line 880
    .local v4, "unset":I
    const/4 v5, 0x0

    .line 881
    .local v5, "set":I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v6

    packed-switch v6, :pswitch_data_f4

    .line 920
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: action "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " isn\'t to reset flag"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 921
    return v1

    .line 910
    :pswitch_5f
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 911
    const/16 v4, 0x1c

    .line 912
    const/16 v5, 0x20

    goto :goto_9d

    .line 915
    :cond_6a
    const-string v3, "[FastSwitch]: ignore fwservice stop for crashed \"sdk\" APK"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 916
    return v1

    .line 892
    :pswitch_70
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 893
    const/16 v4, 0x34

    .line 894
    const/16 v5, 0x8

    goto :goto_9d

    .line 896
    :cond_7b
    const/4 v4, 0x1

    .line 897
    const/4 v5, 0x2

    .line 899
    goto :goto_9d

    .line 901
    :pswitch_7e
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_89

    .line 902
    const/16 v4, 0x2c

    .line 903
    const/16 v5, 0x10

    goto :goto_9d

    .line 905
    :cond_89
    const/4 v4, 0x2

    .line 906
    const/4 v5, 0x1

    .line 908
    goto :goto_9d

    .line 883
    :pswitch_8c
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_97

    .line 885
    const v4, 0x7fffffff

    .line 886
    const/4 v5, 0x4

    goto :goto_9d

    .line 888
    :cond_97
    const-string v3, "[FastSwitch]: wrong usage, fwservice shouldn\'t start monitor"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 890
    nop

    .line 924
    :goto_9d
    const-string v3, "apkpid"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 925
    .local v3, "pid":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_ed

    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v6, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_b2

    goto :goto_ed

    .line 931
    :cond_b2
    :try_start_b2
    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v6, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 932
    .local v6, "oflag":I
    not-int v7, v4

    and-int/2addr v7, v6

    or-int/2addr v7, v5

    .line 933
    .local v7, "nflag":I
    sget-object v8, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ca
    .catch Ljava/lang/NullPointerException; {:try_start_b2 .. :try_end_ca} :catch_cb

    .line 934
    return v6

    .line 935
    .end local v6    # "oflag":I
    .end local v7    # "nflag":I
    :catch_cb
    move-exception v6

    .line 936
    .local v6, "e":Ljava/lang/NullPointerException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[FastSwitch]: wrong usage, pid "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", e "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 937
    return v1

    .line 926
    .end local v6    # "e":Ljava/lang/NullPointerException;
    :cond_ed
    :goto_ed
    const-string v6, "[FastSwitch]: no pid info or non-sdk user to reset flag"

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 927
    return v1

    nop

    :pswitch_data_f4
    .packed-switch 0x3
        :pswitch_8c
        :pswitch_7e
        :pswitch_70
        :pswitch_5f
    .end packed-switch
.end method

.method private transferToStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3
    .param p1, "str"    # Ljava/lang/String;

    .line 1194
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    goto :goto_10

    :cond_a
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_10
    return-object v0
.end method

.method private validateFiveTuple(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z
    .registers 8
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 832
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    const/16 v1, 0xd

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2c

    .line 833
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_2c

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: wrong usage for action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 835
    return v2

    .line 837
    :cond_2c
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_65

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getDstIp()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_65

    .line 838
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getProto()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4d

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getProto()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4d

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getProto()I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_65

    .line 839
    :cond_4d
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcIp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getDstIp()Ljava/lang/String;

    move-result-object v3

    .line 840
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSrcPort()I

    move-result v4

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getDstPort()I

    move-result v5

    .line 839
    invoke-static {v0, v3, v4, v5}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIpPairValid(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_64

    goto :goto_65

    .line 844
    :cond_64
    return v1

    .line 841
    :cond_65
    :goto_65
    const-string v0, "[FastSwitch]: invalid parameter, sip/dip/sp/dp/port"

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 842
    return v2
.end method


# virtual methods
.method public addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Landroid/os/Bundle;)V
    .registers 9
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;
    .param p2, "b"    # Landroid/os/Bundle;

    .line 370
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 371
    :try_start_3
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->init()V

    .line 372
    sget-object v1, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    .line 373
    .local v1, "size":I
    const-string v2, ""

    .line 374
    .local v2, "pid":Ljava/lang/String;
    const-string v3, ""

    .line 375
    .local v3, "source":Ljava/lang/String;
    if-eqz p2, :cond_21

    .line 376
    const-string v4, "apkpid"

    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    .line 377
    const-string v4, "requestsource"

    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    goto :goto_26

    .line 379
    :cond_21
    const-string v4, "[FastSwitch]: addFastSwitchListener, bad caller"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 381
    :goto_26
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: addFastSwitchListener, total: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 383
    const/16 v4, 0x64

    if-lt v1, v4, :cond_66

    .line 384
    const-string v4, "[FastSwitch]: listener users >= 100, remove all old elements"

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 385
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->removeAllIFastSwitchListenerFromRemoteCallbackList()V

    .line 387
    :cond_66
    if-eqz p1, :cond_dc

    .line 388
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b7

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b7

    .line 389
    const-string v4, "sdk"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_96

    .line 390
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidListeners:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v4, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sListenerSource:Landroid/util/ArrayMap;

    invoke-virtual {v4, p1, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d7

    .line 395
    :cond_96
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: not catch "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    goto :goto_d7

    .line 398
    :cond_b7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: imperfect listener added, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 400
    :goto_d7
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, p1, v2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 402
    .end local v1    # "size":I
    .end local v2    # "pid":Ljava/lang/String;
    .end local v3    # "source":Ljava/lang/String;
    :cond_dc
    monitor-exit v0

    .line 403
    return-void

    .line 402
    :catchall_de
    move-exception v1

    monitor-exit v0
    :try_end_e0
    .catchall {:try_start_3 .. :try_end_e0} :catchall_de

    throw v1
.end method

.method public getCfgParm(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 703
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getFullLinkQuality(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 658
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 821
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 807
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->isFastSwitchEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    .line 808
    const-string v0, "[FastSwitch]: getInterfaceVersion, feature disabled"

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 809
    const/4 v0, 0x0

    return v0

    .line 811
    :cond_d
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getInterfaceVersion()I

    move-result v0

    return v0
.end method

.method public getLocalLinkQuality(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 647
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getMonitorSensitivity(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 566
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getMonitorState(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 544
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getNOSServerCapability(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 680
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public getSignalStrength(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 669
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v0

    return v0
.end method

.method public isFeatureEnabled(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 6
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 762
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v0

    .line 764
    .local v0, "action":I
    const/16 v1, 0x15

    const/4 v2, -0x1

    if-eq v0, v1, :cond_26

    .line 765
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: Wrong act "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " for query feature status"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 766
    return v2

    .line 769
    :cond_26
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->isFastSwitchEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    const/4 v2, 0x0

    :cond_2d
    return v2
.end method

.method public notifyScreenState(Z)V
    .registers 6
    .param p1, "isOn"    # Z

    .line 412
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 413
    .local v0, "b":Landroid/os/Bundle;
    if-eqz p1, :cond_a

    const-string v1, "screenon"

    goto :goto_c

    .line 414
    :cond_a
    const-string v1, "screenoff"

    .line 413
    :goto_c
    const-string v2, "screenstate"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    new-instance v1, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v2, 0x1

    const/16 v3, 0xc9

    invoke-direct {v1, v2, v3, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 417
    .local v1, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 418
    return-void
.end method

.method public onActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p1, "isTop"    # Z
    .param p2, "pid"    # I
    .param p3, "uid"    # I
    .param p4, "actName"    # Ljava/lang/String;
    .param p5, "pkgName"    # Ljava/lang/String;

    .line 443
    const/4 v0, 0x0

    .line 444
    .local v0, "act":I
    const/4 v1, 0x0

    .line 445
    .local v1, "opFlag":I
    const/4 v2, 0x0

    .line 446
    .local v2, "b":Landroid/os/Bundle;
    const/4 v3, 0x0

    .line 447
    .local v3, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    sget-object v4, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v4

    .line 448
    :try_start_7
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 450
    .local v5, "spid":Ljava/lang/String;
    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_130

    .line 451
    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_129

    .line 452
    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_30

    sget-object v6, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_31

    :cond_30
    move v6, v1

    :goto_31
    move v1, v6

    .line 453
    if-eqz p1, :cond_3a

    and-int/lit8 v6, v1, 0x1

    if-lez v6, :cond_3a

    .line 454
    const/4 v0, 0x5

    goto :goto_41

    .line 455
    :cond_3a
    if-nez p1, :cond_df

    and-int/lit8 v6, v1, 0x1

    if-nez v6, :cond_df

    .line 456
    const/4 v0, 0x4

    .line 464
    :goto_41
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    move-object v2, v6

    .line 465
    const-string v6, "apkcapability"

    sget-object v7, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidVersions:Landroid/util/ArrayMap;

    invoke-virtual {v7, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    const-string v6, "apkpid"

    invoke-virtual {v2, v6, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    const-string v6, "apkuid"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    const-string v6, "interfacename"

    sget-object v7, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-virtual {v7, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    const-string v6, "requestsource"

    const-string v7, "fwservice"

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    new-instance v6, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    sget-object v7, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {v7, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-direct {v6, v7, v0, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    move-object v3, v6

    .line 471
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onActivityStateChanged: isTop: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", pid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", uid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", actName: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", pkgName: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", opFlag: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", act: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V

    .line 483
    .end local v5    # "spid":Ljava/lang/String;
    monitor-exit v4
    :try_end_db
    .catchall {:try_start_7 .. :try_end_db} :catchall_132

    .line 486
    invoke-direct {p0, v3}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 487
    return-void

    .line 459
    .restart local v5    # "spid":Ljava/lang/String;
    :cond_df
    :try_start_df
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onActivityStateChanged: isTop: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", pid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", uid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", actName: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", pkgName: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", opFlag: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logi(Ljava/lang/String;)V

    .line 462
    monitor-exit v4

    return-void

    .line 476
    :cond_129
    const-string v6, "[FastSwitch]: onActivityStateChanged why networktype is null?"

    invoke-static {v6}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 477
    monitor-exit v4

    return-void

    .line 481
    :cond_130
    monitor-exit v4

    return-void

    .line 483
    .end local v5    # "spid":Ljava/lang/String;
    :catchall_132
    move-exception v5

    monitor-exit v4
    :try_end_134
    .catchall {:try_start_df .. :try_end_134} :catchall_132

    throw v5
.end method

.method public pauseMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 513
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 514
    return-void
.end method

.method public removeAllLinkInfoFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 636
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 637
    return-void
.end method

.method public removeAllUidsFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 599
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 600
    return-void
.end method

.method public removeLinkInfoFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 623
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->validateFiveTuple(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 624
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 626
    :cond_9
    return-void
.end method

.method public removeUidFromMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 588
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 589
    return-void
.end method

.method public resumeMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 523
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 524
    return-void
.end method

.method public setCfgParm(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 691
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 692
    return-void
.end method

.method public setFeatureEnabled(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 14
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 716
    const-string v0, " FastSwitch"

    const-string v1, "enable"

    const-string v2, "disable"

    const-string v3, "[FastSwitch]: "

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v4

    .line 717
    .local v4, "b":Landroid/os/Bundle;
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v5

    .line 719
    .local v5, "action":I
    const/4 v6, -0x1

    if-eqz v4, :cond_de

    const/16 v7, 0x15

    if-eq v5, v7, :cond_19

    goto/16 :goto_de

    .line 724
    :cond_19
    const-string v7, "requestsource"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 725
    .local v7, "source":Ljava/lang/String;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c7

    const-string v8, "platform"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2f

    goto/16 :goto_c7

    .line 731
    :cond_2f
    const-string v8, "featurecontroller"

    invoke-virtual {v4, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 732
    .local v8, "ops":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_52

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: no operation to do: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 735
    return v6

    .line 738
    :cond_52
    const-string v9, "1"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_79

    const-string v10, "-1"

    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_79

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: wrong operation to do: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 740
    return v6

    .line 744
    :cond_79
    :try_start_79
    const-string v10, "persist.vendor.jxnps.fastswitch.enabled"

    invoke-static {v10, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8f

    move-object v11, v1

    goto :goto_90

    :cond_8f
    move-object v11, v2

    :goto_90
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->logd(Ljava/lang/String;)V
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_9f} :catch_a1

    .line 746
    const/4 v0, 0x0

    return v0

    .line 747
    :catch_a1
    move-exception v10

    .line 749
    .local v10, "e":Ljava/lang/Exception;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v1, v2

    :goto_b3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 751
    .end local v10    # "e":Ljava/lang/Exception;
    return v6

    .line 727
    .end local v8    # "ops":Ljava/lang/String;
    :cond_c7
    :goto_c7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: not allow feature switch because error source info: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 728
    return v6

    .line 720
    .end local v7    # "source":Ljava/lang/String;
    :cond_de
    :goto_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[FastSwitch]: bundle is null or wrong act "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " for feature switch"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 721
    return v6
.end method

.method public setLinkInfoForMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 3
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 610
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->validateFiveTuple(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 611
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 613
    :cond_9
    return-void
.end method

.method public setMonitorSensitivity(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 555
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 556
    return-void
.end method

.method public setUidForMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 577
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 578
    return-void
.end method

.method public startMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 4
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 496
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->isFastSwitchEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    .line 497
    const-string v0, "[FastSwitch]: startMonitor, feature disabled"

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->loge(Ljava/lang/String;)V

    .line 498
    return-void

    .line 500
    :cond_c
    sget-object v0, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->sIFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 501
    :try_start_f
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->cacheSDKListenerInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 502
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_17

    .line 503
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 504
    return-void

    .line 502
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public stopMonitor(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 2
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 533
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 534
    return-void
.end method
