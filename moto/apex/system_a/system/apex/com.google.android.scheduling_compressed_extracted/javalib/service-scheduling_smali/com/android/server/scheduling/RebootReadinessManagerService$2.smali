.class Lcom/android/server/scheduling/RebootReadinessManagerService$2;
.super Landroid/content/BroadcastReceiver;
.source "RebootReadinessManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/scheduling/RebootReadinessManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V
    .registers 2

    .line 176
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$2;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 179
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$2;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-static {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->-$$Nest$mhandleUserPresent(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    return-void
.end method
