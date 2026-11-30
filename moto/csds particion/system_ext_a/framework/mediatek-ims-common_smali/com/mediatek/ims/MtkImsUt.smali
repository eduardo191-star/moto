.class public Lcom/mediatek/ims/MtkImsUt;
.super Lcom/android/ims/ImsUt;
.source "MtkImsUt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ims/MtkImsUt$IMtkImsUtListenerProxy;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkImsUt"


# instance fields
.field private final blacklist miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;


# direct methods
.method public constructor blacklist <init>(Lcom/android/ims/internal/IImsUt;Lcom/mediatek/ims/internal/IMtkImsUt;Ljava/util/concurrent/Executor;)V
    .registers 7
    .param p1, "iUt"    # Lcom/android/ims/internal/IImsUt;
    .param p2, "iMtkUt"    # Lcom/mediatek/ims/internal/IMtkImsUt;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;

    .line 67
    invoke-direct {p0, p1, p3}, Lcom/android/ims/ImsUt;-><init>(Lcom/android/ims/internal/IImsUt;Ljava/util/concurrent/Executor;)V

    .line 69
    iput-object p2, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    .line 71
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    if-eqz v0, :cond_16

    .line 73
    :try_start_9
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    new-instance v1, Lcom/mediatek/ims/MtkImsUt$IMtkImsUtListenerProxy;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mediatek/ims/MtkImsUt$IMtkImsUtListenerProxy;-><init>(Lcom/mediatek/ims/MtkImsUt;Lcom/mediatek/ims/MtkImsUt$IMtkImsUtListenerProxy-IA;)V

    invoke-interface {v0, v1}, Lcom/mediatek/ims/internal/IMtkImsUt;->setListener(Lcom/mediatek/ims/internal/IMtkImsUtListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 75
    goto :goto_16

    .line 74
    :catch_15
    move-exception v0

    .line 77
    :cond_16
    :goto_16
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/ims/MtkImsUt;)Ljava/lang/Object;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/ims/MtkImsUt;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/ims/MtkImsUt;Landroid/os/Message;Ljava/lang/Object;)V
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;
    .param p1, "x1"    # Landroid/os/Message;
    .param p2, "x2"    # Ljava/lang/Object;

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/ims/MtkImsUt;->sendSuccessReport(Landroid/os/Message;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/ims/MtkImsUt;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic blacklist access$400(Lcom/mediatek/ims/MtkImsUt;)Ljava/lang/Object;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic blacklist access$500(Lcom/mediatek/ims/MtkImsUt;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic blacklist access$600(Lcom/mediatek/ims/MtkImsUt;Landroid/os/Message;Ljava/lang/Object;)V
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;
    .param p1, "x1"    # Landroid/os/Message;
    .param p2, "x2"    # Ljava/lang/Object;

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/ims/MtkImsUt;->sendSuccessReport(Landroid/os/Message;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic blacklist access$700(Lcom/mediatek/ims/MtkImsUt;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/ims/MtkImsUt;

    .line 61
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    return-object v0
.end method


# virtual methods
.method public blacklist close()V
    .registers 1

    .line 80
    invoke-super {p0}, Lcom/android/ims/ImsUt;->close()V

    .line 81
    return-void
.end method

.method public blacklist getUtIMPUFromNetwork()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUtIMPUFromNetwork :: Ut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 120
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_1b
    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-interface {v1}, Lcom/mediatek/ims/internal/IMtkImsUt;->getUtIMPUFromNetwork()Ljava/lang/String;

    move-result-object v1
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_25
    .catchall {:try_start_1b .. :try_end_21} :catchall_23

    :try_start_21
    monitor-exit v0

    return-object v1

    .line 127
    :catchall_23
    move-exception v1

    goto :goto_30

    .line 123
    :catch_25
    move-exception v1

    .line 124
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getUtIMPUFromNetwork()"

    const/16 v4, 0x322

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    throw v2

    .line 127
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_23

    throw v1
.end method

.method public blacklist getXcapConflictErrorMessage()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getXcapConflictErrorMessage :: Ut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    :try_start_1b
    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-interface {v1}, Lcom/mediatek/ims/internal/IMtkImsUt;->getXcapConflictErrorMessage()Ljava/lang/String;

    move-result-object v1
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_25
    .catchall {:try_start_1b .. :try_end_21} :catchall_23

    :try_start_21
    monitor-exit v0

    return-object v1

    .line 248
    :catchall_23
    move-exception v1

    goto :goto_30

    .line 244
    :catch_25
    move-exception v1

    .line 245
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getXcapConflictErrorMessage()"

    const/16 v4, 0x322

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    throw v2

    .line 248
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_23

    throw v1
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 282
    const-string v0, "MtkImsUt"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    return-void
.end method

.method public blacklist queryCFForServiceClass(ILjava/lang/String;ILandroid/os/Message;)V
    .registers 11
    .param p1, "condition"    # I
    .param p2, "number"    # Ljava/lang/String;
    .param p3, "serviceClass"    # I
    .param p4, "result"    # Landroid/os/Message;

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryCFForServiceClass :: condition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MtkImsUt"

    .line 259
    invoke-static {v1, p2}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", serviceClass = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 258
    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 264
    const/4 v1, 0x0

    const/16 v2, 0x322

    :try_start_36
    iget-object v3, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-interface {v3, p1, p2, p3}, Lcom/mediatek/ims/internal/IMtkImsUt;->queryCFForServiceClass(ILjava/lang/String;I)I

    move-result v3

    .line 266
    .local v3, "id":I
    if-gez v3, :cond_48

    .line 267
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p4, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_46} :catch_54
    .catchall {:try_start_36 .. :try_end_46} :catchall_52

    .line 269
    :try_start_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_52

    return-void

    .line 272
    :cond_48
    :try_start_48
    iget-object v4, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_51} :catch_54
    .catchall {:try_start_48 .. :try_end_51} :catchall_52

    .line 276
    .end local v3    # "id":I
    goto :goto_5d

    .line 277
    :catchall_52
    move-exception v1

    goto :goto_5f

    .line 273
    :catch_54
    move-exception v3

    .line 274
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_55
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p4, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V

    .line 277
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_5d
    monitor-exit v0

    .line 278
    return-void

    .line 277
    :goto_5f
    monitor-exit v0
    :try_end_60
    .catchall {:try_start_55 .. :try_end_60} :catchall_52

    throw v1
.end method

.method public blacklist queryCallForwardInTimeSlot(ILandroid/os/Message;)V
    .registers 9
    .param p1, "condition"    # I
    .param p2, "result"    # Landroid/os/Message;

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryCallForwardInTimeSlot :: Ut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", condition = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 150
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    const/4 v1, 0x0

    const/16 v2, 0x322

    :try_start_28
    iget-object v3, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-interface {v3, p1}, Lcom/mediatek/ims/internal/IMtkImsUt;->queryCallForwardInTimeSlot(I)I

    move-result v3

    .line 154
    .local v3, "id":I
    if-gez v3, :cond_3a

    .line 155
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p2, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_38} :catch_46
    .catchall {:try_start_28 .. :try_end_38} :catchall_44

    .line 157
    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_44

    return-void

    .line 160
    :cond_3a
    :try_start_3a
    iget-object v4, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_43} :catch_46
    .catchall {:try_start_3a .. :try_end_43} :catchall_44

    .line 164
    .end local v3    # "id":I
    goto :goto_4f

    .line 165
    :catchall_44
    move-exception v1

    goto :goto_51

    .line 161
    :catch_46
    move-exception v3

    .line 162
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_47
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p2, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V

    .line 165
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_4f
    monitor-exit v0

    .line 166
    return-void

    .line 165
    :goto_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_47 .. :try_end_52} :catchall_44

    throw v1
