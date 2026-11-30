.class final Lcom/android/server/media/MediaCommunicationService$Session2Record;
.super Ljava/lang/Object;
.source "MediaCommunicationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/MediaCommunicationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session2Record"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;
    }
.end annotation


# instance fields
.field private final mController:Landroid/media/MediaController2;

.field final mFullUserRef:Ljava/lang/ref/WeakReference;

.field private mIsClosed:Z

.field mIsConnected:Z

.field final mServiceRef:Ljava/lang/ref/WeakReference;

.field final mSession2RecordLock:Ljava/lang/Object;

.field final mSessionToken:Landroid/media/Session2Token;


# direct methods
.method static bridge synthetic -$$Nest$fputmIsClosed(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mIsClosed:Z

    return-void
.end method

.method constructor <init>(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Landroid/media/Session2Token;Ljava/util/concurrent/Executor;)V
    .registers 6

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 620
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSession2RecordLock:Ljava/lang/Object;

    .line 634
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mServiceRef:Ljava/lang/ref/WeakReference;

    .line 635
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mFullUserRef:Ljava/lang/ref/WeakReference;

    .line 636
    iput-object p3, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    .line 637
    new-instance p2, Landroid/media/MediaController2$Builder;

    invoke-virtual {p1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1, p3}, Landroid/media/MediaController2$Builder;-><init>(Landroid/content/Context;Landroid/media/Session2Token;)V

    new-instance p1, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Lcom/android/server/media/MediaCommunicationService$Session2Record$Controller2Callback;-><init>(Lcom/android/server/media/MediaCommunicationService$Session2Record;Lcom/android/server/media/MediaCommunicationService-IA;)V

    .line 638
    invoke-virtual {p2, p4, p1}, Landroid/media/MediaController2$Builder;->setControllerCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaController2$ControllerCallback;)Landroid/media/MediaController2$Builder;

    move-result-object p1

    .line 639
    invoke-virtual {p1}, Landroid/media/MediaController2$Builder;->build()Landroid/media/MediaController2;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mController:Landroid/media/MediaController2;

    return-void
.end method


# virtual methods
.method public checkPlaybackActiveState(Z)Z
    .registers 4

    .line 668
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSession2RecordLock:Ljava/lang/Object;

    monitor-enter v0

    .line 669
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mIsConnected:Z

    if-eqz v1, :cond_13

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mController:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->isPlaybackActive()Z

    move-result p0

    if-ne p0, p1, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :catchall_11
    move-exception p0

    goto :goto_16

    :cond_13
    const/4 p0, 0x0

    :goto_14
    monitor-exit v0

    return p0

    .line 670
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_11

    throw p0
.end method

.method public close()V
    .registers 3

    .line 657
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSession2RecordLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 658
    :try_start_4
    iput-boolean v1, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mIsClosed:Z

    .line 659
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mController:Landroid/media/MediaController2;

    invoke-virtual {p0}, Landroid/media/MediaController2;->close()V

    .line 660
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public getFullUser()Lcom/android/server/media/MediaCommunicationService$FullUserRecord;
    .registers 1

    .line 647
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mFullUserRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    return-object p0
.end method

.method public getSessionToken()Landroid/media/Session2Token;
    .registers 1

    .line 664
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    return-object p0
.end method

.method public getUserId()I
    .registers 1

    .line 643
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {p0}, Landroid/media/Session2Token;->getUid()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    return p0
.end method
