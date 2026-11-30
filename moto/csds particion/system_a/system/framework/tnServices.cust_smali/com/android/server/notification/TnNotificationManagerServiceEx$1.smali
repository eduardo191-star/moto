.class Lcom/android/server/notification/TnNotificationManagerServiceEx$1;
.super Ljava/lang/Object;
.source "TnNotificationManagerServiceEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/notification/TnNotificationManagerServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/notification/TnNotificationManagerServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/notification/TnNotificationManagerServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/notification/TnNotificationManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;->this$0:Lcom/android/server/notification/TnNotificationManagerServiceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 84
    const-string v0, "TnNotificationManagerServiceEx"

    const-string v1, "mShutdownDevice, do shutdown"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;->this$0:Lcom/android/server/notification/TnNotificationManagerServiceEx;

    iget-boolean v0, v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    if-eqz v0, :cond_17

    .line 86
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;->this$0:Lcom/android/server/notification/TnNotificationManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/notification/TnNotificationManagerServiceEx;->-$$Nest$mresetBootFlag(Lcom/android/server/notification/TnNotificationManagerServiceEx;)V

    .line 87
    iget-object v0, p0, Lcom/android/server/notification/TnNotificationManagerServiceEx$1;->this$0:Lcom/android/server/notification/TnNotificationManagerServiceEx;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;->bootFlag:Z

    .line 89
    :cond_17
    const-string v0, "sys.powerctl"

    const-string v1, "shutdown,provisioning_shutdown_req"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    return-void
.end method
