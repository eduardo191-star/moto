.class Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;
.super Ljava/lang/Object;
.source "TimesyncManager.java"


# instance fields
.field status:B

.field timestampUs:J

.field uncertaintyUs:I


# direct methods
.method constructor <init>(B)V
    .registers 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 185
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;-><init>(BJI)V

    return-void
.end method

.method constructor <init>(BJI)V
    .registers 5

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-byte p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->status:B

    .line 181
    iput-wide p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->timestampUs:J

    .line 182
    iput p4, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback$TimestampConversionResult;->uncertaintyUs:I

    return-void
.end method
