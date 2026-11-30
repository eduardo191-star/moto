.class Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;
.super Ljava/lang/Object;
.source "ChreCommunication.java"

# interfaces
.implements Landroid/hardware/location/ContextHubTransaction$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/ChreCommunication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OnQueryCompleteListener"
.end annotation


# instance fields
.field private final mContextHubs:Ljava/util/List;

.field private final mManager:Landroid/hardware/location/ContextHubManager;

.field private final mNanoAppIds:Ljava/util/Set;

.field private final mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

.field final synthetic this$0:Lcom/android/server/nearby/provider/ChreCommunication;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/provider/ChreCommunication;Landroid/hardware/location/ContextHubInfo;Ljava/util/List;Ljava/util/Set;Landroid/hardware/location/ContextHubManager;)V
    .registers 6

    .line 255
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput-object p2, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    .line 257
    iput-object p3, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mContextHubs:Ljava/util/List;

    .line 258
    iput-object p4, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mNanoAppIds:Ljava/util/Set;

    .line 259
    iput-object p5, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mManager:Landroid/hardware/location/ContextHubManager;

    return-void
.end method


# virtual methods
.method public onComplete(Landroid/hardware/location/ContextHubTransaction;Landroid/hardware/location/ContextHubTransaction$Response;)V
    .registers 10

    .line 266
    const-string p1, "query nano app onComplete"

    const-string v0, "NearbyService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmContextHubClient(Lcom/android/server/nearby/provider/ChreCommunication;)Landroid/hardware/location/ContextHubClient;

    move-result-object p1

    if-nez p1, :cond_11f

    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmStarted(Lcom/android/server/nearby/provider/ChreCommunication;)Z

    move-result p1

    if-nez p1, :cond_19

    goto/16 :goto_11f

    .line 273
    :cond_19
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    invoke-static {p1, v1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fputmCountDownLatch(Lcom/android/server/nearby/provider/ChreCommunication;Ljava/util/concurrent/CountDownLatch;)V

    .line 274
    invoke-virtual {p2}, Landroid/hardware/location/ContextHubTransaction$Response;->getResult()I

    move-result p1

    if-nez p1, :cond_df

    .line 275
    invoke-virtual {p2}, Landroid/hardware/location/ContextHubTransaction$Response;->getContents()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_34
    :goto_34
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/hardware/location/NanoAppState;

    .line 276
    invoke-virtual {p2}, Landroid/hardware/location/NanoAppState;->getNanoAppVersion()J

    move-result-wide v3

    .line 277
    new-instance v1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {v1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    .line 278
    invoke-virtual {v1}, Lcom/android/server/nearby/NearbyConfiguration;->getNanoAppMinVersion()I

    move-result v1

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-gez v1, :cond_68

    .line 281
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object p2

    .line 280
    const-string v1, "Current nano app version is %s, which does not  meet minimum version required %s"

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_34

    .line 284
    :cond_68
    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mNanoAppIds:Ljava/util/Set;

    invoke-virtual {p2}, Landroid/hardware/location/NanoAppState;->getNanoAppId()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    .line 285
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    .line 288
    invoke-virtual {p1}, Landroid/hardware/location/ContextHubInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 287
    const-string p2, "Found valid contexthub: %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 285
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    iget-object p2, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mManager:Landroid/hardware/location/ContextHubManager;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmContext(Lcom/android/server/nearby/provider/ChreCommunication;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    iget-object v5, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {v5}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmExecutor(Lcom/android/server/nearby/provider/ChreCommunication;)Ljava/util/concurrent/Executor;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-virtual {p2, v0, v1, v5, v6}, Landroid/hardware/location/ContextHubManager;->createClient(Landroid/content/Context;Landroid/hardware/location/ContextHubInfo;Ljava/util/concurrent/Executor;Landroid/hardware/location/ContextHubClientCallback;)Landroid/hardware/location/ContextHubClient;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fputmContextHubClient(Lcom/android/server/nearby/provider/ChreCommunication;Landroid/hardware/location/ContextHubClient;)V

    .line 291
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p2}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fputmChreSupport(Lcom/android/server/nearby/provider/ChreCommunication;Ljava/lang/Boolean;)V

    .line 292
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmCallback(Lcom/android/server/nearby/provider/ChreCommunication;)Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    move-result-object p1

    invoke-interface {p1, v2}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->started(Z)V

    .line 293
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1, v3, v4}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fputmNanoAppVersion(Lcom/android/server/nearby/provider/ChreCommunication;J)V

    .line 294
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p0}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmCountDownLatch(Lcom/android/server/nearby/provider/ChreCommunication;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    .line 298
    :cond_c7
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    .line 302
    invoke-virtual {p1}, Landroid/hardware/location/ContextHubInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 300
    const-string p2, "Didn\'t find the nanoapp on contexthub: %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 298
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f6

    .line 304
    :cond_df
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    .line 308
    invoke-virtual {p1}, Landroid/hardware/location/ContextHubInfo;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 306
    const-string p2, "Failed to communicate with contexthub: %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 304
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :goto_f6
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mContextHubs:Ljava/util/List;

    iget-object p2, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mQueriedContextHub:Landroid/hardware/location/ContextHubInfo;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 312
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmCountDownLatch(Lcom/android/server/nearby/provider/ChreCommunication;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 315
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->mContextHubs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_11f

    .line 316
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fgetmCallback(Lcom/android/server/nearby/provider/ChreCommunication;)Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->started(Z)V

    .line 317
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;->this$0:Lcom/android/server/nearby/provider/ChreCommunication;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/android/server/nearby/provider/ChreCommunication;->-$$Nest$fputmChreSupport(Lcom/android/server/nearby/provider/ChreCommunication;Ljava/lang/Boolean;)V

    :cond_11f
    :goto_11f
    return-void
.end method
