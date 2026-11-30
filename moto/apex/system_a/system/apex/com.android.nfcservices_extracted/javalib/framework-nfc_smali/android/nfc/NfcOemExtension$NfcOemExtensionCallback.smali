.class final Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;
.super Landroid/nfc/INfcOemExtensionCallback$Stub;
.source "NfcOemExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/nfc/NfcOemExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NfcOemExtensionCallback"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/nfc/NfcOemExtension;


# direct methods
.method public static synthetic blacklist $r8$lambda$Mw1XwGWwkcpYlVb8Kxs2SfXYX8E(Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;ZLandroid/nfc/Tag;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->lambda$onTagConnected$0(ZLandroid/nfc/Tag;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/nfc/NfcOemExtension;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 172
    iput-object p1, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-direct {p0}, Landroid/nfc/INfcOemExtensionCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/nfc/NfcOemExtension;Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;-><init>(Landroid/nfc/NfcOemExtension;)V

    return-void
.end method

.method private synthetic blacklist lambda$onTagConnected$0(ZLandroid/nfc/Tag;)V
    .registers 4
    .param p1, "connected"    # Z
    .param p2, "tag"    # Landroid/nfc/Tag;

    .line 181
    iget-object v0, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-static {v0}, Landroid/nfc/NfcOemExtension;->-$$Nest$fgetmCallback(Landroid/nfc/NfcOemExtension;)Landroid/nfc/NfcOemExtension$Callback;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/nfc/NfcOemExtension$Callback;->onTagConnected(ZLandroid/nfc/Tag;)V

    return-void
.end method


# virtual methods
.method public blacklist onTagConnected(ZLandroid/nfc/Tag;)V
    .registers 8
    .param p1, "connected"    # Z
    .param p2, "tag"    # Landroid/nfc/Tag;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-static {v0}, Landroid/nfc/NfcOemExtension;->-$$Nest$fgetmLock(Landroid/nfc/NfcOemExtension;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 176
    :try_start_7
    iget-object v1, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-static {v1}, Landroid/nfc/NfcOemExtension;->-$$Nest$fgetmCallback(Landroid/nfc/NfcOemExtension;)Landroid/nfc/NfcOemExtension$Callback;

    move-result-object v1

    if-eqz v1, :cond_36

    iget-object v1, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-static {v1}, Landroid/nfc/NfcOemExtension;->-$$Nest$fgetmExecutor(Landroid/nfc/NfcOemExtension;)Ljava/util/concurrent/Executor;

    move-result-object v1

    if-nez v1, :cond_18

    goto :goto_36

    .line 179
    :cond_18
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_38

    .line 181
    .local v1, "identity":J
    :try_start_1c
    iget-object v3, p0, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;->this$0:Landroid/nfc/NfcOemExtension;

    invoke-static {v3}, Landroid/nfc/NfcOemExtension;->-$$Nest$fgetmExecutor(Landroid/nfc/NfcOemExtension;)Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1, p2}, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback$$ExternalSyntheticLambda0;-><init>(Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;ZLandroid/nfc/Tag;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2a
    .catchall {:try_start_1c .. :try_end_2a} :catchall_30

    .line 183
    :try_start_2a
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 184
    nop

    .line 185
    .end local v1    # "identity":J
    monitor-exit v0

    .line 186
    return-void

    .line 183
    .restart local v1    # "identity":J
    :catchall_30
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 184
    nop

    .end local p0    # "this":Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;
    .end local p1    # "connected":Z
    .end local p2    # "tag":Landroid/nfc/Tag;
    throw v3

    .line 177
    .end local v1    # "identity":J
    .restart local p0    # "this":Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;
    .restart local p1    # "connected":Z
    .restart local p2    # "tag":Landroid/nfc/Tag;
    :cond_36
    :goto_36
    monitor-exit v0

    return-void

    .line 185
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_38

    throw v1
.end method
