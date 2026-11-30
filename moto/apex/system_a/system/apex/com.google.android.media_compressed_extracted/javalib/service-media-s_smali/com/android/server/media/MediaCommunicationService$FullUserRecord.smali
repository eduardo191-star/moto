.class final Lcom/android/server/media/MediaCommunicationService$FullUserRecord;
.super Ljava/lang/Object;
.source "MediaCommunicationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/MediaCommunicationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "FullUserRecord"
.end annotation


# instance fields
.field private final mFullUserId:I

.field private final mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

.field final synthetic this$0:Lcom/android/server/media/MediaCommunicationService;


# direct methods
.method public static synthetic $r8$lambda$E1WtEQGuNsO2jta2jnZYQImxjZY(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->lambda$removeSession$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$TdEPriD_ytjsnzdOcl45UqWF3mw(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->lambda$addSession$0(Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$U2aBy4rF_XHv2pa7r1_9vE3P164(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->lambda$destroyAllSessions$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$VnIQ0XDXiUrHLhco2mFySZgGlCM(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->lambda$addSession$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$YPo3-XU8wtaiYCYoFPrTK6R_BtY(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->lambda$destroySessionsForUser$4()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveSession(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->removeSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/media/MediaCommunicationService;I)V
    .registers 3

    .line 570
    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 568
    new-instance p1, Lcom/android/server/media/SessionPriorityList;

    invoke-direct {p1}, Lcom/android/server/media/SessionPriorityList;-><init>()V

    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    .line 571
    iput p2, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    return-void
.end method

.method private synthetic lambda$addSession$0(Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V
    .registers 3

    .line 576
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService$Session2Record;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/media/MediaCommunicationService;->dispatchSession2Created(Landroid/media/Session2Token;I)V

    return-void
.end method

.method private synthetic lambda$addSession$1()V
    .registers 2

    .line 577
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    invoke-virtual {v0, p0}, Lcom/android/server/media/MediaCommunicationService;->dispatchSession2Changed(I)V

    return-void
.end method

.method private synthetic lambda$destroyAllSessions$3()V
    .registers 2

    .line 600
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    invoke-virtual {v0, p0}, Lcom/android/server/media/MediaCommunicationService;->dispatchSession2Changed(I)V

    return-void
.end method

.method private synthetic lambda$destroySessionsForUser$4()V
    .registers 2

    .line 605
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    invoke-virtual {v0, p0}, Lcom/android/server/media/MediaCommunicationService;->dispatchSession2Changed(I)V

    return-void
.end method

.method private synthetic lambda$removeSession$2()V
    .registers 2

    .line 582
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    invoke-virtual {v0, p0}, Lcom/android/server/media/MediaCommunicationService;->dispatchSession2Changed(I)V

    return-void
.end method

.method private removeSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 3

    .line 581
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {v0, p1}, Lcom/android/server/media/SessionPriorityList;->removeSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    .line 582
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public addSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V
    .registers 5

    .line 575
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {v0, p1}, Lcom/android/server/media/SessionPriorityList;->addSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    .line 576
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 577
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    new-instance p2, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public containsSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)Z
    .registers 2

    .line 610
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {p0, p1}, Lcom/android/server/media/SessionPriorityList;->contains(Lcom/android/server/media/MediaCommunicationService$Session2Record;)Z

    move-result p0

    return p0
.end method

.method public destroyAllSessions()V
    .registers 3

    .line 599
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {v0}, Lcom/android/server/media/SessionPriorityList;->destroyAllSessions()V

    .line 600
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public destroySessionsForUser(I)V
    .registers 3

    .line 604
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {v0, p1}, Lcom/android/server/media/SessionPriorityList;->destroySessionsByUserId(I)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 605
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_14
    return-void
.end method

.method public getAllSession2Tokens()Ljava/util/List;
    .registers 1

    .line 591
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {p0}, Lcom/android/server/media/SessionPriorityList;->getAllTokens()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getFullUserId()I
    .registers 1

    .line 587
    iget p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mFullUserId:I

    return p0
.end method

.method public getSession2Tokens(I)Ljava/util/List;
    .registers 2

    .line 595
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {p0, p1}, Lcom/android/server/media/SessionPriorityList;->getTokensByUserId(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public onPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V
    .registers 3

    .line 614
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->mSessionPriorityList:Lcom/android/server/media/SessionPriorityList;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/media/SessionPriorityList;->onPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V

    return-void
.end method