.end method

.method public blacklist setupXcapUserAgentString(Ljava/lang/String;)V
    .registers 7
    .param p1, "userAgent"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setupXcapUserAgentString :: Ut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 135
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_1b
    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-interface {v1, p1}, Lcom/mediatek/ims/internal/IMtkImsUt;->setupXcapUserAgentString(Ljava/lang/String;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_20} :catch_25
    .catchall {:try_start_1b .. :try_end_20} :catchall_23

    .line 141
    nop

    .line 142
    :try_start_21
    monitor-exit v0

    .line 143
    return-void

    .line 142
    :catchall_23
    move-exception v1

    goto :goto_30

    .line 138
    :catch_25
    move-exception v1

    .line 139
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setupXcapUserAgentString()"

    const/16 v4, 0x322

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    .end local p1    # "userAgent":Ljava/lang/String;
    throw v2

    .line 142
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Lcom/mediatek/ims/MtkImsUt;
    .restart local p1    # "userAgent":Ljava/lang/String;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_23

    throw v1
.end method

.method public blacklist updateCallBarring(Ljava/lang/String;IILandroid/os/Message;[Ljava/lang/String;I)V
    .registers 16
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "cbType"    # I
    .param p3, "action"    # I
    .param p4, "result"    # Landroid/os/Message;
    .param p5, "barrList"    # [Ljava/lang/String;
    .param p6, "serviceClass"    # I

    .line 202
    if-eqz p5, :cond_68

    .line 203
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    .line 204
    .local v0, "bList":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    array-length v2, p5

    if-ge v1, v2, :cond_27

    .line 205
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, p5, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 204
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 207
    .end local v1    # "i":I
    :cond_27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateCallBarring :: Ut="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", cbType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", serviceClass="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", barrList="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 210
    .end local v0    # "bList":Ljava/lang/String;
    goto :goto_9e

    .line 212
    :cond_68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCallBarring :: Ut="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cbType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", serviceClass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 217
    :goto_9e
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 219
    const/4 v1, 0x0

    const/16 v2, 0x322

    :try_start_a4
    iget-object v3, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p5

    move v8, p6

    invoke-interface/range {v3 .. v8}, Lcom/mediatek/ims/internal/IMtkImsUt;->updateCallBarringForServiceClass(Ljava/lang/String;II[Ljava/lang/String;I)I

    move-result v3

    .line 222
    .local v3, "id":I
    if-gez v3, :cond_bb

    .line 223
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p4, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_b9
    .catch Landroid/os/RemoteException; {:try_start_a4 .. :try_end_b9} :catch_c7
    .catchall {:try_start_a4 .. :try_end_b9} :catchall_c5

    .line 225
    :try_start_b9
    monitor-exit v0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_c5

    return-void

    .line 228
    :cond_bb
    :try_start_bb
    iget-object v4, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c4
    .catch Landroid/os/RemoteException; {:try_start_bb .. :try_end_c4} :catch_c7
    .catchall {:try_start_bb .. :try_end_c4} :catchall_c5

    .line 232
    .end local v3    # "id":I
    goto :goto_d0

    .line 233
    :catchall_c5
    move-exception v1

    goto :goto_d2

    .line 229
    :catch_c7
    move-exception v3

    .line 230
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_c8
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p4, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V

    .line 233
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_d0
    monitor-exit v0

    .line 234
    return-void

    .line 233
    :goto_d2
    monitor-exit v0
    :try_end_d3
    .catchall {:try_start_c8 .. :try_end_d3} :catchall_c5

    throw v1
.end method

.method public blacklist updateCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V
    .registers 16
    .param p1, "action"    # I
    .param p2, "condition"    # I
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "timeSeconds"    # I
    .param p5, "timeSlot"    # [J
    .param p6, "result"    # Landroid/os/Message;

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCallForwardInTimeSlot :: Ut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", condition = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", timeSeconds = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", timeSlot = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 174
    invoke-static {p5}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 171
    invoke-virtual {p0, v0}, Lcom/mediatek/ims/MtkImsUt;->log(Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcom/mediatek/ims/MtkImsUt;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 179
    const/4 v1, 0x0

    const/16 v2, 0x322

    :try_start_54
    iget-object v3, p0, Lcom/mediatek/ims/MtkImsUt;->miMtkUt:Lcom/mediatek/ims/internal/IMtkImsUt;

    move v4, p1

    move v5, p2

    move-object v6, p3

    move v7, p4

    move-object v8, p5

    invoke-interface/range {v3 .. v8}, Lcom/mediatek/ims/internal/IMtkImsUt;->updateCallForwardInTimeSlot(IILjava/lang/String;I[J)I

    move-result v3

    .line 182
    .local v3, "id":I
    if-gez v3, :cond_6b

    .line 183
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p6, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_69
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_69} :catch_77
    .catchall {:try_start_54 .. :try_end_69} :catchall_75

    .line 185
    :try_start_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_75

    return-void

    .line 188
    :cond_6b
    :try_start_6b
    iget-object v4, p0, Lcom/mediatek/ims/MtkImsUt;->mPendingCmds:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, p6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_74} :catch_77
    .catchall {:try_start_6b .. :try_end_74} :catchall_75

    .line 192
    .end local v3    # "id":I
    goto :goto_80

    .line 193
    :catchall_75
    move-exception v1

    goto :goto_82

    .line 189
    :catch_77
    move-exception v3

    .line 190
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_78
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-virtual {p0, p6, v4}, Lcom/mediatek/ims/MtkImsUt;->sendFailureReport(Landroid/os/Message;Landroid/telephony/ims/ImsReasonInfo;)V

    .line 193
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_80
    monitor-exit v0

    .line 194
    return-void

    .line 193
    :goto_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_78 .. :try_end_83} :catchall_75

    throw v1
.end method
