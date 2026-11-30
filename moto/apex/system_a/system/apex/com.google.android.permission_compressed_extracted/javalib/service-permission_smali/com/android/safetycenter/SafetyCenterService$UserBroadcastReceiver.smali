.class final Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SafetyCenterService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "UserBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method private constructor <init>(Lcom/android/safetycenter/SafetyCenterService;)V
    .registers 2

    .line 1105
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;-><init>(Lcom/android/safetycenter/SafetyCenterService;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 1137
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1138
    const-string p0, "SafetyCenterUserBroadca"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Safety Center is disabled, ignoring intent: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1142
    :cond_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_28

    .line 1144
    const-string p0, "SafetyCenterUserBroadca"

    const-string p1, "Received broadcast with null action"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1148
    :cond_28
    const-string v1, "android.intent.extra.USER"

    const-class v2, Landroid/os/UserHandle;

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/UserHandle;

    if-nez p2, :cond_4d

    .line 1150
    const-string p0, "SafetyCenterUserBroadca"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Received action: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", but missing user extra"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1154
    :cond_4d
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 1155
    const-string v2, "SafetyCenterUserBroadca"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Received action: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", for user id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1157
    invoke-static {v0, v1, p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$smisUserIdValidForAction(Ljava/lang/String;ILandroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_73

    return-void

    .line 1161
    :cond_73
    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$smisUserOrProfileRemoved(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7f

    .line 1162
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0, v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mremoveUserAndData(Lcom/android/safetycenter/SafetyCenterService;I)V

    return-void

    .line 1166
    :cond_7f
    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$smisProfileUnavailable(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 1167
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p0, v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mremoveUser(Lcom/android/safetycenter/SafetyCenterService;I)V

    return-void

    .line 1171
    :cond_8b
    const-string p1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a6

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$smisProfileAddedOrAvailable(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9a

    goto :goto_a6

    .line 1178
    :cond_9a
    const-string p0, "SafetyCenterUserBroadca"

    const-string p1, "Received unexpected broadcast with action: "

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1172
    :cond_a6
    :goto_a6
    iget-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object p1

    monitor-enter p1

    .line 1173
    :try_start_ad
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    const/16 v2, 0x258

    invoke-static {v0, v2, v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;II)V

    .line 1174
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationChannels(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$UserBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsForUser(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 1175
    monitor-exit p1

    return-void

    :catchall_c5
    move-exception p0

    monitor-exit p1
    :try_end_c7
    .catchall {:try_start_ad .. :try_end_c7} :catchall_c5

    throw p0
.end method

.method register(Landroid/content/Context;)V
    .registers 4

    .line 1110
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1111
    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1112
    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1113
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 1116
    const-string v1, "android.intent.action.PROFILE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1117
    const-string v1, "android.intent.action.PROFILE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1118
    const-string v1, "android.intent.action.PROFILE_AVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1119
    const-string v1, "android.intent.action.PROFILE_UNAVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    goto :goto_3e

    .line 1123
    :cond_2a
    const-string v1, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1124
    const-string v1, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1125
    const-string v1, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1126
    const-string v1, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :goto_3e
    const/4 v1, 0x0

    .line 1128
    invoke-virtual {p1, p0, v0, v1, v1}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method
