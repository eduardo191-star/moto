.class final Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SafetyCenterService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LocaleBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method private constructor <init>(Lcom/android/safetycenter/SafetyCenterService;)V
    .registers 2

    .line 1064
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/SafetyCenterService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;-><init>(Lcom/android/safetycenter/SafetyCenterService;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 1080
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result p1

    if-nez p1, :cond_1a

    .line 1081
    const-string p0, "SafetyCenterLocaleBroad"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Safety Center is disabled, ignoring intent: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1085
    :cond_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 1086
    const-string p2, "android.intent.action.LOCALE_CHANGED"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3a

    .line 1087
    const-string p0, "SafetyCenterLocaleBroad"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Received unexpected action: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1091
    :cond_3a
    const-string p1, "SafetyCenterLocaleBroad"

    const-string p2, "Locale changed broadcast received"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1093
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p1

    .line 1094
    iget-object p2, p0, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object p2

    monitor-enter p2

    .line 1095
    :try_start_4c
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    const/16 v1, 0x190

    invoke-static {v0, v1, p1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$mstartRefreshingSafetySourcesLocked(Lcom/android/safetycenter/SafetyCenterService;II)V

    .line 1096
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmNotificationChannels(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$LocaleBroadcastReceiver;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsForUser(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 1097
    monitor-exit p2

    return-void

    :catchall_68
    move-exception p0

    monitor-exit p2
    :try_end_6a
    .catchall {:try_start_4c .. :try_end_6a} :catchall_68

    throw p0
.end method

.method register(Landroid/content/Context;)V
    .registers 4

    .line 1069
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1070
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1071
    invoke-virtual {p1, p0, v0, v1, v1}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method
