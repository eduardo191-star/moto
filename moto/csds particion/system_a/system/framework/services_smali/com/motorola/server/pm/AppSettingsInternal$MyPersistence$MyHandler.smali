.class final Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;
.super Landroid/os/Handler;
.source "AppSettingsInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;


# direct methods
.method public constructor <init>(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;->this$1:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    .line 395
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 396
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "message"    # Landroid/os/Message;

    .line 400
    iget v0, p1, Landroid/os/Message;->what:I

    .line 401
    .local v0, "userId":I
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence$MyHandler;->this$1:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-static {v1, v0}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->-$$Nest$mwriteSettings(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;I)V

    .line 402
    return-void
.end method
