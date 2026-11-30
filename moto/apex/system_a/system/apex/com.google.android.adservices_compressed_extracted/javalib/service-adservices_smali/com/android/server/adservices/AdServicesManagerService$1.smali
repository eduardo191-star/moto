.class Lcom/android/server/adservices/AdServicesManagerService$1;
.super Landroid/content/BroadcastReceiver;
.source "AdServicesManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/adservices/AdServicesManagerService;->registerUserActionBroadcastReceiverLocked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/adservices/AdServicesManagerService;


# direct methods
.method public static synthetic $r8$lambda$JrOQrgTeeq8mb9-ekJkP0wNCbbU(Lcom/android/server/adservices/AdServicesManagerService$1;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService$1;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/adservices/AdServicesManagerService;)V
    .registers 2

    .line 1107
    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$1;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 2

    .line 1110
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$1;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->onUserRemoved(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1110
    iget-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$1;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-static {p1}, Lcom/android/server/adservices/AdServicesManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/adservices/AdServicesManagerService;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/server/adservices/AdServicesManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/android/server/adservices/AdServicesManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/adservices/AdServicesManagerService$1;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
