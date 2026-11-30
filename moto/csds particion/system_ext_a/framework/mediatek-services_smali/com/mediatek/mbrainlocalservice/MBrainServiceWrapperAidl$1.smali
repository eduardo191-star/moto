.class Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;
.super Ljava/lang/Object;
.source "MBrainServiceWrapperAidl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

.field final synthetic val$event:B

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;BLjava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    iput-byte p2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->val$event:B

    iput-object p3, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 173
    const-string v0, "MBrainServiceWrapper notifyEventToNativeService end"

    const-string v1, "MBrainServiceWrapperAidl"

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$mcheckMBrainAvailable(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 175
    :try_start_c
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$fgetmLastService(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 176
    .local v2, "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-nez v2, :cond_23

    .line 177
    const-string v3, "no mBrain service"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1f} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_1f} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_1f} :catch_35
    .catchall {:try_start_c .. :try_end_1f} :catchall_33

    .line 189
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void

    .line 180
    :cond_23
    :try_start_23
    iget-byte v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->val$event:B

    .line 181
    .local v3, "mBrainEvent":B
    new-instance v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-direct {v4}, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;-><init>()V

    .line 182
    .local v4, "mBrainData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    iget-object v5, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;->val$message:Ljava/lang/String;

    iput-object v5, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    .line 183
    invoke-interface {v2, v3, v4}, Lvendor/mediatek/hardware/mbrain/IMBrain;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_31} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_31} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_31} :catch_35
    .catchall {:try_start_23 .. :try_end_31} :catchall_33

    .line 189
    nop

    .end local v2    # "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    .end local v3    # "mBrainEvent":B
    .end local v4    # "mBrainData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    goto :goto_43

    :catchall_33
    move-exception v2

    goto :goto_47

    .line 186
    :catch_35
    move-exception v2

    .line 187
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_36
    const-string v3, "unknown mbrain AIDL exception"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_42

    .line 184
    .end local v2    # "ex":Ljava/lang/Exception;
    :catch_3c
    move-exception v2

    .line 185
    .restart local v2    # "ex":Ljava/lang/Exception;
    const-string v3, "Cannot call update on mbrain AIDL"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_33

    .line 189
    :goto_42
    nop

    .end local v2    # "ex":Ljava/lang/Exception;
    :goto_43
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    goto :goto_4b

    .line 189
    :goto_47
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    throw v2

    .line 192
    :cond_4b
    :goto_4b
    return-void
.end method
