.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_38

    .line 4
    .line 5
    .line 6
    check-cast p1, Ljava/lang/Integer;

    .line 7
    .line 8
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    iget-boolean p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mSupportGranularityLogging:Z

    .line 21
    .line 22
    return p0

    .line 23
    :pswitch_16
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 24
    .line 25
    instance-of p0, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 26
    .line 27
    xor-int/lit8 p0, p0, 0x1

    .line 28
    .line 29
    return p0

    .line 30
    :pswitch_1d
    check-cast p1, Ljava/lang/Integer;

    .line 31
    .line 32
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    iget-boolean p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mSupportGranularityLogging:Z

    .line 45
    .line 46
    return p0

    .line 47
    :pswitch_2e
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 48
    .line 49
    instance-of p0, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 50
    .line 51
    return p0

    .line 52
    :pswitch_33
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 53
    .line 54
    instance-of p0, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;

    .line 55
    .line 56
    return p0

    .line 57
    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_33
        :pswitch_2e
        :pswitch_1d
        :pswitch_16
    .end packed-switch
.end method
