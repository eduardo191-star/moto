.class Lcom/android/server/am/ActiveServices$MediaProjectionFgsTypeCustomPermission;
.super Landroid/app/ForegroundServiceTypePolicy$ForegroundServiceTypePermission;
.source "ActiveServices.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/ActiveServices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaProjectionFgsTypeCustomPermission"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/am/ActiveServices;


# direct methods
.method constructor <init>(Lcom/android/server/am/ActiveServices;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 3016
    iput-object p1, p0, Lcom/android/server/am/ActiveServices$MediaProjectionFgsTypeCustomPermission;->this$0:Lcom/android/server/am/ActiveServices;

    .line 3017
    const-string p1, "Media projection screen capture permission"

    invoke-direct {p0, p1}, Landroid/app/ForegroundServiceTypePolicy$ForegroundServiceTypePermission;-><init>(Ljava/lang/String;)V

    .line 3018
    return-void
.end method


# virtual methods
.method public checkPermission(Landroid/content/Context;IILjava/lang/String;Z)I
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerUid"    # I
    .param p3, "callerPid"    # I
    .param p4, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "allowWhileInUse"    # Z

    .line 3023
    iget-object v0, p0, Lcom/android/server/am/ActiveServices$MediaProjectionFgsTypeCustomPermission;->this$0:Lcom/android/server/am/ActiveServices;

    iget-object v0, v0, Lcom/android/server/am/ActiveServices;->mAm:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, p2}, Lcom/android/server/am/ActivityManagerService;->isAllowedMediaProjectionNoOpCheck(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 3024
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    const/4 v0, -0x1

    .line 3023
    :goto_d
    return v0
.end method
