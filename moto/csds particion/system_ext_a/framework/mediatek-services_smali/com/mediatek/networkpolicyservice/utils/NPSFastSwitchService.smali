.class public Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;
.super Ljava/lang/Object;
.source "NPSFastSwitchService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NPSFastSwitchService"

.field private static sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

.field private static volatile sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

.field private static final sNFSServiceDeath:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;

.field private static final sNFSServiceLock:Ljava/lang/Object;

.field private static final sNPSFastSwitchServiceListenerLock:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$smresetFastSwitchService()V
    .registers 0

    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->resetFastSwitchService()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 52
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNPSFastSwitchServiceListenerLock:Ljava/lang/Object;

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    .line 55
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceLock:Ljava/lang/Object;

    .line 57
    new-instance v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;

    invoke-direct {v1, v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;-><init>(Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient-IA;)V

    sput-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceDeath:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;

    .line 59
    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addFastSwitchListener(Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;)Z
    .registers 7
    .param p0, "listener"    # Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;

    .line 157
    const/4 v0, 0x0

    .line 158
    .local v0, "ret":Z
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNPSFastSwitchServiceListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 160
    :try_start_4
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v2

    .line 161
    .local v2, "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    if-eqz v2, :cond_2f

    .line 162
    invoke-interface {v2, p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->addFastSwitchListener(Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;)V

    .line 163
    invoke-interface {v2}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    sget-object v4, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceDeath:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 164
    const/4 v0, 0x1

    .line 165
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "aidl: fastswich listener: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->logi(Ljava/lang/String;)V

    goto :goto_34

    .line 167
    :cond_2f
    const-string v3, "aidl: addFastSwitchListener fastswitchAidl is null"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_34} :catch_5c
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_34} :catch_37
    .catchall {:try_start_4 .. :try_end_34} :catchall_35

    .line 175
    .end local v2    # "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    :goto_34
    goto :goto_75

    .line 176
    :catchall_35
    move-exception v2

    goto :goto_77

    .line 172
    :catch_37
    move-exception v2

    .line 173
    .local v2, "e":Landroid/os/ServiceSpecificException;
    const/4 v0, 0x0

    .line 174
    :try_start_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addFastSwitchListener exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", errno: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    goto :goto_75

    .line 169
    .end local v2    # "e":Landroid/os/ServiceSpecificException;
    :catch_5c
    move-exception v2

    .line 170
    .local v2, "e":Landroid/os/RemoteException;
    const/4 v0, 0x0

    .line 171
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addFastSwitchListener exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_34

    .line 176
    :goto_75
    monitor-exit v1

    .line 177
    return v0

    .line 176
    :goto_77
    monitor-exit v1
    :try_end_78
    .catchall {:try_start_39 .. :try_end_78} :catchall_35

    throw v2
.end method

.method public static addNativeFastSwitchServiceMonitor(Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;)V
    .registers 3
    .param p0, "m"    # Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    .line 134
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 135
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    if-nez v1, :cond_a

    .line 136
    sput-object p0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    goto :goto_f

    .line 138
    :cond_a
    const-string v1, "too many addNativeFastSwitchServiceMonitor"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 140
    :goto_f
    monitor-exit v0

    .line 141
    return-void

    .line 140
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V
    .registers 5
    .param p0, "info"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 189
    const-string v0, "configFastSwitchInfo exception: "

    :try_start_2
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v1

    .line 190
    .local v1, "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    if-eqz v1, :cond_30

    .line 191
    invoke-interface {v1, p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "aidl: configFastSwitchInfo, act: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", network type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->logi(Ljava/lang/String;)V

    goto :goto_6d

    .line 195
    :cond_30
    const-string v2, "aidl: configFastSwitchInfo fastswitchAidl is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_35} :catch_58
    .catch Landroid/os/ServiceSpecificException; {:try_start_2 .. :try_end_35} :catch_36

    goto :goto_6d

    .line 199
    .end local v1    # "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    :catch_36
    move-exception v1

    .line 200
    .local v1, "e":Landroid/os/ServiceSpecificException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", errno: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    goto :goto_6e

    .line 197
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    :catch_58
    move-exception v1

    .line 198
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 201
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_6d
    nop

    .line 202
    :goto_6e
    return-void
.end method

.method public static configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I
    .registers 6
    .param p0, "info"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 214
    const-string v0, "configFastSwitchInfoWithIntResult exception: "

    const/4 v1, 0x0

    .line 216
    .local v1, "ret":I
    :try_start_3
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v2

    .line 217
    .local v2, "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    if-eqz v2, :cond_3d

    .line 218
    invoke-interface {v2, p0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I

    move-result v3

    move v1, v3

    .line 219
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "aidl: configFastSwitchInfoWithIntResult, act: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", network type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", ret: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->logi(Ljava/lang/String;)V

    goto :goto_84

    .line 222
    :cond_3d
    const-string v3, "aidl: configFastSwitchInfoWithIntResult fastswitchAidl is null"

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_42} :catch_6f
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_42} :catch_43

    goto :goto_84

    .line 226
    .end local v2    # "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    :catch_43
    move-exception v2

    .line 227
    .local v2, "e":Landroid/os/ServiceSpecificException;
    iget v3, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    if-lez v3, :cond_4c

    iget v3, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    neg-int v3, v3

    goto :goto_4e

    :cond_4c
    iget v3, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    :goto_4e
    move v1, v3

    .line 228
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", errno: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    neg-int v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    goto :goto_85

    .line 224
    .end local v2    # "e":Landroid/os/ServiceSpecificException;
    :catch_6f
    move-exception v2

    .line 225
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 229
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_84
    nop

    .line 230
    :goto_85
    return v1
