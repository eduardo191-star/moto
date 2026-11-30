.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Landroid/database/Cursor;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;->f$0:Landroid/database/Cursor;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_6c

    .line 6
    .line 7
    .line 8
    check-cast p1, Ljava/lang/String;

    .line 9
    .line 10
    const-string v0, "record_type_id"

    .line 11
    .line 12
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const-string v1, "recording_method"

    .line 17
    .line 18
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    new-instance v1, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;

    .line 27
    .line 28
    invoke-direct {v1, p1, v0, p0}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;-><init>(Ljava/lang/String;II)V

    .line 29
    .line 30
    .line 31
    return-object v1

    .line 32
    :pswitch_1f
    move-object v1, p1

    .line 33
    check-cast v1, Ljava/lang/String;

    .line 34
    .line 35
    const-string p1, "record_type_id"

    .line 36
    .line 37
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    const-string p1, "manufacturer"

    .line 42
    .line 43
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    const-string v0, "model"

    .line 52
    .line 53
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    const-string v3, "device_type"

    .line 62
    .line 63
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    move-result v3

    .line 67
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    const/4 v3, 0x0

    .line 72
    const/4 v4, 0x1

    .line 73
    if-eqz p1, :cond_53

    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    if-nez p1, :cond_53

    .line 80
    .line 81
    move p1, v3

    .line 82
    move v3, v4

    .line 83
    goto :goto_54

    .line 84
    :cond_53
    move p1, v3

    .line 85
    :goto_54
    if-eqz v0, :cond_5e

    .line 86
    .line 87
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    if-nez v0, :cond_5e

    .line 92
    .line 93
    move v0, v4

    .line 94
    goto :goto_60

    .line 95
    :cond_5e
    move v0, v4

    .line 96
    move v4, p1

    .line 97
    :goto_60
    if-eqz p0, :cond_64

    .line 98
    .line 99
    move v5, v0

    .line 100
    goto :goto_65

    .line 101
    :cond_64
    move v5, p1

    .line 102
    :goto_65
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;

    .line 103
    .line 104
    invoke-direct/range {v0 .. v5}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$DeviceInfoStat;-><init>(Ljava/lang/String;IZZZ)V

    .line 105
    .line 106
    .line 107
    return-object v0

    .line 108
    nop

    .line 109
    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch
.end method
