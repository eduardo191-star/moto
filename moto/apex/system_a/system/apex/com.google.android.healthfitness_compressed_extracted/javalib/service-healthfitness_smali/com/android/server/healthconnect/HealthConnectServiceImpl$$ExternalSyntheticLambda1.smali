.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_9e

    .line 6
    .line 7
    .line 8
    check-cast p0, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;

    .line 9
    .line 10
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_d
    check-cast p0, Landroid/health/connect/aidl/IGetPriorityResponseCallback;

    .line 15
    .line 16
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetPriorityResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_13
    check-cast p0, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_19
    check-cast p0, Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;

    .line 27
    .line 28
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_1f
    check-cast p0, Landroid/health/connect/aidl/ICanRestoreResponseCallback;

    .line 33
    .line 34
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/ICanRestoreResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_25
    check-cast p0, Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;

    .line 39
    .line 40
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_2b
    check-cast p0, Landroid/health/connect/aidl/IAccessLogsResponseCallback;

    .line 45
    .line 46
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IAccessLogsResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_31
    check-cast p0, Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;

    .line 51
    .line 52
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_37
    check-cast p0, Landroid/health/connect/aidl/IActivityDatesResponseCallback;

    .line 57
    .line 58
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IActivityDatesResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_3d
    check-cast p0, Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;

    .line 63
    .line 64
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :pswitch_43
    check-cast p0, Landroid/health/connect/aidl/IApplicationInfoResponseCallback;

    .line 69
    .line 70
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IApplicationInfoResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_49
    check-cast p0, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;

    .line 75
    .line 76
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :pswitch_4f
    check-cast p0, Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;

    .line 81
    .line 82
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :pswitch_55
    check-cast p0, Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;

    .line 87
    .line 88
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :pswitch_5b
    check-cast p0, Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;

    .line 93
    .line 94
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    :pswitch_61
    check-cast p0, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;

    .line 99
    .line 100
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 101
    .line 102
    .line 103
    return-void

    .line 104
    :pswitch_67
    check-cast p0, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;

    .line 105
    .line 106
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :pswitch_6d
    check-cast p0, Landroid/health/connect/aidl/IInsertRecordsResponseCallback;

    .line 111
    .line 112
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IInsertRecordsResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :pswitch_73
    check-cast p0, Landroid/health/connect/exportimport/IScheduledExportStatusCallback;

    .line 117
    .line 118
    invoke-interface {p0, p1}, Landroid/health/connect/exportimport/IScheduledExportStatusCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_79
    check-cast p0, Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;

    .line 123
    .line 124
    invoke-interface {p0, p1}, Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 125
    .line 126
    .line 127
    return-void

    .line 128
    :pswitch_7f
    check-cast p0, Landroid/health/connect/exportimport/IImportStatusCallback;

    .line 129
    .line 130
    invoke-interface {p0, p1}, Landroid/health/connect/exportimport/IImportStatusCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 131
    .line 132
    .line 133
    return-void

    .line 134
    :pswitch_85
    check-cast p0, Landroid/health/connect/aidl/IGetChangeLogTokenCallback;

    .line 135
    .line 136
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IGetChangeLogTokenCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 137
    .line 138
    .line 139
    return-void

    .line 140
    :pswitch_8b
    check-cast p0, Landroid/health/connect/aidl/IChangeLogsResponseCallback;

    .line 141
    .line 142
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IChangeLogsResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :pswitch_91
    check-cast p0, Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;

    .line 147
    .line 148
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 149
    .line 150
    .line 151
    return-void

    .line 152
    :pswitch_97
    check-cast p0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 153
    .line 154
    invoke-interface {p0, p1}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    nop

    .line 159
    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_97
        :pswitch_91
        :pswitch_8b
        :pswitch_85
        :pswitch_7f
        :pswitch_79
        :pswitch_73
        :pswitch_6d
        :pswitch_67
        :pswitch_61
        :pswitch_5b
        :pswitch_55
        :pswitch_4f
        :pswitch_49
        :pswitch_43
        :pswitch_3d
        :pswitch_37
        :pswitch_31
        :pswitch_2b
        :pswitch_25
        :pswitch_1f
        :pswitch_19
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
