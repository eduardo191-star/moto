.class Lcom/android/server/thread/ThreadNetworkControllerService$1;
.super Landroid/content/BroadcastReceiver;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->registerUserRestrictionsReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 755
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$1;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 758
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$1;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$misThreadUserRestricted(Lcom/android/server/thread/ThreadNetworkControllerService;)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$monUserRestrictionsChanged(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V

    return-void
.end method
