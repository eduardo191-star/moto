.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;->$r8$classId:I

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
    .registers 4

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_9e

    .line 4
    .line 5
    .line 6
    check-cast p1, Landroid/health/connect/UpsertMedicalResourceRequest;

    .line 7
    .line 8
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->$r8$lambda$YUGFrcr9bxvWypQ1Wx-aPJ0YhsQ(Landroid/health/connect/UpsertMedicalResourceRequest;)J

    .line 9
    .line 10
    .line 11
    move-result-wide p0

    .line 12
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :pswitch_10
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :pswitch_1b
    check-cast p1, Landroid/health/connect/datatypes/MedicalResource;

    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalResource;->getType()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0

    .line 39
    :pswitch_26
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/Record;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :pswitch_2d
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 47
    .line 48
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGranularReadPermissions()Ljava/util/Set;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_38
    check-cast p1, Ljava/time/Instant;

    .line 58
    .line 59
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 60
    .line 61
    .line 62
    move-result-wide p0

    .line 63
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :pswitch_43
    check-cast p1, Ljava/lang/String;

    .line 69
    .line 70
    new-instance p0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 71
    .line 72
    invoke-direct {p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0, p1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0

    .line 84
    :pswitch_53
    check-cast p1, Ljava/lang/String;

    .line 85
    .line 86
    new-instance p0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 87
    .line 88
    invoke-direct {p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0, p1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    return-object p0

    .line 100
    :pswitch_63
    check-cast p1, Ljava/lang/String;

    .line 101
    .line 102
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/MedicalResourceTypePermissionMapper;->getMedicalResourceType(Ljava/lang/String;)I

    .line 103
    .line 104
    .line 105
    move-result p0

    .line 106
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    return-object p0

    .line 111
    :pswitch_6e
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 112
    .line 113
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAllGranularWritePermissionsForHelper()Ljava/util/Set;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    return-object p0

    .line 122
    :pswitch_79
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 123
    .line 124
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAllGranularWritePermissionsForHelper()Ljava/util/Set;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    return-object p0

    .line 133
    :pswitch_84
    check-cast p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 134
    .line 135
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 136
    .line 137
    .line 138
    new-instance p0, Landroid/health/connect/MedicalResourceId;

    .line 139
    .line 140
    iget-object v0, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 141
    .line 142
    iget v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 143
    .line 144
    iget-object p1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 145
    .line 146
    invoke-direct {p0, v0, v1, p1}, Landroid/health/connect/MedicalResourceId;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 147
    .line 148
    .line 149
    return-object p0

    .line 150
    :pswitch_95
    check-cast p1, Ljava/util/Map$Entry;

    .line 151
    .line 152
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    check-cast p0, Ljava/util/List;

    .line 157
    .line 158
    return-object p0

    .line 159
    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_95
        :pswitch_84
        :pswitch_79
        :pswitch_6e
        :pswitch_63
        :pswitch_53
        :pswitch_43
        :pswitch_38
        :pswitch_2d
        :pswitch_26
        :pswitch_1b
        :pswitch_10
    .end packed-switch
.end method
