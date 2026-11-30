.class Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;
.super Landroid/media/MediaController2$ControllerCallback;
.source "MediaCommunicationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/MediaCommunicationService$Session2Record;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Controller2Callback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;


# direct methods
.method private constructor <init>(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 2

    .line 673
    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    invoke-direct {p0}, Landroid/media/MediaController2$ControllerCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/media/MediaCommunicationService$Session2Record;Lcom/android/server/media/MediaCommunicationService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;-><init>(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    return-void
.end method


# virtual methods
.method public onConnected(Landroid/media/MediaController2;Landroid/media/Session2CommandGroup;)V
    .registers 5

    .line 677
    invoke-static {}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$sfgetDEBUG()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 678
    const-string p1, "MediaCommunicationSrv"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connected to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object v1, v1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", allowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    :cond_25
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSession2RecordLock:Ljava/lang/Object;

    monitor-enter p1

    .line 681
    :try_start_2a
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mIsConnected:Z

    .line 682
    monitor-exit p1

    return-void

    :catchall_31
    move-exception p0

    monitor-exit p1
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_31

    throw p0
.end method

.method public onDisconnected(Landroid/media/MediaController2;)V
    .registers 4

    .line 687
    invoke-static {}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$sfgetDEBUG()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 688
    const-string p1, "MediaCommunicationSrv"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "disconnected from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object v1, v1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    :cond_1d
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSession2RecordLock:Ljava/lang/Object;

    monitor-enter p1

    .line 691
    :try_start_22
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mIsConnected:Z

    const/4 v1, 0x1

    .line 694
    invoke-static {v0, v1}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->-$$Nest$fputmIsClosed(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V

    .line 695
    monitor-exit p1
    :try_end_2c
    .catchall {:try_start_22 .. :try_end_2c} :catchall_3e

    .line 696
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mServiceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/media/MediaCommunicationService;

    if-eqz p1, :cond_3d

    .line 698
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    invoke-static {p1, p0}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$mremoveSessionRecord(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    :cond_3d
    return-void

    :catchall_3e
    move-exception p0

    .line 695
    :try_start_3f
    monitor-exit p1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p0
.end method

.method public onPlaybackActiveChanged(Landroid/media/MediaController2;Z)V
    .registers 4

    .line 706
    invoke-static {}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$sfgetDEBUG()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 707
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "playback active changed, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", active="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaCommunicationSrv"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    :cond_25
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mServiceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/media/MediaCommunicationService;

    if-eqz p1, :cond_36

    .line 712
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;->this$0:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    invoke-virtual {p1, p0, p2}, Lcom/android/server/media/MediaCommunicationService;->onSessionPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V

    :cond_36
    return-void
.end method
