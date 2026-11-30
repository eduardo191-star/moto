.class Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;
.super Ljava/lang/Object;
.source "MBrainServiceWrapperAidl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyApiGetDataToNativeService(BLjava/lang/String;)V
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

    .line 199
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    iput-byte p2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->val$event:B

    iput-object p3, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 202
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$mcheckMTKDBGAvailable(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Z

    move-result v0

    const-string v1, "MBrainServiceWrapperAidl"

    if-eqz v0, :cond_40

    .line 204
    :try_start_a
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->-$$Nest$fgetmLastService(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 205
    .local v0, "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-nez v0, :cond_1e

    .line 206
    const-string v2, "no MTK DBG service"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    return-void

    .line 209
    :cond_1e
    iget-byte v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->val$event:B

    .line 210
    .local v2, "mBrainEvent":B
    new-instance v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;-><init>()V

    .line 211
    .local v3, "mBrainData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    iget-object v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;->val$message:Ljava/lang/String;

    iput-object v4, v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    .line 212
    invoke-interface {v0, v2, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_2c} :catch_37
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_2c} :catch_37
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2c} :catch_30
    .catchall {:try_start_a .. :try_end_2c} :catchall_2e

    .line 219
    nop

    .end local v0    # "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    .end local v2    # "mBrainEvent":B
    .end local v3    # "mBrainData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    goto :goto_45

    .line 217
    :catchall_2e
    move-exception v0

    goto :goto_3f

    .line 215
    :catch_30
    move-exception v0

    .line 216
    .local v0, "ex":Ljava/lang/Exception;
    :try_start_31
    const-string v2, "unknown AIDL exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3d

    .line 213
    .end local v0    # "ex":Ljava/lang/Exception;
    :catch_37
    move-exception v0

    .line 214
    .restart local v0    # "ex":Ljava/lang/Exception;
    const-string v2, "Cannot call update on AIDL"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3d
    .catchall {:try_start_31 .. :try_end_3d} :catchall_2e

    .line 219
    :goto_3d
    nop

    .end local v0    # "ex":Ljava/lang/Exception;
    goto :goto_45

    :goto_3f
    throw v0

    .line 221
    :cond_40
    const-string v0, "checkMTKDBGAvailable is false"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :goto_45
    return-void
.end method
