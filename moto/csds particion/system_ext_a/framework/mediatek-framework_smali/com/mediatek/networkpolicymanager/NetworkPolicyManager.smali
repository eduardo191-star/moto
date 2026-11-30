.class public Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;
.super Ljava/lang/Object;
.source "NetworkPolicyManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;
    }
.end annotation


# static fields
.field private static final blacklist FLAG_APK_PAU_MONITOR:I = 0x10

.field private static final blacklist FLAG_APK_RES_MONITOR:I = 0x8

.field private static final blacklist FLAG_APK_STP_MONITOR:I = 0x20

.field private static final blacklist FLAG_APK_STR_MONITOR:I = 0x4

.field private static final blacklist FLAG_FPP_PAU_MONITOR:I = 0x1

.field private static final blacklist FLAG_FPP_RES_MONITOR:I = 0x2

.field private static final blacklist FLAG_INIT_MONITOR:I = 0x0

.field private static final blacklist INOS_LISTENER_MAX:I = 0x64

.field public static final blacklist JXNPS_APK_BOOSTER:Ljava/lang/String; = "JXNPS_APK_BOOSTER"

.field public static final blacklist JXNPS_FAST_SWITCH:Ljava/lang/String; = "JXNPS_FAST_SWITCH"

.field public static final blacklist JXNPS_SERVICE_NAME:Ljava/lang/String; = "JXNetworkPolicyService"

.field public static final blacklist NAME_LOG:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "NetworkPolicyManager"

.field private static final blacklist sCurNPMcap:Ljava/lang/String; = "1.1"

.field private static final blacklist sDefaultIfName:Ljava/lang/String; = "default"

.field private static final blacklist sFastSwitchListenerLock:Ljava/lang/Object;

.field private static volatile blacklist sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

.field private static blacklist sINOSListenerHashSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/mediatek/networkpolicymanager/INOSListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sINOSListenerLock:Ljava/lang/Object;

.field private static blacklist sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/mediatek/networkpolicymanager/INOSListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sInstance:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

.field private static blacklist sIsIFastSwitchListenerRegistered:Z

.field private static blacklist sListenerPids:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/mediatek/networkpolicymanager/INOSListener;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sListenerVersions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/mediatek/networkpolicymanager/INOSListener;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile blacklist sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

.field private static final blacklist sNPServiceDeath:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;

.field private static final blacklist sNPServiceLock:Ljava/lang/Object;

