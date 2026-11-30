.class public Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchUploadReceiver;
.super Landroid/content/BroadcastReceiver;
.source "LaunchDataCheckinHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/LaunchDataCheckinHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LaunchUploadReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 464
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 467
    const-string v0, "com.android.server.am.LAUNCH_UPLOAD_ACTION"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 468
    const-string v0, "LaunchDataCheckinHandler"

    const-string v1, "Received midnight upload trigger."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-static {p1}, Lcom/android/server/wm/LaunchDataCheckinHandler;->getInstance(Landroid/content/Context;)Lcom/android/server/wm/LaunchDataCheckinHandler;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->-$$Nest$mhandleUpload(Lcom/android/server/wm/LaunchDataCheckinHandler;)V

    .line 471
    :cond_1a
    return-void
.end method
