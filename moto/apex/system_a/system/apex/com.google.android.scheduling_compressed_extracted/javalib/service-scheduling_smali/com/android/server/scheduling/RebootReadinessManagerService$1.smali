.class Lcom/android/server/scheduling/RebootReadinessManagerService$1;
.super Ljava/lang/Object;
.source "RebootReadinessManagerService.java"

# interfaces
.implements Landroid/net/TetheringManager$TetheringEventCallback;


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

    .line 167
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$1;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClientsChanged(Ljava/util/Collection;)V
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$1;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-static {v0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->-$$Nest$fgetmLock(Lcom/android/server/scheduling/RebootReadinessManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 171
    :try_start_7
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$1;->this$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-lez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    invoke-static {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->-$$Nest$fputmBlockedByTethering(Lcom/android/server/scheduling/RebootReadinessManagerService;Z)V

    .line 172
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw p0
.end method
