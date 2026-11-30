.class Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "VirtualizationSystemService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/system/virtualmachine/VirtualizationSystemService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Receiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;


# direct methods
.method public static synthetic $r8$lambda$IZPX_NzRjka4fKomh7XMFpsptJs(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->lambda$onUserRemoved$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$bWofTiVNKhu3N4jWCreoScSqCDA(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->lambda$onPackageRemoved$1(I)V

    return-void
.end method

.method private constructor <init>(Lcom/android/system/virtualmachine/VirtualizationSystemService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/system/virtualmachine/VirtualizationSystemService;Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;-><init>(Lcom/android/system/virtualmachine/VirtualizationSystemService;)V

    return-void
.end method

.method private synthetic lambda$onPackageRemoved$1(I)V
    .registers 3
    .param p1, "uid"    # I

    .line 135
    iget-object v0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-static {v0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->-$$Nest$mnotifyAppRemoved(Lcom/android/system/virtualmachine/VirtualizationSystemService;I)V

    return-void
.end method

.method private synthetic lambda$onUserRemoved$0(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 123
    iget-object v0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-static {v0, p1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->-$$Nest$mnotifyUserRemoved(Lcom/android/system/virtualmachine/VirtualizationSystemService;I)V

    return-void
.end method

.method private onPackageRemoved(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 128
    const-string v0, "android.intent.extra.REPLACING"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 129
    const-string v0, "android.intent.extra.DATA_REMOVED"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_2a

    .line 133
    :cond_12
    const-string v0, "android.intent.extra.UID"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 134
    .local v0, "uid":I
    if-eq v0, v1, :cond_29

    .line 135
    iget-object v1, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-static {v1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->-$$Nest$fgetmHandler(Lcom/android/system/virtualmachine/VirtualizationSystemService;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda1;-><init>(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    :cond_29
    return-void

    .line 131
    .end local v0    # "uid":I
    :cond_2a
    :goto_2a
    return-void
.end method

.method private onUserRemoved(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 121
    const-string v0, "android.intent.extra.user_handle"

    const/16 v1, -0x2710

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 122
    .local v0, "userId":I
    if-eq v0, v1, :cond_18

    .line 123
    iget-object v1, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-static {v1}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->-$$Nest$fgetmHandler(Lcom/android/system/virtualmachine/VirtualizationSystemService;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver$$ExternalSyntheticLambda0;-><init>(Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    :cond_18
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 107
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_4c

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_21

    :sswitch_16
    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    goto :goto_21

    :goto_20
    const/4 v0, -0x1

    :goto_21
    packed-switch v0, :pswitch_data_56

    .line 115
    invoke-static {}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "received unexpected intent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    .line 112
    :pswitch_43
    invoke-direct {p0, p2}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->onPackageRemoved(Landroid/content/Intent;)V

    .line 113
    goto :goto_4b

    .line 109
    :pswitch_47
    invoke-direct {p0, p2}, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->onUserRemoved(Landroid/content/Intent;)V

    .line 110
    nop

    .line 118
    :goto_4b
    return-void

    :sswitch_data_4c
    .sparse-switch
        -0x7ad942ef -> :sswitch_16
        0x1f50b9c2 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_47
        :pswitch_43
    .end packed-switch
.end method

.method public registerForBroadcasts()V
    .registers 4

    .line 96
    iget-object v0, p0, Lcom/android/system/virtualmachine/VirtualizationSystemService$Receiver;->this$0:Lcom/android/system/virtualmachine/VirtualizationSystemService;

    invoke-virtual {v0}, Lcom/android/system/virtualmachine/VirtualizationSystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 98
    .local v0, "allUsers":Landroid/content/Context;
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.USER_REMOVED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 100
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 101
    .local v1, "packageFilter":Landroid/content/IntentFilter;
    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 103
    return-void
.end method
