.class Lcom/motorola/server/policy/MotoAppLockController$2;
.super Ljava/lang/Object;
.source "MotoAppLockController.java"

# interfaces
.implements Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/motorola/server/policy/MotoAppLockController;-><init>(Landroid/content/Context;Lcom/android/server/wm/ActivityTaskManagerService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/motorola/server/policy/MotoAppLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/policy/MotoAppLockController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/motorola/server/policy/MotoAppLockController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 142
    iput-object p1, p0, Lcom/motorola/server/policy/MotoAppLockController$2;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUserCreated(Landroid/content/pm/UserInfo;Ljava/lang/Object;)V
    .registers 5
    .param p1, "user"    # Landroid/content/pm/UserInfo;
    .param p2, "token"    # Ljava/lang/Object;

    .line 145
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUserCreated for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MotoAppLockController"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_1a
    if-eqz p1, :cond_3d

    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$2;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-static {v0}, Lcom/motorola/server/policy/MotoAppLockController;->-$$Nest$fgetmMonitorUserList(Lcom/motorola/server/policy/MotoAppLockController;)Ljava/util/List;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 149
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$2;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-static {v0}, Lcom/motorola/server/policy/MotoAppLockController;->-$$Nest$fgetmMonitorUserList(Lcom/motorola/server/policy/MotoAppLockController;)Ljava/util/List;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    :cond_3d
    return-void
.end method

.method public onUserRemoved(Landroid/content/pm/UserInfo;)V
    .registers 4
    .param p1, "user"    # Landroid/content/pm/UserInfo;

    .line 155
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUserRemoved for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MotoAppLockController"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    :cond_1a
    if-eqz p1, :cond_3d

    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$2;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-static {v0}, Lcom/motorola/server/policy/MotoAppLockController;->-$$Nest$fgetmMonitorUserList(Lcom/motorola/server/policy/MotoAppLockController;)Ljava/util/List;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 160
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController$2;->this$0:Lcom/motorola/server/policy/MotoAppLockController;

    invoke-static {v0}, Lcom/motorola/server/policy/MotoAppLockController;->-$$Nest$fgetmMonitorUserList(Lcom/motorola/server/policy/MotoAppLockController;)Ljava/util/List;

    move-result-object v0

    iget v1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 162
    :cond_3d
    return-void
.end method
