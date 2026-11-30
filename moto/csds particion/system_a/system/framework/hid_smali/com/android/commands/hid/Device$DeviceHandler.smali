.class Lcom/android/commands/hid/Device$DeviceHandler;
.super Landroid/os/Handler;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/commands/hid/Device;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceHandler"
.end annotation


# instance fields
.field private mBarrierToken:I

.field private mPtr:J

.field final synthetic this$0:Lcom/android/commands/hid/Device;


# direct methods
.method public constructor <init>(Lcom/android/commands/hid/Device;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->this$0:Lcom/android/commands/hid/Device;

    .line 162
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 163
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 167
    iget v0, p1, Landroid/os/Message;->what:I

    const-wide/16 v1, 0x0

    packed-switch v0, :pswitch_data_c0

    .line 217
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown device message"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    :pswitch_f
    iget-wide v3, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_24

    .line 206
    iget-wide v3, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    invoke-static {v3, v4}, Lcom/android/commands/hid/Device;->-$$Nest$smnativeCloseDevice(J)V

    .line 207
    invoke-virtual {p0}, Lcom/android/commands/hid/Device$DeviceHandler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    .line 208
    iput-wide v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    goto :goto_2b

    .line 210
    :cond_24
    const-string v0, "HidDevice"

    const-string v1, "Tried to close already closed device."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :goto_2b
    iget-object v0, p0, Lcom/android/commands/hid/Device$DeviceHandler;->this$0:Lcom/android/commands/hid/Device;

    invoke-static {v0}, Lcom/android/commands/hid/Device;->-$$Nest$fgetmCond(Lcom/android/commands/hid/Device;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 213
    :try_start_32
    iget-object v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->this$0:Lcom/android/commands/hid/Device;

    invoke-static {v1}, Lcom/android/commands/hid/Device;->-$$Nest$fgetmCond(Lcom/android/commands/hid/Device;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 214
    monitor-exit v0

    .line 215
    goto/16 :goto_be

    .line 214
    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_32 .. :try_end_40} :catchall_3e

    throw v1

    .line 197
    :pswitch_41
    iget-wide v3, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_57

    .line 198
    iget v0, p1, Landroid/os/Message;->arg2:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4d

    goto :goto_4e

    :cond_4d
    const/4 v1, 0x0

    :goto_4e
    move v0, v1

    .line 199
    .local v0, "success":Z
    iget-wide v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2, v3, v0}, Lcom/android/commands/hid/Device;->-$$Nest$smnativeSendSetReportReply(JIZ)V

    .line 200
    .end local v0    # "success":Z
    goto :goto_be

    .line 201
    :cond_57
    const-string v0, "HidDevice"

    const-string v1, "Tried to send set report reply to closed device."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    goto :goto_be

    .line 190
    :pswitch_5f
    iget-wide v3, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_71

    .line 191
    iget-wide v0, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, [B

    invoke-static {v0, v1, v2, v3}, Lcom/android/commands/hid/Device;->-$$Nest$smnativeSendGetFeatureReportReply(JI[B)V

    goto :goto_be

    .line 193
    :cond_71
    const-string v0, "HidDevice"

    const-string v1, "Tried to send feature report reply to closed device."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    goto :goto_be

    .line 183
    :pswitch_79
    iget-wide v3, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_89

    .line 184
    iget-wide v0, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, [B

    invoke-static {v0, v1, v2}, Lcom/android/commands/hid/Device;->-$$Nest$smnativeSendReport(J[B)V

    goto :goto_be

    .line 186
    :cond_89
    const-string v0, "HidDevice"

    const-string v1, "Tried to send report to closed device."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    goto :goto_be

    .line 169
    :pswitch_91
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 170
    .local v0, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    iget v4, v0, Lcom/android/internal/os/SomeArgs;->argi1:I

    iget v5, v0, Lcom/android/internal/os/SomeArgs;->argi2:I

    iget v6, v0, Lcom/android/internal/os/SomeArgs;->argi3:I

    iget v7, v0, Lcom/android/internal/os/SomeArgs;->argi4:I

    iget-object v1, v0, Lcom/android/internal/os/SomeArgs;->arg3:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, [B

    new-instance v9, Lcom/android/commands/hid/Device$DeviceCallback;

    iget-object v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->this$0:Lcom/android/commands/hid/Device;

    const/4 v10, 0x0

    invoke-direct {v9, v1, v10}, Lcom/android/commands/hid/Device$DeviceCallback;-><init>(Lcom/android/commands/hid/Device;Lcom/android/commands/hid/Device$DeviceCallback-IA;)V

    .line 171
    invoke-static/range {v2 .. v9}, Lcom/android/commands/hid/Device;->-$$Nest$smnativeOpenDevice(Ljava/lang/String;Ljava/lang/String;IIII[BLcom/android/commands/hid/Device$DeviceCallback;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mPtr:J

    .line 180
    invoke-virtual {p0}, Lcom/android/commands/hid/Device$DeviceHandler;->pauseEvents()V

    .line 181
    nop

    .line 219
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    :goto_be
    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_91
        :pswitch_79
        :pswitch_5f
        :pswitch_41
        :pswitch_f
    .end packed-switch
.end method

.method public pauseEvents()V
    .registers 2

    .line 222
    invoke-virtual {p0}, Lcom/android/commands/hid/Device$DeviceHandler;->getLooper()Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/MessageQueue;->postSyncBarrier()I

    move-result v0

    iput v0, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mBarrierToken:I

    .line 223
    return-void
.end method

.method public resumeEvents()V
    .registers 3

    .line 226
    invoke-virtual {p0}, Lcom/android/commands/hid/Device$DeviceHandler;->getLooper()Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    iget v1, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mBarrierToken:I

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->removeSyncBarrier(I)V

    .line 227
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/commands/hid/Device$DeviceHandler;->mBarrierToken:I

    .line 228
    return-void
.end method
