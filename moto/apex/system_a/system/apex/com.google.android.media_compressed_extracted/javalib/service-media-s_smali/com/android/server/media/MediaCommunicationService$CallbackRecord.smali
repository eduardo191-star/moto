.class final Lcom/android/server/media/MediaCommunicationService$CallbackRecord;
.super Ljava/lang/Object;
.source "MediaCommunicationService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/MediaCommunicationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CallbackRecord"
.end annotation


# instance fields
.field private final mCallback:Landroid/media/IMediaCommunicationServiceCallback;

.field private final mPackageName:Ljava/lang/String;

.field private mPid:I

.field private final mUid:I

.field private final mUserId:I

.field final synthetic this$0:Lcom/android/server/media/MediaCommunicationService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)Landroid/media/IMediaCommunicationServiceCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mCallback:Landroid/media/IMediaCommunicationServiceCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserId(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mUserId:I

    return p0
.end method

.method constructor <init>(Lcom/android/server/media/MediaCommunicationService;Landroid/media/IMediaCommunicationServiceCallback;Ljava/lang/String;II)V
    .registers 6

    .line 542
    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 543
    iput-object p2, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mCallback:Landroid/media/IMediaCommunicationServiceCallback;

    .line 544
    iput-object p3, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mPackageName:Ljava/lang/String;

    .line 545
    iput p4, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mUid:I

    .line 546
    iput p5, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mPid:I

    .line 547
    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    const-string p2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p1, p2, p5, p4}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-nez p1, :cond_1e

    .line 549
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    :goto_19
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    goto :goto_23

    :cond_1e
    invoke-static {p4}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    goto :goto_19

    :goto_23
    iput p1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mUserId:I

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 560
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 561
    :try_start_5
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v1, v1, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 562
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CallbackRecord[callback="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mCallback:Landroid/media/IMediaCommunicationServiceCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->mPid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
