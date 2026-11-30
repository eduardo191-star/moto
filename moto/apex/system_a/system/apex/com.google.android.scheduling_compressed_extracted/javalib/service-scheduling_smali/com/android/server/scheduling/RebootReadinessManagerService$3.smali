.class Lcom/android/server/scheduling/RebootReadinessManagerService$3;
.super Landroid/content/BroadcastReceiver;
.source "RebootReadinessManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/scheduling/RebootReadinessManagerService;-><init>(Landroid/content/Context;Lcom/android/server/scheduling/RebootReadinessLogger;)V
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

    .line 206
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$3;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 209
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 210
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    .line 211
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$3;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->-$$Nest$mnoteInteractivityStateChanged(Lcom/android/server/scheduling/RebootReadinessManagerService;Z)V

    return-void

    .line 212
    :cond_13
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 213
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$3;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->-$$Nest$mnoteInteractivityStateChanged(Lcom/android/server/scheduling/RebootReadinessManagerService;Z)V

    :cond_21
    return-void
.end method
