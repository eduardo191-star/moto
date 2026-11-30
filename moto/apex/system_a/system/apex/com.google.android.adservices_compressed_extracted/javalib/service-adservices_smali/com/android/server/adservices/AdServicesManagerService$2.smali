.class Lcom/android/server/adservices/AdServicesManagerService$2;
.super Landroid/content/BroadcastReceiver;
.source "AdServicesManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/adservices/AdServicesManagerService;->registerPackagedChangedBroadcastReceiversLocked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/adservices/AdServicesManagerService;


# direct methods
.method public static synthetic $r8$lambda$hfPquqXKvi9gH_Vd6kc7wMiF6zU(Lcom/android/server/adservices/AdServicesManagerService$2;Landroid/content/Intent;Landroid/os/UserHandle;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService$2;->lambda$onReceive$0(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/adservices/AdServicesManagerService;)V
    .registers 2

    .line 1160
    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$2;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;Landroid/os/UserHandle;)V
    .registers 3

    .line 1164
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$2;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->onPackageChange(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 1163
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->getSendingUser()Landroid/os/UserHandle;

    move-result-object p1

    .line 1164
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService$2;->this$0:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-static {v0}, Lcom/android/server/adservices/AdServicesManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/adservices/AdServicesManagerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/adservices/AdServicesManagerService$2;Landroid/content/Intent;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
