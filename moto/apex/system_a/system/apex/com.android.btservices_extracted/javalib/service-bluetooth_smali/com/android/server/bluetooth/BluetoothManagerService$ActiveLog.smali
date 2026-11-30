.class Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;
.super Ljava/lang/Object;
.source "BluetoothManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/BluetoothManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ActiveLog"
.end annotation


# instance fields
.field private mEnable:Z

.field private mPackageName:Ljava/lang/String;

.field private mReason:I

.field private mTimestamp:J


# direct methods
.method constructor <init>(ILjava/lang/String;ZJ)V
    .registers 6

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    iput p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mReason:I

    .line 263
    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mPackageName:Ljava/lang/String;

    .line 264
    iput-boolean p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mEnable:Z

    .line 265
    iput-wide p4, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mTimestamp:J

    .line 266
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method dump(Landroid/util/proto/ProtoOutputStream;)V
    .registers 6

    const-wide v0, 0x10300000001L

    .line 288
    iget-wide v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mTimestamp:J

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    const-wide v0, 0x10800000002L

    .line 289
    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mEnable:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    const-wide v0, 0x10900000003L

    .line 290
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    const-wide v0, 0x10e00000004L

    .line 291
    iget p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mReason:I

    invoke-virtual {p1, v0, v1, p0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    return-void
.end method

.method getEnable()Z
    .registers 1

    .line 284
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mEnable:Z

    return p0
.end method

.method getTimestamp()J
    .registers 3

    .line 280
    iget-wide v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mTimestamp:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mTimestamp:J

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->timeToLog(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mEnable:Z

    if-eqz v1, :cond_15

    const-string v1, "  Enabled "

    goto :goto_17

    :cond_15
    const-string v1, " Disabled "

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " due to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mReason:I

    .line 274
    invoke-static {v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$smgetEnableDisableReasonString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
