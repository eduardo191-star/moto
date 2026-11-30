.class Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;
.super Landroid/database/ContentObserver;
.source "TnDeviceStorageMonitorServiceExImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->initContentObserver(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;

.field final synthetic val$contentResolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;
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

    .line 56
    iput-object p1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;->this$0:Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;

    iput-object p3, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;->val$contentResolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 7
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 59
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 60
    iget-object v0, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;->this$0:Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;

    iget-object v1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;->val$contentResolver:Landroid/content/ContentResolver;

    const-string v2, "low_storage_warning_always_status"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_11

    const/4 v3, 0x1

    :cond_11
    invoke-static {v0, v3}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->-$$Nest$fputmLowStorageWarningAlwaysShow(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;Z)V

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mLowStorageWarningAlwaysShow change selfChange ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mLowStorageWarningAlwaysShow ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;->this$0:Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;

    invoke-static {v1}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->-$$Nest$fgetmLowStorageWarningAlwaysShow(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnDeviceStorageMonitorServiceExImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-void
.end method
