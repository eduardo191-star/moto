.class Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;
.super Landroid/content/BroadcastReceiver;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/gesture/TnGestureLauncherServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 531
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 534
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "user switch mUserId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    return-void
.end method
