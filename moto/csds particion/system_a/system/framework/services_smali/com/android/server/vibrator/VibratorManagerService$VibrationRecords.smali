.class final Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;
.super Lcom/android/server/vibrator/GroupedAggregatedLogRecords;
.source "VibratorManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/vibrator/VibratorManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VibrationRecords"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<",
        "Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 3
    .param p1, "sizeLimit"    # I
    .param p2, "aggregationTimeLimit"    # I

    .line 1938
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;-><init>(II)V

    .line 1939
    return-void
.end method


# virtual methods
.method dumpGroupHeader(Landroid/util/IndentingPrintWriter;I)V
    .registers 5
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;
    .param p2, "usage"    # I

    .line 1943
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Landroid/os/VibrationAttributes;->usageToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1944
    return-void
.end method

.method findGroupKeyProtoFieldId(I)J
    .registers 4
    .param p1, "usage"    # I

    .line 1948
    sparse-switch p1, :sswitch_data_1c

    .line 1956
    const-wide v0, 0x20b00000010L

    goto :goto_1a

    .line 1952
    :sswitch_9
    const-wide v0, 0x20b0000000eL

    goto :goto_1a

    .line 1950
    :sswitch_f
    const-wide v0, 0x20b0000000dL

    goto :goto_1a

    .line 1954
    :sswitch_15
    const-wide v0, 0x20b0000000fL

    .line 1948
    :goto_1a
    return-wide v0

    nop

    :sswitch_data_1c
    .sparse-switch
        0x11 -> :sswitch_15
        0x21 -> :sswitch_f
        0x31 -> :sswitch_9
    .end sparse-switch
.end method
