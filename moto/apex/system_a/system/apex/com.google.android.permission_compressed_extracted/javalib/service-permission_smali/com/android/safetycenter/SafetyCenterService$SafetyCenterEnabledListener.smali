.class final Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;
.super Ljava/lang/Object;
.source "SafetyCenterService.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SafetyCenterEnabledListener"
.end annotation


# instance fields
.field private mSafetyCenterEnabled:Z

.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method static bridge synthetic -$$Nest$msetInitialStateLocked(Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->setInitialStateLocked()V

    return-void
.end method

.method private constructor <init>(Lcom/android/safetycenter/SafetyCenterService;)V
    .registers 2

    .line 889
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;-><init>(Lcom/android/safetycenter/SafetyCenterService;)V

    return-void
.end method

.method private onApiDisabledLocked()V
    .registers 2

    .line 955
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mclearDataLocked(Lcom/android/safetycenter/SafetyCenterService;)V

    .line 956
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterListeners;->clear()V

    .line 957
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterBroadcastDispatcher(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendEnabledChanged()V

    return-void
.end method

.method private onApiEnabledLocked()V
    .registers 3

    .line 942
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationChannels(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    move-result-object v0

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsForAllUsers(Landroid/content/Context;)V

    .line 943
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterBroadcastDispatcher(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendEnabledChanged()V

    return-void
.end method

.method private onApiInitEnabledLocked()V
    .registers 2

    .line 937
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationChannels(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsForAllUsers(Landroid/content/Context;)V

    return-void
.end method

.method private onSafetyCenterEnabledChangedLocked(Z)V
    .registers 2

    if-eqz p1, :cond_6

    .line 926
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->onApiEnabledLocked()V

    goto :goto_9

    .line 928
    :cond_6
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->onApiDisabledLocked()V

    .line 931
    :goto_9
    iput-boolean p1, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->mSafetyCenterEnabled:Z

    if-eqz p1, :cond_10

    .line 932
    const-string p0, "enabled"

    goto :goto_12

    :cond_10
    const-string p0, "disabled"

    :goto_12
    const-string p1, "Safety Center is now "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterService"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setInitialStateLocked()V
    .registers 2

    .line 916
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->mSafetyCenterEnabled:Z

    if-eqz v0, :cond_b

    .line 918
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->onApiInitEnabledLocked()V

    .line 920
    :cond_b
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->mSafetyCenterEnabled:Z

    if-eqz p0, :cond_12

    const-string p0, "enabled"

    goto :goto_14

    :cond_12
    const-string p0, "disabled"

    :goto_14
    const-string v0, "Safety Center is "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterService"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 5

    .line 896
    const-string v0, "Safety Center is already "

    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v1

    const-string v2, "safety_center_is_enabled"

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    .line 899
    :cond_f
    const-string v1, "safety_center_is_enabled"

    .line 900
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 901
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 902
    :try_start_20
    iget-boolean v2, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->mSafetyCenterEnabled:Z

    if-ne v2, p1, :cond_47

    .line 903
    const-string p1, "SafetyCenterService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 906
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->mSafetyCenterEnabled:Z

    if-eqz p0, :cond_34

    const-string p0, "enabled"

    goto :goto_36

    :catchall_32
    move-exception p0

    goto :goto_4c

    :cond_34
    const-string p0, "disabled"

    :goto_36
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", ignoring change"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 903
    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    monitor-exit v1

    return-void

    .line 910
    :cond_47
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService$SafetyCenterEnabledListener;->onSafetyCenterEnabledChangedLocked(Z)V

    .line 911
    monitor-exit v1

    return-void

    :goto_4c
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_20 .. :try_end_4d} :catchall_32

    throw p0
.end method
