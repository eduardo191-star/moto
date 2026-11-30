.class interface abstract Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;
.super Ljava/lang/Object;
.source "MBrainServiceWrapperAidl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "ServiceManagerStub"
.end annotation


# virtual methods
.method public getService(Ljava/lang/String;)Lvendor/mediatek/hardware/mbrain/IMBrain;
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 39
    invoke-static {p1}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    return-object v0
.end method

.method public registerForNotifications(Ljava/lang/String;Landroid/os/IServiceCallback;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/os/IServiceCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 44
    invoke-static {p1, p2}, Landroid/os/ServiceManager;->registerForNotifications(Ljava/lang/String;Landroid/os/IServiceCallback;)V

    .line 45
    return-void
.end method