.end method

.method private static getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    .registers 3

    .line 108
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    if-nez v0, :cond_51

    .line 109
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 110
    :try_start_7
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    if-nez v1, :cond_4c

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/default"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 115
    invoke-static {v1}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 114
    invoke-static {v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v1

    sput-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    .line 117
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    if-nez v1, :cond_4c

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "aidl: getFastSwitchAidlInstance, get "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "aidl service failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 122
    :cond_4c
    monitor-exit v0

    goto :goto_51

    :catchall_4e
    move-exception v1

    monitor-exit v0
    :try_end_50
    .catchall {:try_start_7 .. :try_end_50} :catchall_4e

    throw v1

    .line 124
    :cond_51
    :goto_51
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    return-object v0
.end method

.method public static getInterfaceHash()Ljava/lang/String;
    .registers 4

    .line 268
    const/4 v0, 0x0

    .line 270
    .local v0, "h":Ljava/lang/String;
    :try_start_1
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v1

    .line 271
    .local v1, "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    if-eqz v1, :cond_23

    .line 272
    invoke-interface {v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->getInterfaceHash()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 273
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "aidl: getInterfaceHash, h: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->logi(Ljava/lang/String;)V

    goto :goto_28

    .line 275
    :cond_23
    const-string v2, "aidl: getInterfaceHash fastswitchAidl is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_28} :catch_29

    .line 279
    .end local v1    # "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    :goto_28
    goto :goto_40

    .line 277
    :catch_29
    move-exception v1

    .line 278
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get nativefastswich service(hash) exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 280
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_40
    return-object v0
.end method

.method public static getInterfaceVersion()I
    .registers 4

    .line 241
    const/4 v0, 0x0

    .line 243
    .local v0, "ver":I
    :try_start_1
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getFastSwitchAidlInstance()Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    move-result-object v1

    .line 244
    .local v1, "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    if-eqz v1, :cond_3d

    .line 245
    invoke-interface {v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->getInterfaceVersion()I

    move-result v2
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_b} :catch_43

    move v0, v2

    .line 246
    const-string v2, "aidl: getInterfaceVersion, ver: "

    if-lez v0, :cond_28

    .line 247
    :try_start_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->logi(Ljava/lang/String;)V

    .line 248
    const/high16 v2, 0x10000

    add-int/2addr v2, v0

    return v2

    .line 250
    :cond_28
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    goto :goto_42

    .line 253
    :cond_3d
    const-string v2, "aidl: getInterfaceVersion fastswitchAidl is null"

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_42} :catch_43

    .line 257
    .end local v1    # "fastswitchAidl":Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
    :goto_42
    goto :goto_5a

    .line 255
    :catch_43
    move-exception v1

    .line 256
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get nativefastswich service(ver) exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 258
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_5a
    const/4 v1, 0x0

    return v1
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 294
    const/4 v0, 0x3

    .line 301
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitchService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitchService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitchService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->getMethodName(Z)Ljava/lang/String;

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

    const-string v1, "NPSFastSwitchService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void
.end method

.method private static resetFastSwitchService()V
    .registers 5

    .line 67
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 70
    :try_start_3
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    .line 71
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    invoke-interface {v1}, Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;->onNativeFastSwitchServiceDied()V

    .line 72
    sput-object v2, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sMonitor:Lcom/mediatek/networkpolicyservice/utils/INPSFastSwitchServiceMonitor;

    .line 74
    :cond_f
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    if-eqz v1, :cond_21

    .line 75
    sget-object v1, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    invoke-interface {v1}, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    sget-object v3, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFSServiceDeath:Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 76
    sput-object v2, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->sNFS:Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;

    .line 79
    :cond_21
    const-string v1, "resetFastSwitchService(): NativeFastSwitchService died"

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->loge(Ljava/lang/String;)V

    .line 80
    monitor-exit v0

    .line 81
    return-void

    .line 80
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_28

    throw v1
.end method