.field private static blacklist sPidIfNames:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sPidNetTypes:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sPidOperFlag:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sPidUids:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sPidVersions:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->needReport(Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsINOSListenerHashSet()Ljava/util/HashSet;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsINOSListenerLock()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsListenerPids()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsListenerVersions()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPidIfNames()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPidNetTypes()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPidOperFlag()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPidUids()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidUids:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPidVersions()Landroid/util/ArrayMap;
    .registers 1

    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smloge(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlogi(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smresetFastSwitch()V
    .registers 0

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->resetFastSwitch()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smresetNPService()V
    .registers 0

    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->resetNPService()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 95
    new-instance v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-direct {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sInstance:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    .line 98
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 99
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceLock:Ljava/lang/Object;

    .line 101
    new-instance v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;

    invoke-direct {v1, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;-><init>(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient-IA;)V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceDeath:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;

    .line 105
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    .line 109
    new-instance v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$1;

    invoke-direct {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$1;-><init>()V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 154
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    .line 157
    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    .line 158
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    .line 159
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sFastSwitchListenerLock:Ljava/lang/Object;

    .line 165
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidUids:Landroid/util/ArrayMap;

    .line 166
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    .line 167
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    .line 168
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    .line 169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    .line 171
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    .line 176
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    .line 222
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    .line 234
    return-void
.end method

.method private blacklist addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;)V
    .registers 6
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    .line 1327
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v0

    .line 1328
    .local v0, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v0, :cond_29

    .line 1329
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1330
    .local v1, "b":Landroid/os/Bundle;
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "apkpid"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1331
    const-string v2, "requestsource"

    const-string v3, "platform"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1332
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    move-result-object v2

    invoke-virtual {v2, p1, v0, v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;Landroid/os/Bundle;)V

    .line 1333
    .end local v1    # "b":Landroid/os/Bundle;
    goto :goto_2e

    .line 1334
    :cond_29
    const-string v1, "[FastSwitch]: addFastSwitchListener, INetworkPolicyService is not existed."

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1336
    :goto_2e
    return-void
.end method

.method private blacklist calculatePlatformCapability(Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p1, "c"    # Ljava/lang/String;

    .line 1033
    const-string v0, "[FastSwitch]: calculatePlatformCapability e:"

    const-string v1, "1.1"

    const-string v2, ","

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_13

    .line 1034
    const-string v0, "[FastSwitch]: calculatePlatformCapability c is null"

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1035
    return-object v4

    .line 1039
    :cond_13
    :try_start_13
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    aget-object v3, v3, v5

    .line 1041
    .local v3, "max":Ljava/lang/String;
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v5, v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_29

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v6

    goto :goto_2b

    :cond_29
    const-string v5, ""

    .line 1042
    .local v5, "min":Ljava/lang/String;
    :goto_2b
    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpl-float v6, v6, v7

    if-lez v6, :cond_41

    move-object v6, v1

    goto :goto_42

    :cond_41
    move-object v6, v3

    .line 1043
    .local v6, "cap":Ljava/lang/String;
    :goto_42
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_9e

    .line 1044
    invoke-static {v6}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_73

    .line 1045
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_9e

    .line 1048
    :cond_73
    const/4 v6, 0x0

    .line 1049
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[FastSwitch]: calculatePlatformCapability max:"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ", min:"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ", sCurNPMcap:"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V
    :try_end_9e
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_9e} :catch_b5
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_9e} :catch_9f

    .line 1053
    :cond_9e
    :goto_9e
    return-object v6

    .line 1057
    .end local v3    # "max":Ljava/lang/String;
    .end local v5    # "min":Ljava/lang/String;
    .end local v6    # "cap":Ljava/lang/String;
    :catch_9f
    move-exception v1

    .line 1058
    .local v1, "e":Ljava/lang/NullPointerException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1059
    return-object v4

    .line 1054
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :catch_b5
    move-exception v1

    .line 1055
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1056
    return-object v4
.end method

.method private blacklist configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z
    .registers 5
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 554
    const/4 v0, 0x0

    .line 556
    .local v0, "status":Z
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v1

    .line 557
    .local v1, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v1, :cond_12

    .line 558
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/booster/NPMBooster;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/mediatek/networkpolicymanager/booster/NPMBooster;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)Z

    move-result v0

    goto :goto_17

    .line 560
    :cond_12
    const-string v2, "[Booster]: INetworkPolicyService is not existed."

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 562
    :goto_17
    return v0
.end method

.method private blacklist configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 9
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 1346
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v0

    .line 1347
    .local v0, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v0, :cond_7b

    .line 1348
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getCurrentUserCapability()Ljava/lang/String;

    move-result-object v1

    .line 1349
    .local v1, "capability":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getCurrentUserMonitoredIfName()Ljava/lang/String;

    move-result-object v2

    .line 1350
    .local v2, "ifname":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_19

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v3

    goto :goto_1e

    :cond_19
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1351
    .local v3, "b":Landroid/os/Bundle;
    :goto_1e
    const-string v4, "requestsource"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1353
    .local v4, "source":Ljava/lang/String;
    if-eqz v4, :cond_2e

    const-string v5, "platformprotect"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_67

    .line 1354
    :cond_2e
    const-string v5, "apkcapability"

    invoke-virtual {v3, v5, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1355
    const-string v5, "apkpid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1356
    const-string v5, "apkuid"

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1357
    const-string v5, "requestsource"

    const-string v6, "platform"

    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1358
    const-string v5, "interfacename"

    .line 1359
    const-string v6, "default"

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_60

    const/4 v6, 0x0

    goto :goto_61

    :cond_60
    move-object v6, v2

    .line 1358
    :goto_61
    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1360
    invoke-virtual {p1, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->resetBundle(Landroid/os/Bundle;)V

    .line 1362
    :cond_67
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1363
    :try_start_6a
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->resetOperFlag(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    .line 1364
    monitor-exit v5
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_78

    .line 1365
    iget-object v5, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    move-result-object v5

    invoke-virtual {v5, p1, v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)V

    .line 1366
    .end local v1    # "capability":Ljava/lang/String;
    .end local v2    # "ifname":Ljava/lang/String;
    .end local v3    # "b":Landroid/os/Bundle;
    .end local v4    # "source":Ljava/lang/String;
    goto :goto_80

    .line 1364
    .restart local v1    # "capability":Ljava/lang/String;
    .restart local v2    # "ifname":Ljava/lang/String;
    .restart local v3    # "b":Landroid/os/Bundle;
    .restart local v4    # "source":Ljava/lang/String;
    :catchall_78
    move-exception v6

    :try_start_79
    monitor-exit v5
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_78

    throw v6

    .line 1367
    .end local v1    # "capability":Ljava/lang/String;
    .end local v2    # "ifname":Ljava/lang/String;
    .end local v3    # "b":Landroid/os/Bundle;
    .end local v4    # "source":Ljava/lang/String;
    :cond_7b
    const-string v1, "[FastSwitch]: configFastSwitchInfo, INetworkPolicyService is not existed."

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1369
    :goto_80
    return-void
.end method

.method private blacklist configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 9
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 1385
    const/4 v0, -0x1

    .line 1387
    .local v0, "ret":I
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v1

    .line 1388
    .local v1, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v1, :cond_64

    .line 1389
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getCurrentUserCapability()Ljava/lang/String;

    move-result-object v2

    .line 1390
    .local v2, "capability":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getCurrentUserMonitoredIfName()Ljava/lang/String;

    move-result-object v3

    .line 1391
    .local v3, "ifname":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_1a

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v4

    goto :goto_1f

    :cond_1a
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 1392
    .local v4, "b":Landroid/os/Bundle;
    :goto_1f
    const-string v5, "apkcapability"

    invoke-virtual {v4, v5, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1393
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "apkpid"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1394
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "apkuid"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1395
    const-string v5, "requestsource"

    const-string v6, "platform"

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1396
    nop

    .line 1397
    const-string v5, "default"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_50

    const/4 v5, 0x0

    goto :goto_51

    :cond_50
    move-object v5, v3

    .line 1396
    :goto_51
    const-string v6, "interfacename"

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1398
    invoke-virtual {p1, v4}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->resetBundle(Landroid/os/Bundle;)V

    .line 1399
    iget-object v5, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    move-result-object v5

    invoke-virtual {v5, p1, v1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;Lcom/mediatek/networkpolicymanager/INetworkPolicyService;)I

    move-result v0

    .line 1401
    .end local v2    # "capability":Ljava/lang/String;
    .end local v3    # "ifname":Ljava/lang/String;
    .end local v4    # "b":Landroid/os/Bundle;
    goto :goto_69

    .line 1402
    :cond_64
    const-string v2, "[FastSwitch]: configFastSwitchInfoWithIntResult, INetworkPolicyService is not existed."

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1405
    :goto_69
    return v0
.end method

.method private blacklist getCurrentUserCapability()Ljava/lang/String;
    .registers 4

    .line 1115
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1116
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 1117
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method private blacklist getCurrentUserMonitoredIfName()Ljava/lang/String;
    .registers 4

    .line 1126
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1127
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 1128
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method public static blacklist getDefaultInstance()Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;
    .registers 1

    .line 242
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sInstance:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    return-object v0
.end method

.method private blacklist getIFastSwitchListener()Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;
    .registers 3

    .line 840
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    if-nez v0, :cond_1c

    .line 841
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 842
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    if-nez v1, :cond_17

    .line 843
    new-instance v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;

    invoke-direct {v1, p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;-><init>(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;)V

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    .line 983
    const-string v1, "[FastSwitch]: getIFastSwitchListener() successfully!"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    .line 985
    :cond_17
    monitor-exit v0

    goto :goto_1c

    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw v1

    .line 987
    :cond_1c
    :goto_1c
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    return-object v0
.end method

.method private blacklist getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    .registers 6

    .line 253
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    if-nez v0, :cond_4b

    .line 254
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 255
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    if-nez v1, :cond_46

    .line 256
    const-string v1, "JXNetworkPolicyService"

    invoke-static {v1}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_48

    .line 258
    .local v1, "b":Landroid/os/IBinder;
    if-eqz v1, :cond_26

    .line 259
    :try_start_13
    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v2

    sput-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 260
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    invoke-interface {v2}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceDeath:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    goto :goto_2b

    .line 262
    :cond_26
    const-string v2, "getINetworkPolicyService() fail"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_2b} :catch_2c
    .catchall {:try_start_13 .. :try_end_2b} :catchall_48

    .line 268
    :goto_2b
    goto :goto_46

    .line 264
    :catch_2c
    move-exception v2

    .line 266
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getINetworkPolicyService() fail: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 267
    const/4 v3, 0x0

    sput-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 270
    .end local v1    # "b":Landroid/os/IBinder;
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_46
    :goto_46
    monitor-exit v0

    goto :goto_4b

    :catchall_48
    move-exception v1

    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_2d .. :try_end_4a} :catchall_48

    throw v1

    .line 272
    :cond_4b
    :goto_4b
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    return-object v0
.end method

.method private static blacklist getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 1677
    const/4 v0, 0x3

    .line 1684
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist handleActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p1, "isTop"    # Z
    .param p2, "pid"    # I
    .param p3, "uid"    # I
    .param p4, "actName"    # Ljava/lang/String;
    .param p5, "pkgName"    # Ljava/lang/String;

    .line 580
    const/4 v0, 0x0

    .line 581
    .local v0, "act":I
    const/4 v1, 0x0

    .line 582
    .local v1, "opFlag":I
    const/4 v2, 0x0

    .line 583
    .local v2, "b":Landroid/os/Bundle;
    const/4 v3, 0x0

    .line 584
    .local v3, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    sget-object v4, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v4

    .line 586
    :try_start_7
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14c

    .line 587
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_145

    .line 588
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3c

    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_3d

    :cond_3c
    move v5, v1

    :goto_3d
    move v1, v5

    .line 589
    if-eqz p1, :cond_46

    and-int/lit8 v5, v1, 0x1

    if-lez v5, :cond_46

    .line 590
    const/4 v0, 0x5

    goto :goto_4d

    .line 591
    :cond_46
    if-nez p1, :cond_fb

    and-int/lit8 v5, v1, 0x1

    if-nez v5, :cond_fb

    .line 592
    const/4 v0, 0x4

    .line 600
    :goto_4d
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    move-object v2, v5

    .line 601
    const-string v5, "apkcapability"

    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    const-string v5, "apkpid"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v5, "apkuid"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    const-string v5, "interfacename"

    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v5, "requestsource"

    const-string v6, "platformprotect"

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    new-instance v5, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v5, v6, v0, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    move-object v3, v5

    .line 607
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleActivityStateChanged: isTop: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", pid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", actName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", pkgName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", opFlag: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", act: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 619
    monitor-exit v4
    :try_end_f7
    .catchall {:try_start_7 .. :try_end_f7} :catchall_14e

    .line 622
    invoke-direct {p0, v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 623
    return-void

    .line 595
    :cond_fb
    :try_start_fb
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleActivityStateChanged: isTop: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", pid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", actName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", pkgName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", opFlag: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    .line 598
    monitor-exit v4

    return-void

    .line 612
    :cond_145
    const-string v5, "[FastSwitch]: handleActivityStateChanged why networktype is null?"

    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 613
    monitor-exit v4

    return-void

    .line 617
    :cond_14c
    monitor-exit v4

    return-void

    .line 619
    :catchall_14e
    move-exception v5

    monitor-exit v4
    :try_end_150
    .catchall {:try_start_fb .. :try_end_150} :catchall_14e

    throw v5
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1691
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1692
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1705
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1706
    return-void
.end method

.method private static blacklist loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 1713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1714
    return-void
.end method

.method private static blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 1698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NetworkPolicyManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    return-void
.end method

.method private blacklist needReport(Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z
    .registers 14
    .param p1, "b"    # Landroid/os/Bundle;
    .param p2, "l"    # Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 801
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 802
    const/4 v1, 0x0

    if-eqz p1, :cond_e4

    if-nez p2, :cond_a

    goto/16 :goto_e4

    .line 807
    :cond_a
    :try_start_a
    const-string v2, "platformcapability"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    .line 808
    const-string v2, "platformcapability"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1b

    :cond_19
    const-string v2, ""

    .line 810
    .local v2, "c":Ljava/lang/String;
    :goto_1b
    const-string v3, "apkpid"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2a

    .line 811
    const-string v3, "apkpid"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2c

    :cond_2a
    const-string v3, ""

    .line 812
    .local v3, "apid":Ljava/lang/String;
    :goto_2c
    const-string v4, "interfacename"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3b

    .line 813
    const-string v4, "interfacename"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_3d

    :cond_3b
    const-string v4, ""

    .line 815
    .local v4, "ifname":Ljava/lang/String;
    :goto_3d
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_45

    const/4 v5, 0x0

    goto :goto_4f

    :cond_45
    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 817
    .local v5, "apids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_4f
    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v6, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 818
    .local v6, "cc":Ljava/lang/String;
    sget-object v7, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v7, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 819
    .local v7, "capid":Ljava/lang/String;
    sget-object v8, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    sget-object v9, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v9, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 821
    .local v8, "cifname":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[FastSwitch]: needReport, cap:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", ifname:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", apid:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", ccap:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", cifname:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", capid:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    .line 823
    const-string v9, "default"

    invoke-virtual {v9, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c2

    const-string v9, "wlan0"

    goto :goto_c3

    :cond_c2
    move-object v9, v8

    :goto_c3
    move-object v8, v9

    .line 825
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e2

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e2

    if-eqz v7, :cond_e2

    if-eqz v5, :cond_e2

    .line 826
    invoke-interface {v5, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e2

    .line 827
    const-string v1, "[FastSwitch]: needReport, return true"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    .line 828
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 830
    :cond_e2
    monitor-exit v0

    return v1

    .line 803
    .end local v2    # "c":Ljava/lang/String;
    .end local v3    # "apid":Ljava/lang/String;
    .end local v4    # "ifname":Ljava/lang/String;
    .end local v5    # "apids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v6    # "cc":Ljava/lang/String;
    .end local v7    # "capid":Ljava/lang/String;
    .end local v8    # "cifname":Ljava/lang/String;
    :cond_e4
    :goto_e4
    const-string v2, "[FastSwitch]: needReport, return listener is null return false"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 804
    monitor-exit v0

    return v1

    .line 831
    :catchall_eb
    move-exception v1

    monitor-exit v0
    :try_end_ed
    .catchall {:try_start_a .. :try_end_ed} :catchall_eb

    throw v1
.end method

.method private blacklist registerIFastSwitchListener()V
    .registers 4

    .line 995
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    if-nez v0, :cond_7

    .line 996
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getIFastSwitchListener()Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    .line 999
    :cond_7
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1000
    :try_start_a
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    if-eqz v1, :cond_1b

    sget-boolean v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    if-nez v1, :cond_1b

    .line 1001
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    invoke-direct {p0, v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->addFastSwitchListener(Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;)V

    .line 1002
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    goto :goto_33

    .line 1004
    :cond_1b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[FastSwitch]: registerIFastSwitchListener, sIsIFastSwitchListenerRegistered:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1007
    :goto_33
    monitor-exit v0

    .line 1008
    return-void

    .line 1007
    :catchall_35
    move-exception v1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_a .. :try_end_37} :catchall_35

    throw v1
.end method

.method private static blacklist removeAllINOSListenerFromRemoteCallbackList()V
    .registers 4

    .line 727
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 728
    .local v0, "n":I
    const/4 v1, 0x1

    if-ge v0, v1, :cond_f

    .line 729
    const-string v1, "[FastSwitch]: removeAllINOSListenerFromRemoteCallbackList, No INOSListener"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 730
    return-void

    .line 733
    :cond_f
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_11
    if-ltz v1, :cond_53

    .line 734
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: removeAllINOSListenerFromRemoteCallbackList: "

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

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 735
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 734
    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 736
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 737
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 736
    invoke-virtual {v2, v3}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 733
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    .line 740
    .end local v1    # "i":I
    :cond_53
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 741
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 742
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidUids:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 743
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 744
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 745
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 746
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 747
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 748
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 749
    return-void
.end method

.method private static blacklist resetFastSwitch()V
    .registers 7

    .line 755
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 756
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_d

    .line 757
    sput-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    .line 758
    sput-boolean v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    .line 760
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_b2

    .line 762
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 763
    :try_start_11
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 764
    .local v0, "n":I
    const/4 v4, 0x1

    if-ge v0, v4, :cond_21

    .line 765
    const-string v2, "[FastSwitch]: resetFastSwitch, No INOSListener"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 766
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_af

    return-void

    .line 770
    :cond_21
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_22
    if-ge v4, v0, :cond_9d

    .line 771
    :try_start_24
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: resetFastSwitch: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 772
    invoke-virtual {v6, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 771
    invoke-static {v5}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 773
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 774
    invoke-interface {v5, v2, v3}, Lcom/mediatek/networkpolicymanager/INOSListener;->onLinstenerStateChanged(ZLandroid/os/Bundle;)V

    .line 775
    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 776
    invoke-interface {v5}, Lcom/mediatek/networkpolicymanager/INOSListener;->onServiceDie()V
    :try_end_6a
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_6a} :catch_85
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_6a} :catch_6d
    .catchall {:try_start_24 .. :try_end_6a} :catchall_af

    .line 770
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 780
    .end local v4    # "i":I
    :catch_6d
    move-exception v2

    .line 784
    .local v2, "e":Ljava/lang/Exception;
    :try_start_6e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: resetFastSwitch listener callback fail, Exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    goto :goto_9e

    .line 778
    .end local v2    # "e":Ljava/lang/Exception;
    :catch_85
    move-exception v2

    .line 779
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: resetFastSwitch listener callback fail: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .end local v2    # "e":Landroid/os/RemoteException;
    nop

    .line 785
    :cond_9d
    nop

    .line 786
    :goto_9e
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 787
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllINOSListenerFromRemoteCallbackList()V

    .line 788
    .end local v0    # "n":I
    monitor-exit v1
    :try_end_a7
    .catchall {:try_start_6e .. :try_end_a7} :catchall_af

    .line 790
    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->stopGeneralReportListenerThread()V

    .line 791
    return-void

    .line 788
    :catchall_af
    move-exception v0

    :try_start_b0
    monitor-exit v1
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_af

    throw v0

    .line 760
    :catchall_b2
    move-exception v1

    :try_start_b3
    monitor-exit v0
    :try_end_b4
    .catchall {:try_start_b3 .. :try_end_b4} :catchall_b2

    throw v1
.end method

.method private static blacklist resetNPService()V
    .registers 4

    .line 293
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 294
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    if-eqz v1, :cond_16

    .line 295
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    invoke-interface {v1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPServiceDeath:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 296
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sNPService:Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    .line 300
    :cond_16
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->resetFastSwitch()V

    .line 302
    const-string v1, "resetNPService(): INetworkPolicyService died"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 303
    monitor-exit v0

    .line 304
    return-void

    .line 303
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw v1
.end method

.method private blacklist resetOperFlag(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 636
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 637
    .local v0, "b":Landroid/os/Bundle;
    const/4 v1, -0x1

    if-nez v0, :cond_d

    .line 639
    const-string v2, "[FastSwitch]: no bundle info for reset flag"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 640
    return v1

    .line 643
    :cond_d
    const-string v2, "requestsource"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 644
    .local v2, "source":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 646
    const-string v3, "[FastSwitch]: no source info for reset flag"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 647
    return v1

    .line 650
    :cond_1f
    const-string v3, "platform"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 651
    const-string v4, "platformprotect"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 653
    const-string v3, "[FastSwitch]: non sdk/fwservice source"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 654
    return v1

    .line 657
    :cond_35
    const/4 v4, 0x0

    .line 658
    .local v4, "unset":I
    const/4 v5, 0x0

    .line 659
    .local v5, "set":I
    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v6

    packed-switch v6, :pswitch_data_100

    .line 698
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[FastSwitch]: wrong action "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " to reset flag"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 699
    return v1

    .line 688
    :pswitch_5f
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 689
    const/16 v4, 0x1c

    .line 690
    const/16 v5, 0x20

    goto :goto_9d

    .line 693
    :cond_6a
    const-string v3, "[FastSwitch]: ignore NPM protection stop for crashed \"platform\" APK"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 694
    return v1

    .line 670
    :pswitch_70
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 671
    const/16 v4, 0x34

    .line 672
    const/16 v5, 0x8

    goto :goto_9d

    .line 674
    :cond_7b
    const/4 v4, 0x1

    .line 675
    const/4 v5, 0x2

    .line 677
    goto :goto_9d

    .line 679
    :pswitch_7e
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_89

    .line 680
    const/16 v4, 0x2c

    .line 681
    const/16 v5, 0x10

    goto :goto_9d

    .line 683
    :cond_89
    const/4 v4, 0x2

    .line 684
    const/4 v5, 0x1

    .line 686
    goto :goto_9d

    .line 661
    :pswitch_8c
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_97

    .line 663
    const v4, 0x7fffffff

    .line 664
    const/4 v5, 0x4

    goto :goto_9d

    .line 666
    :cond_97
    const-string v3, "[FastSwitch]: wrong usage, fwservice shouldn\'t start monitor"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 668
    nop

    .line 702
    :goto_9d
    const-string v3, "apkpid"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 703
    .local v3, "pid":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_f9

    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_b6

    goto :goto_f9

    .line 709
    :cond_b6
    :try_start_b6
    sget-object v6, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 710
    .local v6, "oflag":I
    not-int v7, v4

    and-int/2addr v7, v6

    or-int/2addr v7, v5

    .line 711
    .local v7, "nflag":I
    sget-object v8, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d6
    .catch Ljava/lang/NullPointerException; {:try_start_b6 .. :try_end_d6} :catch_d7

    .line 712
    return v6

    .line 713
    .end local v6    # "oflag":I
    .end local v7    # "nflag":I
    :catch_d7
    move-exception v6

    .line 714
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

    invoke-static {v7}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 715
    return v1

    .line 704
    .end local v6    # "e":Ljava/lang/NullPointerException;
    :cond_f9
    :goto_f9
    const-string v6, "[FastSwitch]: no pid info or non-sdk user to reset flag"

    invoke-static {v6}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 705
    return v1

    nop

    :pswitch_data_100
    .packed-switch 0x3
        :pswitch_8c
        :pswitch_7e
        :pswitch_70
        :pswitch_5f
    .end packed-switch
.end method

.method private blacklist unregisterIFastSwitchListener()V
    .registers 4

    .line 1015
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sFastSwitchListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1016
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    if-eqz v1, :cond_26

    .line 1017
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[FastSwitch]: unregisterIFastSwitchListener: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logd(Ljava/lang/String;)V

    .line 1018
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIFastSwitchListener:Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;

    .line 1019
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sIsIFastSwitchListenerRegistered:Z

    goto :goto_2b

    .line 1021
    :cond_26
    const-string v1, "[FastSwitch]: unregisterIFastSwitchListener, sIFastSwitchListener is null"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1023
    :goto_2b
    monitor-exit v0

    .line 1024
    return-void

    .line 1023
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_2d

    throw v1
.end method


# virtual methods
.method public blacklist addINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 11
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/INOSListener;
    .param p2, "capability"    # Ljava/lang/String;
    .param p3, "b"    # Landroid/os/Bundle;

    .line 1181
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v0

    .line 1182
    .local v0, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v0, :cond_15e

    .line 1183
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1184
    if-eqz p1, :cond_154

    .line 1185
    :try_start_b
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_4e

    .line 1186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: addINOSListener, "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " is duplicated"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_15b

    .line 1188
    :try_start_31
    invoke-interface {p1, v4, v3}, Lcom/mediatek/networkpolicymanager/INOSListener;->onLinstenerStateChanged(ZLandroid/os/Bundle;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_34} :catch_35
    .catchall {:try_start_31 .. :try_end_34} :catchall_15b

    .line 1191
    goto :goto_4c

    .line 1189
    :catch_35
    move-exception v2

    .line 1190
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_36
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: addINOSListener onLinstenerStateChanged: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1192
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_4c
    monitor-exit v1

    return-void

    .line 1195
    :cond_4e
    const-string v2, "JXNPS_FAST_SWITCH"

    invoke-virtual {p0, v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->versionSupported(Ljava/lang/String;)I

    move-result v2

    if-gtz v2, :cond_5d

    .line 1196
    const-string v2, "[FastSwitch]: addINOSListener fail, JXNPS_FAST_SWITCH is not supported"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1198
    monitor-exit v1

    return-void

    .line 1201
    :cond_5d
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    const/16 v5, 0x64

    if-lt v2, v5, :cond_86

    .line 1202
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: addINOSListener, >= 100, remove all old elements: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 1203
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1202
    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1204
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllINOSListenerFromRemoteCallbackList()V

    .line 1207
    :cond_86
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 1208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: addINOSListener, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " works on null cap"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1209
    monitor-exit v1
    :try_end_a9
    .catchall {:try_start_36 .. :try_end_a9} :catchall_15b

    return-void

    .line 1213
    :cond_aa
    :try_start_aa
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F
    :try_end_b1
    .catch Ljava/lang/NumberFormatException; {:try_start_aa .. :try_end_b1} :catch_14c
    .catchall {:try_start_aa .. :try_end_b1} :catchall_15b

    .line 1217
    nop

    .line 1219
    :try_start_b2
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1220
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidOperFlag:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1221
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1222
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, p1, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1223
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, p1, v5}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 1224
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1225
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: addINOSListener listener: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", capability: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", pid: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1226
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1225
    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V
    :try_end_123
    .catchall {:try_start_b2 .. :try_end_123} :catchall_15b

    .line 1228
    :try_start_123
    invoke-interface {p1, v4, v3}, Lcom/mediatek/networkpolicymanager/INOSListener;->onLinstenerStateChanged(ZLandroid/os/Bundle;)V
    :try_end_126
    .catch Landroid/os/RemoteException; {:try_start_123 .. :try_end_126} :catch_127
    .catchall {:try_start_123 .. :try_end_126} :catchall_15b

    .line 1231
    :goto_126
    goto :goto_13f

    .line 1229
    :catch_127
    move-exception v2

    .line 1230
    .restart local v2    # "e":Landroid/os/RemoteException;
    :try_start_128
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: addINOSListener onLinstenerStateChanged: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_126

    .line 1236
    :goto_13f
    monitor-exit v1
    :try_end_140
    .catchall {:try_start_128 .. :try_end_140} :catchall_15b

    .line 1237
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16d

    .line 1238
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->registerIFastSwitchListener()V

    goto :goto_16d

    .line 1214
    :catch_14c
    move-exception v2

    .line 1215
    .local v2, "e":Ljava/lang/NumberFormatException;
    :try_start_14d
    const-string v3, "[FastSwitch]: addINOSListener fail capability:capability"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1216
    monitor-exit v1

    return-void

    .line 1233
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_154
    const-string v2, "[FastSwitch]: addINOSListener, listener is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1234
    monitor-exit v1

    return-void

    .line 1236
    :catchall_15b
    move-exception v2

    monitor-exit v1
    :try_end_15d
    .catchall {:try_start_14d .. :try_end_15d} :catchall_15b

    throw v2

    .line 1241
    :cond_15e
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1243
    :try_start_161
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllINOSListenerFromRemoteCallbackList()V

    .line 1244
    monitor-exit v1
    :try_end_165
    .catchall {:try_start_161 .. :try_end_165} :catchall_16e

    .line 1245
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->unregisterIFastSwitchListener()V

    .line 1246
    const-string v1, "[FastSwitch]: addINOSListener, INetworkPolicyService is not existed."

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1248
    :cond_16d
    :goto_16d
    return-void

    .line 1244
    :catchall_16e
    move-exception v2

    :try_start_16f
    monitor-exit v1
    :try_end_170
    .catchall {:try_start_16f .. :try_end_170} :catchall_16e

    throw v2
.end method

.method public blacklist addLinkInfoToBooster(ILjava/lang/String;Ljava/lang/String;III)Z
    .registers 16
    .param p1, "level"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I

    .line 479
    new-instance v8, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v2, 0x4

    move-object v0, v8

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IILjava/lang/String;Ljava/lang/String;III)V

    .line 481
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist addUidToBooster(II)Z
    .registers 5
    .param p1, "level"    # I
    .param p2, "uid"    # I

    .line 436
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(III)V

    .line 437
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteAllFromBooster(I)Z
    .registers 4
    .param p1, "level"    # I

    .line 523
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v1, 0x7

    invoke-direct {v0, p1, v1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II)V

    .line 524
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteAllLinkInfoFromBooster(I)Z
    .registers 4
    .param p1, "level"    # I

    .line 511
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v1, 0x6

    invoke-direct {v0, p1, v1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II)V

    .line 512
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteAllUidsFromBooster(I)Z
    .registers 4
    .param p1, "level"    # I

    .line 461
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II)V

    .line 462
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteLinkInfoFromBooster(ILjava/lang/String;Ljava/lang/String;III)Z
    .registers 16
    .param p1, "level"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I

    .line 498
    new-instance v8, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v2, 0x5

    move-object v0, v8

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IILjava/lang/String;Ljava/lang/String;III)V

    .line 500
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteUidFromBooster(II)Z
    .registers 5
    .param p1, "level"    # I
    .param p2, "uid"    # I

    .line 449
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(III)V

    .line 450
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist doBoosterExtOperation(I[Ljava/lang/String;[I)Z
    .registers 6
    .param p1, "level"    # I
    .param p2, "cmd"    # [Ljava/lang/String;
    .param p3, "val"    # [I

    .line 543
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/16 v1, 0x8

    invoke-direct {v0, p1, v1, p2, p3}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II[Ljava/lang/String;[I)V

    .line 544
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1
.end method

.method public blacklist getCfgParm(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1660
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x14

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1662
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist getFullLinkQuality(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1620
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x11

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1622
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist getLocalLinkQuality(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1606
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x10

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1608
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist getMonitorSensitivity(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1504
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x9

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1505
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist getMonitorState(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1477
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x7

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1479
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist getNOSServerCapability(Landroid/os/Bundle;)Ljava/lang/String;
    .registers 8
    .param p1, "b"    # Landroid/os/Bundle;

    .line 1081
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x1

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1085
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    const-string v1, "JXNPS_FAST_SWITCH"

    invoke-virtual {p0, v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->versionSupported(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_17

    .line 1086
    const-string v1, "[FastSwitch]: getNOSServerCapability fail, JXNPS_FAST_SWITCH is not supported"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1088
    return-object v2

    .line 1091
    :cond_17
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 1092
    .local v1, "capability":I
    if-gtz v1, :cond_23

    .line 1094
    const-string v3, "[FastSwitch]: getNOSServerCapability fail"

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1095
    return-object v2

    .line 1097
    :cond_23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0xff00

    and-int/2addr v3, v1

    shr-int/lit8 v3, v3, 0x8

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    and-int/lit16 v4, v1, 0xff

    .line 1098
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1099
    .local v2, "cap":Ljava/lang/String;
    const/high16 v4, 0x7fff0000

    and-int/2addr v4, v1

    if-lez v4, :cond_7d

    .line 1100
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/high16 v5, 0x7f000000

    and-int/2addr v5, v1

    shr-int/lit8 v5, v5, 0x18

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    and-int/lit16 v4, v1, 0xff

    .line 1101
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1103
    :cond_7d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: getNOSServerCapability, ret = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", cap = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    .line 1104
    invoke-direct {p0, v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->calculatePlatformCapability(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1105
    return-object v2
.end method

.method public blacklist getSignalStrength(ILandroid/os/Bundle;)I
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1634
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x12

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1635
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    return v1
.end method

.method public blacklist isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 10
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "feature"    # Ljava/lang/String;

    .line 395
    const/4 v0, 0x0

    if-nez p1, :cond_9

    .line 396
    const-string v1, "[NOSManager]: isFeatureEnabled, context is null, cannot check permission"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 397
    return v0

    .line 399
    :cond_9
    const-string v1, "com.mediatek.permission.SWITCH_NOS_FEATURE"

    const-string v2, "Permission denied for isFeatureEnabled"

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    const-string v1, "JXNPS_FAST_SWITCH"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2c

    .line 404
    const/4 v1, -0x1

    .line 405
    .local v1, "ret":I
    new-instance v4, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v5, 0x4

    const/16 v6, 0x15

    invoke-direct {v4, v5, v6, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    move-object v3, v4

    .line 407
    .local v3, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 408
    if-nez v1, :cond_2b

    move v0, v2

    :cond_2b
    return v0

    .line 409
    .end local v1    # "ret":I
    .end local v3    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_2c
    const-string v1, "JXNPS_APK_BOOSTER"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 416
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    const/16 v1, 0x9

    invoke-direct {v0, v2, v1, v3, v3}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II[Ljava/lang/String;[I)V

    .line 418
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1

    .line 420
    .end local v0    # "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    :cond_40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NOS doesn\'t include feature: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", false directly for query."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 421
    return v0
.end method

.method public blacklist onActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "isTop"    # Z
    .param p2, "pid"    # I
    .param p3, "uid"    # I
    .param p4, "actName"    # Ljava/lang/String;
    .param p5, "pkgName"    # Ljava/lang/String;

    .line 212
    invoke-direct/range {p0 .. p5}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->handleActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V

    .line 215
    return-void
.end method

.method public blacklist pauseMonitor(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1439
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x4

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1441
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1442
    return-void
.end method

.method public blacklist removeAllLinkInfoFromMonitor(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1592
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0xf

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1594
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1595
    return-void
.end method

.method public blacklist removeAllUidsFromMonitor(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1543
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0xc

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1545
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1546
    return-void
.end method

.method public blacklist removeINOSListener(Lcom/mediatek/networkpolicymanager/INOSListener;)V
    .registers 7
    .param p1, "listener"    # Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 1262
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v0

    .line 1263
    .local v0, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    if-eqz v0, :cond_9b

    .line 1264
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1265
    if-eqz p1, :cond_91

    .line 1266
    :try_start_b
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 1267
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[FastSwitch]: removeINOSListener, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not existed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1268
    monitor-exit v1

    return-void

    .line 1270
    :cond_31
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1271
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerHashSet:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 1272
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidUids:Landroid/util/ArrayMap;

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1273
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1274
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidVersions:Landroid/util/ArrayMap;

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1275
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    sget-object v3, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1276
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerVersions:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1277
    sget-object v2, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sListenerPids:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_71
    .catchall {:try_start_b .. :try_end_71} :catchall_98

    .line 1279
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_73
    invoke-interface {p1, v2, v3}, Lcom/mediatek/networkpolicymanager/INOSListener;->onLinstenerStateChanged(ZLandroid/os/Bundle;)V
    :try_end_76
    .catch Landroid/os/RemoteException; {:try_start_73 .. :try_end_76} :catch_77
    .catchall {:try_start_73 .. :try_end_76} :catchall_98

    .line 1282
    :goto_76
    goto :goto_8f

    .line 1280
    :catch_77
    move-exception v2

    .line 1281
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_78
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[FastSwitch]: removeINOSListener onLinstenerStateChanged: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_76

    .line 1287
    :goto_8f
    monitor-exit v1

    goto :goto_aa

    .line 1284
    :cond_91
    const-string v2, "[FastSwitch]: removeINOSListener, listener is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1285
    monitor-exit v1

    return-void

    .line 1287
    :catchall_98
    move-exception v2

    monitor-exit v1
    :try_end_9a
    .catchall {:try_start_78 .. :try_end_9a} :catchall_98

    throw v2

    .line 1290
    :cond_9b
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1292
    :try_start_9e
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->removeAllINOSListenerFromRemoteCallbackList()V

    .line 1293
    monitor-exit v1
    :try_end_a2
    .catchall {:try_start_9e .. :try_end_a2} :catchall_ab

    .line 1294
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->unregisterIFastSwitchListener()V

    .line 1295
    const-string v1, "[FastSwitch]: removeINOSListener, INetworkPolicyService is not existed."

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 1297
    :goto_aa
    return-void

    .line 1293
    :catchall_ab
    move-exception v2

    :try_start_ac
    monitor-exit v1
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ab

    throw v2
.end method

.method public blacklist removeLinkInfoFromMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V
    .registers 18
    .param p1, "networkType"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I
    .param p7, "b"    # Landroid/os/Bundle;

    .line 1580
    new-instance v9, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v2, 0xe

    move-object v0, v9

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V

    .line 1582
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v1, p0

    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1583
    return-void
.end method

.method public blacklist removeUidFromMonitor(IILandroid/os/Bundle;)V
    .registers 6
    .param p1, "networkType"    # I
    .param p2, "uid"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 1531
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0xb

    invoke-direct {v0, p1, v1, p2, p3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 1533
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1534
    return-void
.end method

.method public blacklist resumeMonitor(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1451
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x5

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1453
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1454
    return-void
.end method

.method public blacklist setCfgParm(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1646
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x14

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1648
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1649
    return-void
.end method

.method public blacklist setFeatureEnabled(Landroid/content/Context;Ljava/lang/String;Z)Z
    .registers 11
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "enabled"    # Z

    .line 350
    const/4 v0, 0x0

    if-nez p1, :cond_9

    .line 351
    const-string v1, "[NOSManager]: setFeatureEnabled, context is null, cannot check permission"

    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 352
    return v0

    .line 354
    :cond_9
    const-string v1, "com.mediatek.permission.SWITCH_NOS_FEATURE"

    const-string v2, "Permission denied for setFeatureEnabled"

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    const-string v1, "JXNPS_FAST_SWITCH"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3b

    .line 359
    const/4 v1, -0x1

    .line 360
    .local v1, "ret":I
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 361
    .local v3, "b":Landroid/os/Bundle;
    if-eqz p3, :cond_24

    const-string v4, "1"

    goto :goto_26

    :cond_24
    const-string v4, "-1"

    :goto_26
    const-string v5, "featurecontroller"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    new-instance v4, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v5, 0x4

    const/16 v6, 0x15

    invoke-direct {v4, v5, v6, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 364
    .local v4, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v4}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfoWithIntResult(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)I

    move-result v1

    .line 365
    if-nez v1, :cond_3a

    move v0, v2

    :cond_3a
    return v0

    .line 366
    .end local v1    # "ret":I
    .end local v3    # "b":Landroid/os/Bundle;
    .end local v4    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_3b
    const-string v1, "JXNPS_APK_BOOSTER"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 373
    new-instance v1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 375
    new-array v3, v2, [I

    if-eqz p3, :cond_4c

    aput v2, v3, v0

    goto :goto_4f

    :cond_4c
    const/4 v4, -0x1

    aput v4, v3, v0

    :goto_4f
    const/16 v0, 0x9

    const/4 v4, 0x0

    invoke-direct {v1, v2, v0, v4, v3}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(II[Ljava/lang/String;[I)V

    move-object v0, v1

    .line 376
    .local v0, "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configBoosterInfo(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)Z

    move-result v1

    return v1

    .line 378
    .end local v0    # "info":Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
    :cond_5b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NOS doesn\'t include feature: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 379
    if-eqz p3, :cond_6f

    const-string v2, ", enable"

    goto :goto_71

    :cond_6f
    const-string v2, ", disable"

    :goto_71
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " it fail."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 378
    invoke-static {v1}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 380
    return v0
.end method

.method public blacklist setLinkInfoForMonitor(ILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V
    .registers 18
    .param p1, "networkType"    # I
    .param p2, "srcIp"    # Ljava/lang/String;
    .param p3, "dstIp"    # Ljava/lang/String;
    .param p4, "srcPort"    # I
    .param p5, "dstPort"    # I
    .param p6, "proto"    # I
    .param p7, "b"    # Landroid/os/Bundle;

    .line 1562
    new-instance v9, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v2, 0xd

    move-object v0, v9

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V

    .line 1564
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v1, p0

    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1565
    return-void
.end method

.method public blacklist setMonitorSensitivity(IILandroid/os/Bundle;)V
    .registers 6
    .param p1, "networkType"    # I
    .param p2, "sensitivity"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 1490
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0x8

    invoke-direct {v0, p1, v1, p2, p3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 1492
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1493
    return-void
.end method

.method public blacklist setUidForMonitor(IILandroid/os/Bundle;)V
    .registers 6
    .param p1, "networkType"    # I
    .param p2, "uid"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 1518
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/16 v1, 0xa

    invoke-direct {v0, p1, v1, p2, p3}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 1520
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1521
    return-void
.end method

.method public blacklist startMonitor(ILandroid/os/Bundle;)V
    .registers 8
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1419
    sget-object v0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sINOSListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1420
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidUids:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1421
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidNetTypes:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1422
    sget-object v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->sPidIfNames:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1423
    if-nez p2, :cond_38

    .line 1424
    const-string v3, "default"

    goto :goto_40

    .line 1425
    :cond_38
    const-string v3, "interfacename"

    const-string v4, "default"

    invoke-virtual {p2, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1422
    :goto_40
    invoke-virtual {v1, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1426
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_4e

    .line 1427
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1429
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1430
    return-void

    .line 1426
    .end local v0    # "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :catchall_4e
    move-exception v1

    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw v1
.end method

.method public blacklist stopMonitor(ILandroid/os/Bundle;)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1463
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    const/4 v1, 0x6

    invoke-direct {v0, p1, v1, p2}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 1465
    .local v0, "info":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->configFastSwitchInfo(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    .line 1466
    return-void
.end method

.method public blacklist versionSupported(Ljava/lang/String;)I
    .registers 8
    .param p1, "feature"    # Ljava/lang/String;

    .line 316
    const/4 v0, 0x0

    .line 317
    .local v0, "versionSupported":I
    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getINetworkPolicyService()Lcom/mediatek/networkpolicymanager/INetworkPolicyService;

    move-result-object v1

    .line 319
    .local v1, "service":Lcom/mediatek/networkpolicymanager/INetworkPolicyService;
    const-string v2, " is unsupported"

    if-eqz v1, :cond_58

    .line 321
    :try_start_9
    invoke-interface {v1, p1}, Lcom/mediatek/networkpolicymanager/INetworkPolicyService;->versionSupported(Ljava/lang/String;)I

    move-result v3
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_d} :catch_f

    move v0, v3

    .line 324
    goto :goto_26

    .line 322
    :catch_f
    move-exception v3

    .line 323
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "versionSupported fail: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 326
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_26
    if-lez v0, :cond_43

    .line 327
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is supported and version is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->logi(Ljava/lang/String;)V

    goto :goto_72

    .line 329
    :cond_43
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    goto :goto_72

    .line 332
    :cond_58
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "INetworkPolicyService is not supported, so "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->loge(Ljava/lang/String;)V

    .line 334
    :goto_72
    return v0
.end method
