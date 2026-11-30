.class Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;
.super Landroid/os/IServiceCallback$Stub;
.source "MBrainServiceWrapperAidl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ServiceCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;


# direct methods
.method public static synthetic $r8$lambda$fPBaHHPu-whrR00Ij0E1ByssRCw(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->lambda$onRegistration$0(Landroid/os/IBinder;)V

    return-void
.end method

.method private constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-direct {p0}, Landroid/os/IServiceCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V

    return-void
.end method

.method private synthetic lambda$onRegistration$0(Landroid/os/IBinder;)V
    .registers 6
    .param p1, "newBinder"    # Landroid/os/IBinder;

    .line 315
    invoke-static {p1}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    .line 316
    .local v0, "newService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$fgetmLastService(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 317
    .local v1, "oldService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-eqz v1, :cond_1b

    invoke-interface {v1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    .line 318
    .local v2, "oldBinder":Landroid/os/IBinder;
    :goto_1c
    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    return-void

    .line 320
    :cond_23
    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$fgetmRegCallback(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    move-result-object v3

    if-eqz v3, :cond_36

    if-eqz v0, :cond_36

    .line 321
    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$fgetmRegCallback(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->onRegistration(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrain;)V

    .line 323
    :cond_36
    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "newBinder"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 310
    sget-object v0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 313
    :cond_9
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->getHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;Landroid/os/IBinder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 324
    return-void
.end method
