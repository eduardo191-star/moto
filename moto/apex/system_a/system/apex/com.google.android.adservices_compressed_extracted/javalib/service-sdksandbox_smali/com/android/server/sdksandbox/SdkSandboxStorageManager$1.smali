.class Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;
.super Landroid/os/storage/StorageManager$StorageVolumeCallback;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->onUserUnlocking(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

.field final synthetic val$userId:I


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;I)V
    .registers 3

    .line 144
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    iput p2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->val$userId:I

    invoke-direct {p0}, Landroid/os/storage/StorageManager$StorageVolumeCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(Landroid/os/storage/StorageVolume;)V
    .registers 3

    .line 147
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->-$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->reconcileOnVolumeMount()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 148
    invoke-virtual {p1}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mounted"

    if-ne p1, v0, :cond_27

    .line 149
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    invoke-static {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 151
    :try_start_1b
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;->val$userId:I

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->-$$Nest$mreconcileSdkDataPackageDirs(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;I)V

    .line 152
    monitor-exit p1

    return-void

    :catchall_24
    move-exception p0

    monitor-exit p1
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_24

    throw p0

    :cond_27
    return-void
.end method
