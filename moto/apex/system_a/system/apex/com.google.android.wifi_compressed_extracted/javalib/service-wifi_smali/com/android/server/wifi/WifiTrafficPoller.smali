.class public Lcom/android/server/wifi/WifiTrafficPoller;
.super Ljava/lang/Object;
.source "WifiTrafficPoller.java"


# instance fields
.field private final mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

.field private final mContext:Landroid/content/Context;

.field private mLastActivity:I

.field private final mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

.field private mRxPkts:J

.field private mTxPkts:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mTxPkts:J

    .line 39
    iput-wide v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRxPkts:J

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mLastActivity:I

    .line 43
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

    .line 48
    iput-object p1, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mContext:Landroid/content/Context;

    .line 49
    new-instance p1, Landroid/os/RemoteCallbackList;

    invoke-direct {p1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    return-void
.end method


# virtual methods
.method public addCallback(Landroid/net/wifi/ITrafficStateCallback;)V
    .registers 5

    .line 56
    iget-object v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result p0

    if-nez p0, :cond_19

    .line 58
    const-string p0, "WifiTrafficPoller"

    const-string p1, "Failed to add callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mTxPkts "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mTxPkts:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 120
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mRxPkts "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRxPkts:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mLastActivity "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mLastActivity:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 122
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mRegisteredCallbacks "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public notifyOnDataActivity(JJ)V
    .registers 13

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_b

    cmp-long v0, p3, v0

    if-gtz v0, :cond_b

    return-void

    .line 78
    :cond_b
    iget-wide v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mTxPkts:J

    sub-long v0, p1, v0

    .line 79
    iget-wide v2, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRxPkts:J

    sub-long v2, p3, v2

    .line 81
    iget-object v4, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050088

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    .line 83
    iget-object v5, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f050087

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    int-to-long v6, v4

    cmp-long v0, v0, v6

    const/4 v1, 0x0

    if-lez v0, :cond_35

    const/4 v0, 0x2

    goto :goto_36

    :cond_35
    move v0, v1

    :goto_36
    int-to-long v4, v5

    cmp-long v2, v2, v4

    if-lez v2, :cond_3d

    or-int/lit8 v0, v0, 0x1

    .line 93
    :cond_3d
    iget-object v2, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    move v3, v1

    .line 108
    :goto_44
    iget-object v4, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v3, v2, :cond_69

    .line 95
    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/ITrafficStateCallback;

    .line 96
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v5

    .line 97
    iget-object v6, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v6

    if-nez v6, :cond_5e

    iget v6, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mLastActivity:I

    if-eq v0, v6, :cond_66

    .line 99
    :cond_5e
    iget-object v6, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

    invoke-virtual {v6, v5, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 101
    :try_start_63
    invoke-interface {v4, v0}, Landroid/net/wifi/ITrafficStateCallback;->onStateChanged(I)V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_63 .. :try_end_66} :catch_66

    :catch_66
    :cond_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_44

    .line 108
    :cond_69
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 110
    iput-wide p1, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mTxPkts:J

    .line 111
    iput-wide p3, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRxPkts:J

    .line 112
    iput v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mLastActivity:I

    return-void
.end method

.method public removeCallback(Landroid/net/wifi/ITrafficStateCallback;)V
    .registers 3

    .line 66
    iget-object v0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 67
    iget-object p0, p0, Lcom/android/server/wifi/WifiTrafficPoller;->mCallbackFirstInvocationTracker:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    return-void
.end method
