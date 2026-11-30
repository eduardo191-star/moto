.class Lcom/android/server/power/TnPowerManagerServiceEx$3;
.super Landroid/database/ContentObserver;
.source "TnPowerManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/power/TnPowerManagerServiceEx;->initSettingsObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

.field final synthetic val$resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/server/power/TnPowerManagerServiceEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/power/TnPowerManagerServiceEx;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx$3;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    iput-object p3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$3;->val$resolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 6
    .param p1, "selfChange"    # Z

    .line 240
    iget-object v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx$3;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fgetmLock(Lcom/android/server/power/TnPowerManagerServiceEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 241
    :try_start_7
    iget-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx$3;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx$3;->val$resolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$mupdateSettingsLocked(Lcom/android/server/power/TnPowerManagerServiceEx;Landroid/content/ContentResolver;Z)V

    .line 242
    monitor-exit v0

    .line 243
    return-void

    .line 242
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_11

    throw v1
.end method
