.class Lcom/android/server/devicelock/DeviceLockServiceImpl$3;
.super Landroid/database/ContentObserver;
.source "DeviceLockServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;->registerUserSetupCompleteListener(Landroid/content/Context;Landroid/os/UserHandle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field final synthetic val$contentResolver:Landroid/content/ContentResolver;

.field final synthetic val$setupCompleteUri:Landroid/net/Uri;

.field final synthetic val$userHandle:Landroid/os/UserHandle;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/Handler;Landroid/net/Uri;Landroid/content/ContentResolver;Landroid/os/UserHandle;)V
    .registers 6
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockServiceImpl;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 432
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$setupCompleteUri:Landroid/net/Uri;

    iput-object p4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$contentResolver:Landroid/content/ContentResolver;

    iput-object p5, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$userHandle:Landroid/os/UserHandle;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 435
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$setupCompleteUri:Landroid/net/Uri;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$contentResolver:Landroid/content/ContentResolver;

    .line 436
    const-string v1, "user_setup_complete"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1a

    .line 438
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;->val$userHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->onUserSetupCompleted(Landroid/os/UserHandle;)V

    .line 440
    :cond_1a
    return-void
.end method
