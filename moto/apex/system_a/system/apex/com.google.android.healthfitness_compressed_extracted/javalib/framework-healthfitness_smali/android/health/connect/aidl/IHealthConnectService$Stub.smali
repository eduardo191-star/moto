.class public abstract Landroid/health/connect/aidl/IHealthConnectService$Stub;
.super Landroid/os/Binder;
.source "IHealthConnectService.java"

# interfaces
.implements Landroid/health/connect/aidl/IHealthConnectService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/aidl/IHealthConnectService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/aidl/IHealthConnectService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_advertiseDeviceDataSources:I = 0x43

.field static final blacklist TRANSACTION_aggregateRecords:I = 0x9

.field static final blacklist TRANSACTION_canRestore:I = 0x37

.field static final blacklist TRANSACTION_configureScheduledExport:I = 0x22

.field static final blacklist TRANSACTION_createMedicalDataSource:I = 0x2a

.field static final blacklist TRANSACTION_deleteAllStagedRemoteData:I = 0x1e

.field static final blacklist TRANSACTION_deleteDeviceRecords:I = 0x47

.field static final blacklist TRANSACTION_deleteMedicalDataSourceWithData:I = 0x2d

.field static final blacklist TRANSACTION_deleteMedicalResourcesByIds:I = 0x31

.field static final blacklist TRANSACTION_deleteMedicalResourcesByRequest:I = 0x32

.field static final blacklist TRANSACTION_deleteUsingFilters:I = 0xe

.field static final blacklist TRANSACTION_finishMigration:I = 0x18

.field static final blacklist TRANSACTION_getActivityDates:I = 0x16

.field static final blacklist TRANSACTION_getAllBackupFileNames:I = 0x1d

.field static final blacklist TRANSACTION_getAllDataForBackup:I = 0x1c

.field static final blacklist TRANSACTION_getChangeLogToken:I = 0xc

.field static final blacklist TRANSACTION_getChangeLogs:I = 0xd

.field static final blacklist TRANSACTION_getChangesForBackup:I = 0x34

.field static final blacklist TRANSACTION_getContributorApplicationsInfo:I = 0x13

.field static final blacklist TRANSACTION_getCurrentDeviceId:I = 0x42

.field static final blacklist TRANSACTION_getCurrentPriority:I = 0xf

.field static final blacklist TRANSACTION_getDeviceDataSourceCapabilities:I = 0x48

.field static final blacklist TRANSACTION_getDeviceDataSourceInfos:I = 0x49

.field static final blacklist TRANSACTION_getGrantedHealthPermissions:I = 0x4

.field static final blacklist TRANSACTION_getHealthConnectDataState:I = 0x20

.field static final blacklist TRANSACTION_getHealthConnectMigrationUiState:I = 0x21

.field static final blacklist TRANSACTION_getHealthConnectOnboardingState:I = 0x3c

.field static final blacklist TRANSACTION_getHealthPermissionsFlags:I = 0x5

.field static final blacklist TRANSACTION_getHistoricalAccessStartDateInMilliseconds:I = 0x7

.field static final blacklist TRANSACTION_getImportStatus:I = 0x27

.field static final blacklist TRANSACTION_getLatestMetadataForBackup:I = 0x35

.field static final blacklist TRANSACTION_getMatchingDataSources:I = 0x3e

.field static final blacklist TRANSACTION_getMedicalDataSourcesByIds:I = 0x2b

.field static final blacklist TRANSACTION_getMedicalDataSourcesByRequest:I = 0x2c

.field static final blacklist TRANSACTION_getRecordRetentionPeriodInDays:I = 0x12

.field static final blacklist TRANSACTION_getScheduledExportPeriodInDays:I = 0x23

.field static final blacklist TRANSACTION_getScheduledExportStatus:I = 0x25

.field static final blacklist TRANSACTION_grantHealthPermission:I = 0x1

.field static final blacklist TRANSACTION_insertDeviceRecords:I = 0x44

.field static final blacklist TRANSACTION_insertMinDataMigrationSdkExtensionVersion:I = 0x1a

.field static final blacklist TRANSACTION_insertRecords:I = 0x8

.field static final blacklist TRANSACTION_isMatchmakingPossible:I = 0x3d

.field static final blacklist TRANSACTION_isTrackingEnabled:I = 0x41

.field static final blacklist TRANSACTION_queryAccessLogs:I = 0x15

.field static final blacklist TRANSACTION_queryAllMedicalResourceTypeInfos:I = 0x33

.field static final blacklist TRANSACTION_queryAllRecordTypesInfo:I = 0x14

.field static final blacklist TRANSACTION_queryDocumentProviders:I = 0x24

.field static final blacklist TRANSACTION_readDeviceRecords:I = 0x46

.field static final blacklist TRANSACTION_readMedicalResourcesByIds:I = 0x2f

.field static final blacklist TRANSACTION_readMedicalResourcesByRequest:I = 0x30

.field static final blacklist TRANSACTION_readRecords:I = 0xa

.field static final blacklist TRANSACTION_recordMatchmakingDenial:I = 0x3f

.field static final blacklist TRANSACTION_restoreChanges:I = 0x38

.field static final blacklist TRANSACTION_restoreLatestMetadata:I = 0x36

.field static final blacklist TRANSACTION_revokeAllHealthPermissions:I = 0x3

.field static final blacklist TRANSACTION_revokeHealthPermission:I = 0x2

.field static final blacklist TRANSACTION_runImmediateExport:I = 0x29

.field static final blacklist TRANSACTION_runImport:I = 0x28

.field static final blacklist TRANSACTION_setHealthPermissionsUserFixedFlagValue:I = 0x6

.field static final blacklist TRANSACTION_setLowerRateLimitsForTesting:I = 0x26

.field static final blacklist TRANSACTION_setRecordRetentionPeriodInDays:I = 0x11

.field static final blacklist TRANSACTION_setTrackingEnabled:I = 0x40

.field static final blacklist TRANSACTION_stageAllHealthConnectRemoteData:I = 0x1b

.field static final blacklist TRANSACTION_startMigration:I = 0x17

.field static final blacklist TRANSACTION_updateDataDownloadState:I = 0x1f

.field static final blacklist TRANSACTION_updateDeviceRecords:I = 0x45

.field static final blacklist TRANSACTION_updateHealthConnectBackupAndRestoreSettings:I = 0x39

.field static final blacklist TRANSACTION_updateHealthConnectBackupStatus:I = 0x3b

.field static final blacklist TRANSACTION_updateHealthConnectRestoreStatus:I = 0x3a

.field static final blacklist TRANSACTION_updatePriority:I = 0x10

.field static final blacklist TRANSACTION_updateRecords:I = 0xb

.field static final blacklist TRANSACTION_upsertMedicalResourcesFromRequestsParcel:I = 0x2e

.field static final blacklist TRANSACTION_writeMigrationData:I = 0x19


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 738
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 739
    const-string v0, "android.health.connect.aidl.IHealthConnectService"

    invoke-virtual {p0, p0, v0}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 740
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IHealthConnectService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 747
    if-nez p0, :cond_4

    .line 748
    const/4 v0, 0x0

    return-object v0

    .line 750
    :cond_4
    const-string v0, "android.health.connect.aidl.IHealthConnectService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 751
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/health/connect/aidl/IHealthConnectService;

    if-eqz v1, :cond_14

    .line 752
    move-object v1, v0

    check-cast v1, Landroid/health/connect/aidl/IHealthConnectService;

    return-object v1

    .line 754
    :cond_14
    new-instance v1, Landroid/health/connect/aidl/IHealthConnectService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/health/connect/aidl/IHealthConnectService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 763
    packed-switch p0, :pswitch_data_e0

    .line 1059
    const/4 v0, 0x0

    return-object v0

    .line 1055
    :pswitch_5
    const-string v0, "getDeviceDataSourceInfos"

    return-object v0

    .line 1051
    :pswitch_8
    const-string v0, "getDeviceDataSourceCapabilities"

    return-object v0

    .line 1047
    :pswitch_b
    const-string v0, "deleteDeviceRecords"

    return-object v0

    .line 1043
    :pswitch_e
    const-string v0, "readDeviceRecords"

    return-object v0

    .line 1039
    :pswitch_11
    const-string v0, "updateDeviceRecords"

    return-object v0

    .line 1035
    :pswitch_14
    const-string v0, "insertDeviceRecords"

    return-object v0

    .line 1031
    :pswitch_17
    const-string v0, "advertiseDeviceDataSources"

    return-object v0

    .line 1027
    :pswitch_1a
    const-string v0, "getCurrentDeviceId"

    return-object v0

    .line 1023
    :pswitch_1d
    const-string v0, "isTrackingEnabled"

    return-object v0

    .line 1019
    :pswitch_20
    const-string v0, "setTrackingEnabled"

    return-object v0

    .line 1015
    :pswitch_23
    const-string v0, "recordMatchmakingDenial"

    return-object v0

    .line 1011
    :pswitch_26
    const-string v0, "getMatchingDataSources"

    return-object v0

    .line 1007
    :pswitch_29
    const-string v0, "isMatchmakingPossible"

    return-object v0

    .line 1003
    :pswitch_2c
    const-string v0, "getHealthConnectOnboardingState"

    return-object v0

    .line 999
    :pswitch_2f
    const-string v0, "updateHealthConnectBackupStatus"

    return-object v0

    .line 995
    :pswitch_32
    const-string v0, "updateHealthConnectRestoreStatus"

    return-object v0

    .line 991
    :pswitch_35
    const-string v0, "updateHealthConnectBackupAndRestoreSettings"

    return-object v0

    .line 987
    :pswitch_38
    const-string v0, "restoreChanges"

    return-object v0

    .line 983
    :pswitch_3b
    const-string v0, "canRestore"

    return-object v0

    .line 979
    :pswitch_3e
    const-string v0, "restoreLatestMetadata"

    return-object v0

    .line 975
    :pswitch_41
    const-string v0, "getLatestMetadataForBackup"

    return-object v0

    .line 971
    :pswitch_44
    const-string v0, "getChangesForBackup"

    return-object v0

    .line 967
    :pswitch_47
    const-string v0, "queryAllMedicalResourceTypeInfos"

    return-object v0

    .line 963
    :pswitch_4a
    const-string v0, "deleteMedicalResourcesByRequest"

    return-object v0

    .line 959
    :pswitch_4d
    const-string v0, "deleteMedicalResourcesByIds"

    return-object v0

    .line 955
    :pswitch_50
    const-string v0, "readMedicalResourcesByRequest"

    return-object v0

    .line 951
    :pswitch_53
    const-string v0, "readMedicalResourcesByIds"

    return-object v0

    .line 947
    :pswitch_56
    const-string v0, "upsertMedicalResourcesFromRequestsParcel"

    return-object v0

    .line 943
    :pswitch_59
    const-string v0, "deleteMedicalDataSourceWithData"

    return-object v0

    .line 939
    :pswitch_5c
    const-string v0, "getMedicalDataSourcesByRequest"

    return-object v0

    .line 935
    :pswitch_5f
    const-string v0, "getMedicalDataSourcesByIds"

    return-object v0

    .line 931
    :pswitch_62
    const-string v0, "createMedicalDataSource"

    return-object v0

    .line 927
    :pswitch_65
    const-string v0, "runImmediateExport"

    return-object v0

    .line 923
    :pswitch_68
    const-string v0, "runImport"

    return-object v0

    .line 919
    :pswitch_6b
    const-string v0, "getImportStatus"

    return-object v0

    .line 915
    :pswitch_6e
    const-string v0, "setLowerRateLimitsForTesting"

    return-object v0

    .line 911
    :pswitch_71
    const-string v0, "getScheduledExportStatus"

    return-object v0

    .line 907
    :pswitch_74
    const-string v0, "queryDocumentProviders"

    return-object v0

    .line 903
    :pswitch_77
    const-string v0, "getScheduledExportPeriodInDays"

    return-object v0

    .line 899
    :pswitch_7a
    const-string v0, "configureScheduledExport"

    return-object v0

    .line 895
    :pswitch_7d
    const-string v0, "getHealthConnectMigrationUiState"

    return-object v0

    .line 891
    :pswitch_80
    const-string v0, "getHealthConnectDataState"

    return-object v0

    .line 887
    :pswitch_83
    const-string v0, "updateDataDownloadState"

    return-object v0

    .line 883
    :pswitch_86
    const-string v0, "deleteAllStagedRemoteData"

    return-object v0

    .line 879
    :pswitch_89
    const-string v0, "getAllBackupFileNames"

    return-object v0

    .line 875
    :pswitch_8c
    const-string v0, "getAllDataForBackup"

    return-object v0

    .line 871
    :pswitch_8f
    const-string v0, "stageAllHealthConnectRemoteData"

    return-object v0

    .line 867
    :pswitch_92
    const-string v0, "insertMinDataMigrationSdkExtensionVersion"

    return-object v0

    .line 863
    :pswitch_95
    const-string v0, "writeMigrationData"

    return-object v0

    .line 859
    :pswitch_98
    const-string v0, "finishMigration"

    return-object v0

    .line 855
    :pswitch_9b
    const-string v0, "startMigration"

    return-object v0

    .line 851
    :pswitch_9e
    const-string v0, "getActivityDates"

    return-object v0

    .line 847
    :pswitch_a1
    const-string v0, "queryAccessLogs"

    return-object v0

    .line 843
    :pswitch_a4
    const-string v0, "queryAllRecordTypesInfo"

    return-object v0

    .line 839
    :pswitch_a7
    const-string v0, "getContributorApplicationsInfo"

    return-object v0

    .line 835
    :pswitch_aa
    const-string v0, "getRecordRetentionPeriodInDays"

    return-object v0

    .line 831
    :pswitch_ad
    const-string v0, "setRecordRetentionPeriodInDays"

    return-object v0

    .line 827
    :pswitch_b0
    const-string v0, "updatePriority"

    return-object v0

    .line 823
    :pswitch_b3
    const-string v0, "getCurrentPriority"

    return-object v0

    .line 819
    :pswitch_b6
    const-string v0, "deleteUsingFilters"

    return-object v0

    .line 815
    :pswitch_b9
    const-string v0, "getChangeLogs"

    return-object v0

    .line 811
    :pswitch_bc
    const-string v0, "getChangeLogToken"

    return-object v0

    .line 807
    :pswitch_bf
    const-string v0, "updateRecords"

    return-object v0

    .line 803
    :pswitch_c2
    const-string v0, "readRecords"

    return-object v0

    .line 799
    :pswitch_c5
    const-string v0, "aggregateRecords"

    return-object v0

    .line 795
    :pswitch_c8
    const-string v0, "insertRecords"

    return-object v0

    .line 791
    :pswitch_cb
    const-string v0, "getHistoricalAccessStartDateInMilliseconds"

    return-object v0

    .line 787
    :pswitch_ce
    const-string v0, "setHealthPermissionsUserFixedFlagValue"

    return-object v0

    .line 783
    :pswitch_d1
    const-string v0, "getHealthPermissionsFlags"

    return-object v0

    .line 779
    :pswitch_d4
    const-string v0, "getGrantedHealthPermissions"

    return-object v0

    .line 775
    :pswitch_d7
    const-string v0, "revokeAllHealthPermissions"

    return-object v0

    .line 771
    :pswitch_da
    const-string v0, "revokeHealthPermission"

    return-object v0

    .line 767
    :pswitch_dd
    const-string v0, "grantHealthPermission"

    return-object v0

    :pswitch_data_e0
    .packed-switch 0x1
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method static synthetic blacklist lambda$onTransact$0(Landroid/os/Parcel;Ljava/util/Map;I)V
    .registers 5
    .param p0, "data"    # Landroid/os/Parcel;
    .param p1, "_arg2"    # Ljava/util/Map;
    .param p2, "i"    # I

    .line 1815
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1817
    .local v0, "k":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 1818
    .local v1, "v":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1819
    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 758
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 3763
    const/16 v0, 0x48

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 1066
    invoke-static {p1}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 13
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1070
    const-string v0, "android.health.connect.aidl.IHealthConnectService"

    .line 1071
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 1072
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1074
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 1075
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1076
    return v1

    .line 1078
    :cond_16
    packed-switch p1, :pswitch_data_840

    .line 1956
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 1946
    :pswitch_1e
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1948
    .local v2, "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;

    move-result-object v3

    .line 1949
    .local v3, "_arg1":Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1950
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getDeviceDataSourceInfos(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;)V

    .line 1951
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1952
    goto/16 :goto_83e

    .line 1935
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;
    :pswitch_39
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1937
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;

    move-result-object v3

    .line 1938
    .local v3, "_arg1":Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1939
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getDeviceDataSourceCapabilities(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;)V

    .line 1940
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1941
    goto/16 :goto_83e

    .line 1920
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;
    :pswitch_54
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1922
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1924
    .local v3, "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 1926
    .local v4, "_arg2":Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v5

    .line 1927
    .local v5, "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1928
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1929
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1930
    goto/16 :goto_83e

    .line 1907
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
    .end local v5    # "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_7b
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1909
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 1911
    .local v3, "_arg1":Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    move-result-object v4

    .line 1912
    .local v4, "_arg2":Landroid/health/connect/aidl/IReadRecordsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1913
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->readDeviceRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V

    .line 1914
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1915
    goto/16 :goto_83e

    .line 1892
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IReadRecordsResponseCallback;
    :pswitch_9e
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1894
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1896
    .local v3, "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/health/connect/aidl/RecordsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/aidl/RecordsParcel;

    .line 1898
    .local v4, "_arg2":Landroid/health/connect/aidl/RecordsParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v5

    .line 1899
    .restart local v5    # "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1900
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1901
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1902
    goto/16 :goto_83e

    .line 1877
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/RecordsParcel;
    .end local v5    # "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_c5
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1879
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1881
    .restart local v3    # "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/health/connect/aidl/RecordsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/aidl/RecordsParcel;

    .line 1883
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/RecordsParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/health/connect/aidl/IInsertRecordsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IInsertRecordsResponseCallback;

    move-result-object v5

    .line 1884
    .local v5, "_arg3":Landroid/health/connect/aidl/IInsertRecordsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1885
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->insertDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V

    .line 1886
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1887
    goto/16 :goto_83e

    .line 1864
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/RecordsParcel;
    .end local v5    # "_arg3":Landroid/health/connect/aidl/IInsertRecordsResponseCallback;
    :pswitch_ec
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1866
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/device/DeviceDataAdvertisement;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 1868
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/device/DeviceDataAdvertisement;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1869
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1870
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->advertiseDeviceDataSources(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1871
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1872
    goto/16 :goto_83e

    .line 1854
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/device/DeviceDataAdvertisement;>;"
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_10d
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1855
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1856
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCurrentDeviceId(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v3

    .line 1857
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1858
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1859
    goto/16 :goto_83e

    .line 1844
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_124
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v2

    .line 1845
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1846
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->isTrackingEnabled(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    .line 1847
    .local v3, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1848
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 1849
    goto/16 :goto_83e

    .line 1831
    .end local v2    # "_arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "_result":Ljava/util/Map;
    :pswitch_137
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1833
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 1835
    .local v3, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1836
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1837
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->setTrackingEnabled(Ljava/lang/String;ZLandroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1838
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1839
    goto/16 :goto_83e

    .line 1807
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Z
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_152
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1809
    .local v2, "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1812
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 1813
    .local v4, "N":I
    if-gez v4, :cond_166

    const/4 v5, 0x0

    goto :goto_16b

    :cond_166
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 1814
    .local v5, "_arg2":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :goto_16b
    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v6

    new-instance v7, Landroid/health/connect/aidl/IHealthConnectService$Stub$$ExternalSyntheticLambda0;

    invoke-direct {v7, p2, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub$$ExternalSyntheticLambda0;-><init>(Landroid/os/Parcel;Ljava/util/Map;)V

    invoke-interface {v6, v7}, Ljava/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    .line 1822
    .end local v4    # "N":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1823
    .local v4, "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1824
    invoke-virtual {p0, v2, v3, v5, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->recordMatchmakingDenial(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/util/Map;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1825
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1826
    goto/16 :goto_83e

    .line 1794
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/health/connect/aidl/IEmptyResponseCallback;
    .end local v5    # "_arg2":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    :pswitch_18b
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1796
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/MatchmakingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/MatchmakingRequest;

    .line 1798
    .local v3, "_arg1":Landroid/health/connect/MatchmakingRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;

    move-result-object v4

    .line 1799
    .local v4, "_arg2":Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1800
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getMatchingDataSources(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V

    .line 1801
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1802
    goto/16 :goto_83e

    .line 1781
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/MatchmakingRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;
    :pswitch_1ae
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1783
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/MatchmakingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/MatchmakingRequest;

    .line 1785
    .restart local v3    # "_arg1":Landroid/health/connect/MatchmakingRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;

    move-result-object v4

    .line 1786
    .local v4, "_arg2":Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1787
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->isMatchmakingPossible(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;)V

    .line 1788
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1789
    goto/16 :goto_83e

    .line 1772
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/MatchmakingRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;
    :pswitch_1d1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;

    move-result-object v2

    .line 1773
    .local v2, "_arg0":Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1774
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getHealthConnectOnboardingState(Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;)V

    .line 1775
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1776
    goto/16 :goto_83e

    .line 1763
    .end local v2    # "_arg0":Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;
    :pswitch_1e4
    sget-object v2, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;

    .line 1764
    .local v2, "_arg0":Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1765
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateHealthConnectBackupStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;)V

    .line 1766
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1767
    goto/16 :goto_83e

    .line 1754
    .end local v2    # "_arg0":Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;
    :pswitch_1f7
    sget-object v2, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;

    .line 1755
    .local v2, "_arg0":Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1756
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateHealthConnectRestoreStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;)V

    .line 1757
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1758
    goto/16 :goto_83e

    .line 1745
    .end local v2    # "_arg0":Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;
    :pswitch_20a
    sget-object v2, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;

    .line 1746
    .local v2, "_arg0":Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1747
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateHealthConnectBackupAndRestoreSettings(Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;)V

    .line 1748
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1749
    goto/16 :goto_83e

    .line 1734
    .end local v2    # "_arg0":Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;
    :pswitch_21d
    sget-object v2, Landroid/health/connect/backuprestore/RestoreChange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1736
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/backuprestore/RestoreChange;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v3

    .line 1737
    .local v3, "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1738
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->restoreChanges(Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1739
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1740
    goto/16 :goto_83e

    .line 1723
    .end local v2    # "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/backuprestore/RestoreChange;>;"
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_236
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1725
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/ICanRestoreResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/ICanRestoreResponseCallback;

    move-result-object v3

    .line 1726
    .local v3, "_arg1":Landroid/health/connect/aidl/ICanRestoreResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1727
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->canRestore(ILandroid/health/connect/aidl/ICanRestoreResponseCallback;)V

    .line 1728
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1729
    goto/16 :goto_83e

    .line 1712
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/health/connect/aidl/ICanRestoreResponseCallback;
    :pswitch_24d
    sget-object v2, Landroid/health/connect/backuprestore/BackupMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/backuprestore/BackupMetadata;

    .line 1714
    .local v2, "_arg0":Landroid/health/connect/backuprestore/BackupMetadata;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v3

    .line 1715
    .local v3, "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1716
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->restoreLatestMetadata(Landroid/health/connect/backuprestore/BackupMetadata;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1717
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1718
    goto/16 :goto_83e

    .line 1703
    .end local v2    # "_arg0":Landroid/health/connect/backuprestore/BackupMetadata;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_268
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;

    move-result-object v2

    .line 1704
    .local v2, "_arg0":Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1705
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getLatestMetadataForBackup(Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;)V

    .line 1706
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1707
    goto/16 :goto_83e

    .line 1692
    .end local v2    # "_arg0":Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;
    :pswitch_27b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1694
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;

    move-result-object v3

    .line 1695
    .local v3, "_arg1":Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1696
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getChangesForBackup(Ljava/lang/String;Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;)V

    .line 1697
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1698
    goto/16 :goto_83e

    .line 1683
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;
    :pswitch_292
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;

    move-result-object v2

    .line 1684
    .local v2, "_arg0":Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1685
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->queryAllMedicalResourceTypeInfos(Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;)V

    .line 1686
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1687
    goto/16 :goto_83e

    .line 1670
    .end local v2    # "_arg0":Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;
    :pswitch_2a5
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1672
    .local v2, "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/DeleteMedicalResourcesRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/DeleteMedicalResourcesRequest;

    .line 1674
    .local v3, "_arg1":Landroid/health/connect/DeleteMedicalResourcesRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1675
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1676
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/DeleteMedicalResourcesRequest;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1677
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1678
    goto/16 :goto_83e

    .line 1657
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/DeleteMedicalResourcesRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_2c8
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1659
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/MedicalResourceId;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 1661
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1662
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1663
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1664
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1665
    goto/16 :goto_83e

    .line 1644
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_2e9
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1646
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;

    .line 1648
    .local v3, "_arg1":Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;

    move-result-object v4

    .line 1649
    .local v4, "_arg2":Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1650
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->readMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V

    .line 1651
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1652
    goto/16 :goto_83e

    .line 1631
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;
    :pswitch_30c
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1633
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/MedicalResourceId;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 1635
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;

    move-result-object v4

    .line 1636
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1637
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->readMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V

    .line 1638
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1639
    goto/16 :goto_83e

    .line 1618
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;
    :pswitch_32d
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1620
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;

    .line 1622
    .local v3, "_arg1":Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;

    move-result-object v4

    .line 1623
    .local v4, "_arg2":Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1624
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->upsertMedicalResourcesFromRequestsParcel(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;)V

    .line 1625
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1626
    goto/16 :goto_83e

    .line 1605
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;
    :pswitch_350
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1607
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1609
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1610
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1611
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteMedicalDataSourceWithData(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1612
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1613
    goto/16 :goto_83e

    .line 1592
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_36f
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1594
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/GetMedicalDataSourcesRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/GetMedicalDataSourcesRequest;

    .line 1596
    .local v3, "_arg1":Landroid/health/connect/GetMedicalDataSourcesRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;

    move-result-object v4

    .line 1597
    .local v4, "_arg2":Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1598
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getMedicalDataSourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/GetMedicalDataSourcesRequest;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V

    .line 1599
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1600
    goto/16 :goto_83e

    .line 1579
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/GetMedicalDataSourcesRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;
    :pswitch_392
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1581
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v3

    .line 1583
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;

    move-result-object v4

    .line 1584
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1585
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getMedicalDataSourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V

    .line 1586
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1587
    goto/16 :goto_83e

    .line 1566
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;
    :pswitch_3b1
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1568
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/CreateMedicalDataSourceRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/CreateMedicalDataSourceRequest;

    .line 1570
    .local v3, "_arg1":Landroid/health/connect/CreateMedicalDataSourceRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;

    move-result-object v4

    .line 1571
    .local v4, "_arg2":Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1572
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->createMedicalDataSource(Landroid/content/AttributionSource;Landroid/health/connect/CreateMedicalDataSourceRequest;Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;)V

    .line 1573
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1574
    goto/16 :goto_83e

    .line 1555
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/CreateMedicalDataSourceRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;
    :pswitch_3d4
    sget-object v2, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 1557
    .local v2, "_arg0":Landroid/net/Uri;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v3

    .line 1558
    .local v3, "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1559
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->runImmediateExport(Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1560
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1561
    goto/16 :goto_83e

    .line 1542
    .end local v2    # "_arg0":Landroid/net/Uri;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_3ef
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1544
    .local v2, "_arg0":Landroid/os/UserHandle;
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 1546
    .local v3, "_arg1":Landroid/net/Uri;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1547
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1548
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->runImport(Landroid/os/UserHandle;Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1549
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1550
    goto/16 :goto_83e

    .line 1531
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_arg1":Landroid/net/Uri;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_412
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1533
    .restart local v2    # "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/exportimport/IImportStatusCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/exportimport/IImportStatusCallback;

    move-result-object v3

    .line 1534
    .local v3, "_arg1":Landroid/health/connect/exportimport/IImportStatusCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1535
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getImportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IImportStatusCallback;)V

    .line 1536
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1537
    goto/16 :goto_83e

    .line 1522
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_arg1":Landroid/health/connect/exportimport/IImportStatusCallback;
    :pswitch_42d
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1523
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1524
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->setLowerRateLimitsForTesting(Z)V

    .line 1525
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1526
    goto/16 :goto_83e

    .line 1511
    .end local v2    # "_arg0":Z
    :pswitch_43c
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1513
    .local v2, "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/exportimport/IScheduledExportStatusCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/exportimport/IScheduledExportStatusCallback;

    move-result-object v3

    .line 1514
    .local v3, "_arg1":Landroid/health/connect/exportimport/IScheduledExportStatusCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1515
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getScheduledExportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IScheduledExportStatusCallback;)V

    .line 1516
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1517
    goto/16 :goto_83e

    .line 1500
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_arg1":Landroid/health/connect/exportimport/IScheduledExportStatusCallback;
    :pswitch_457
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1502
    .restart local v2    # "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;

    move-result-object v3

    .line 1503
    .local v3, "_arg1":Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1504
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->queryDocumentProviders(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;)V

    .line 1505
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1506
    goto/16 :goto_83e

    .line 1490
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_arg1":Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;
    :pswitch_472
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1491
    .restart local v2    # "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1492
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getScheduledExportPeriodInDays(Landroid/os/UserHandle;)I

    move-result v3

    .line 1493
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1494
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1495
    goto/16 :goto_83e

    .line 1479
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_result":I
    :pswitch_489
    sget-object v2, Landroid/health/connect/exportimport/ScheduledExportSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/exportimport/ScheduledExportSettings;

    .line 1481
    .local v2, "_arg0":Landroid/health/connect/exportimport/ScheduledExportSettings;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1482
    .local v3, "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1483
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->configureScheduledExport(Landroid/health/connect/exportimport/ScheduledExportSettings;Landroid/os/UserHandle;)V

    .line 1484
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1485
    goto/16 :goto_83e

    .line 1470
    .end local v2    # "_arg0":Landroid/health/connect/exportimport/ScheduledExportSettings;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    :pswitch_4a4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;

    move-result-object v2

    .line 1471
    .local v2, "_arg0":Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1472
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getHealthConnectMigrationUiState(Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;)V

    .line 1473
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1474
    goto/16 :goto_83e

    .line 1461
    .end local v2    # "_arg0":Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;
    :pswitch_4b7
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;

    move-result-object v2

    .line 1462
    .local v2, "_arg0":Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1463
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getHealthConnectDataState(Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;)V

    .line 1464
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1465
    goto/16 :goto_83e

    .line 1452
    .end local v2    # "_arg0":Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;
    :pswitch_4ca
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1453
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1454
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateDataDownloadState(I)V

    .line 1455
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1456
    goto/16 :goto_83e

    .line 1443
    .end local v2    # "_arg0":I
    :pswitch_4d9
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1444
    .local v2, "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1445
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteAllStagedRemoteData(Landroid/os/UserHandle;)V

    .line 1446
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1447
    goto/16 :goto_83e

    .line 1433
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    :pswitch_4ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1434
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1435
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getAllBackupFileNames(Z)Landroid/health/connect/restore/BackupFileNamesSet;

    move-result-object v3

    .line 1436
    .local v3, "_result":Landroid/health/connect/restore/BackupFileNamesSet;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1437
    invoke-virtual {p3, v3, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1438
    goto/16 :goto_83e

    .line 1422
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Landroid/health/connect/restore/BackupFileNamesSet;
    :pswitch_4ff
    sget-object v2, Landroid/health/connect/restore/StageRemoteDataRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/restore/StageRemoteDataRequest;

    .line 1424
    .local v2, "_arg0":Landroid/health/connect/restore/StageRemoteDataRequest;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1425
    .local v3, "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1426
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getAllDataForBackup(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;)V

    .line 1427
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1428
    goto/16 :goto_83e

    .line 1409
    .end local v2    # "_arg0":Landroid/health/connect/restore/StageRemoteDataRequest;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    :pswitch_51a
    sget-object v2, Landroid/health/connect/restore/StageRemoteDataRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/restore/StageRemoteDataRequest;

    .line 1411
    .restart local v2    # "_arg0":Landroid/health/connect/restore/StageRemoteDataRequest;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1413
    .restart local v3    # "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IDataStagingFinishedCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IDataStagingFinishedCallback;

    move-result-object v4

    .line 1414
    .local v4, "_arg2":Landroid/health/connect/aidl/IDataStagingFinishedCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1415
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->stageAllHealthConnectRemoteData(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;Landroid/health/connect/aidl/IDataStagingFinishedCallback;)V

    .line 1416
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1417
    goto/16 :goto_83e

    .line 1396
    .end local v2    # "_arg0":Landroid/health/connect/restore/StageRemoteDataRequest;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IDataStagingFinishedCallback;
    :pswitch_53d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1398
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1400
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMigrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v4

    .line 1401
    .local v4, "_arg2":Landroid/health/connect/aidl/IMigrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1402
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->insertMinDataMigrationSdkExtensionVersion(Ljava/lang/String;ILandroid/health/connect/aidl/IMigrationCallback;)V

    .line 1403
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1404
    goto/16 :goto_83e

    .line 1383
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMigrationCallback;
    :pswitch_558
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1385
    .restart local v2    # "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/health/connect/migration/MigrationEntityParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/migration/MigrationEntityParcel;

    .line 1387
    .local v3, "_arg1":Landroid/health/connect/migration/MigrationEntityParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IMigrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v4

    .line 1388
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IMigrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1389
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->writeMigrationData(Ljava/lang/String;Landroid/health/connect/migration/MigrationEntityParcel;Landroid/health/connect/aidl/IMigrationCallback;)V

    .line 1390
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1391
    goto/16 :goto_83e

    .line 1372
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/health/connect/migration/MigrationEntityParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IMigrationCallback;
    :pswitch_577
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1374
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IMigrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v3

    .line 1375
    .local v3, "_arg1":Landroid/health/connect/aidl/IMigrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1376
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->finishMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V

    .line 1377
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1378
    goto/16 :goto_83e

    .line 1361
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IMigrationCallback;
    :pswitch_58e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1363
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IMigrationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v3

    .line 1364
    .restart local v3    # "_arg1":Landroid/health/connect/aidl/IMigrationCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1365
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->startMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V

    .line 1366
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1367
    goto/16 :goto_83e

    .line 1350
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IMigrationCallback;
    :pswitch_5a5
    sget-object v2, Landroid/health/connect/aidl/ActivityDatesRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/aidl/ActivityDatesRequestParcel;

    .line 1352
    .local v2, "_arg0":Landroid/health/connect/aidl/ActivityDatesRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IActivityDatesResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IActivityDatesResponseCallback;

    move-result-object v3

    .line 1353
    .local v3, "_arg1":Landroid/health/connect/aidl/IActivityDatesResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1354
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getActivityDates(Landroid/health/connect/aidl/ActivityDatesRequestParcel;Landroid/health/connect/aidl/IActivityDatesResponseCallback;)V

    .line 1355
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1356
    goto/16 :goto_83e

    .line 1339
    .end local v2    # "_arg0":Landroid/health/connect/aidl/ActivityDatesRequestParcel;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IActivityDatesResponseCallback;
    :pswitch_5c0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1341
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IAccessLogsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IAccessLogsResponseCallback;

    move-result-object v3

    .line 1342
    .local v3, "_arg1":Landroid/health/connect/aidl/IAccessLogsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1343
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->queryAccessLogs(Ljava/lang/String;Landroid/health/connect/aidl/IAccessLogsResponseCallback;)V

    .line 1344
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1345
    goto/16 :goto_83e

    .line 1328
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IAccessLogsResponseCallback;
    :pswitch_5d7
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1330
    .local v2, "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;

    move-result-object v3

    .line 1331
    .local v3, "_arg1":Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1332
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->queryAllRecordTypesInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;)V

    .line 1333
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1334
    goto/16 :goto_83e

    .line 1317
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;
    :pswitch_5f2
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1319
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/health/connect/aidl/IApplicationInfoResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IApplicationInfoResponseCallback;

    move-result-object v3

    .line 1320
    .local v3, "_arg1":Landroid/health/connect/aidl/IApplicationInfoResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1321
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getContributorApplicationsInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IApplicationInfoResponseCallback;)V

    .line 1322
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1323
    goto/16 :goto_83e

    .line 1307
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/IApplicationInfoResponseCallback;
    :pswitch_60d
    sget-object v2, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 1308
    .local v2, "_arg0":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1309
    invoke-virtual {p0, v2}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getRecordRetentionPeriodInDays(Landroid/os/UserHandle;)I

    move-result v3

    .line 1310
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1311
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1312
    goto/16 :goto_83e

    .line 1294
    .end local v2    # "_arg0":Landroid/os/UserHandle;
    .end local v3    # "_result":I
    :pswitch_624
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1296
    .local v2, "_arg0":I
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1298
    .local v3, "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1299
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1300
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->setRecordRetentionPeriodInDays(ILandroid/os/UserHandle;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1301
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1302
    goto/16 :goto_83e

    .line 1281
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_643
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1283
    .local v2, "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;

    .line 1285
    .local v3, "_arg1":Landroid/health/connect/aidl/UpdatePriorityRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1286
    .restart local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1287
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updatePriority(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpdatePriorityRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1288
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1289
    goto/16 :goto_83e

    .line 1268
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/UpdatePriorityRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_666
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1270
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1272
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IGetPriorityResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetPriorityResponseCallback;

    move-result-object v4

    .line 1273
    .local v4, "_arg2":Landroid/health/connect/aidl/IGetPriorityResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1274
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCurrentPriority(Landroid/content/AttributionSource;ILandroid/health/connect/aidl/IGetPriorityResponseCallback;)V

    .line 1275
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1276
    goto/16 :goto_83e

    .line 1255
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IGetPriorityResponseCallback;
    :pswitch_685
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1257
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 1259
    .local v3, "_arg1":Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1260
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1261
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->deleteUsingFilters(Landroid/content/AttributionSource;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1262
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1263
    goto/16 :goto_83e

    .line 1242
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_6a8
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1244
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/changelog/ChangeLogsRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/changelog/ChangeLogsRequest;

    .line 1246
    .local v3, "_arg1":Landroid/health/connect/changelog/ChangeLogsRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IChangeLogsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IChangeLogsResponseCallback;

    move-result-object v4

    .line 1247
    .local v4, "_arg2":Landroid/health/connect/aidl/IChangeLogsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1248
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getChangeLogs(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogsRequest;Landroid/health/connect/aidl/IChangeLogsResponseCallback;)V

    .line 1249
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1250
    goto/16 :goto_83e

    .line 1229
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/changelog/ChangeLogsRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IChangeLogsResponseCallback;
    :pswitch_6cb
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1231
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/changelog/ChangeLogTokenRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/changelog/ChangeLogTokenRequest;

    .line 1233
    .local v3, "_arg1":Landroid/health/connect/changelog/ChangeLogTokenRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IGetChangeLogTokenCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IGetChangeLogTokenCallback;

    move-result-object v4

    .line 1234
    .local v4, "_arg2":Landroid/health/connect/aidl/IGetChangeLogTokenCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1235
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getChangeLogToken(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogTokenRequest;Landroid/health/connect/aidl/IGetChangeLogTokenCallback;)V

    .line 1236
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1237
    goto/16 :goto_83e

    .line 1216
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/changelog/ChangeLogTokenRequest;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IGetChangeLogTokenCallback;
    :pswitch_6ee
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1218
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/RecordsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/RecordsParcel;

    .line 1220
    .local v3, "_arg1":Landroid/health/connect/aidl/RecordsParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IEmptyResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IEmptyResponseCallback;

    move-result-object v4

    .line 1221
    .local v4, "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1222
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->updateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1223
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1224
    goto/16 :goto_83e

    .line 1203
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/RecordsParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IEmptyResponseCallback;
    :pswitch_711
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1205
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 1207
    .local v3, "_arg1":Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    move-result-object v4

    .line 1208
    .local v4, "_arg2":Landroid/health/connect/aidl/IReadRecordsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1209
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->readRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V

    .line 1210
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1211
    goto/16 :goto_83e

    .line 1190
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/ReadRecordsRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IReadRecordsResponseCallback;
    :pswitch_734
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1192
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/AggregateDataRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/AggregateDataRequestParcel;

    .line 1194
    .local v3, "_arg1":Landroid/health/connect/aidl/AggregateDataRequestParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IAggregateRecordsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;

    move-result-object v4

    .line 1195
    .local v4, "_arg2":Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1196
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->aggregateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/AggregateDataRequestParcel;Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V

    .line 1197
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1198
    goto/16 :goto_83e

    .line 1177
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/AggregateDataRequestParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;
    :pswitch_757
    sget-object v2, Landroid/content/AttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/AttributionSource;

    .line 1179
    .restart local v2    # "_arg0":Landroid/content/AttributionSource;
    sget-object v3, Landroid/health/connect/aidl/RecordsParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/aidl/RecordsParcel;

    .line 1181
    .local v3, "_arg1":Landroid/health/connect/aidl/RecordsParcel;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/health/connect/aidl/IInsertRecordsResponseCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/health/connect/aidl/IInsertRecordsResponseCallback;

    move-result-object v4

    .line 1182
    .local v4, "_arg2":Landroid/health/connect/aidl/IInsertRecordsResponseCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1183
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->insertRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V

    .line 1184
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1185
    goto/16 :goto_83e

    .line 1165
    .end local v2    # "_arg0":Landroid/content/AttributionSource;
    .end local v3    # "_arg1":Landroid/health/connect/aidl/RecordsParcel;
    .end local v4    # "_arg2":Landroid/health/connect/aidl/IInsertRecordsResponseCallback;
    :pswitch_77a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1167
    .local v2, "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1168
    .local v3, "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1169
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getHistoricalAccessStartDateInMilliseconds(Ljava/lang/String;Landroid/os/UserHandle;)J

    move-result-wide v4

    .line 1170
    .local v4, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1171
    invoke-virtual {p3, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 1172
    goto/16 :goto_83e

    .line 1150
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_result":J
    :pswitch_795
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1152
    .restart local v2    # "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1154
    .restart local v3    # "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v4

    .line 1156
    .local v4, "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v5

    .line 1157
    .local v5, "_arg3":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1158
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->setHealthPermissionsUserFixedFlagValue(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;Z)V

    .line 1159
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1160
    goto/16 :goto_83e

    .line 1136
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "_arg3":Z
    :pswitch_7b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1138
    .restart local v2    # "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1140
    .restart local v3    # "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v4

    .line 1141
    .restart local v4    # "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1142
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;

    move-result-object v5

    .line 1143
    .local v5, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1144
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 1145
    goto :goto_83e

    .line 1124
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "_result":Ljava/util/Map;
    :pswitch_7d2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1126
    .restart local v2    # "_arg0":Ljava/lang/String;
    sget-object v3, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1127
    .restart local v3    # "_arg1":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1128
    invoke-virtual {p0, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v4

    .line 1129
    .local v4, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1130
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1131
    goto :goto_83e

    .line 1111
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Landroid/os/UserHandle;
    .end local v4    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_7ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1113
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1115
    .local v3, "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserHandle;

    .line 1116
    .local v4, "_arg2":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1117
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 1118
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1119
    goto :goto_83e

    .line 1096
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/os/UserHandle;
    :pswitch_806
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1098
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1100
    .restart local v3    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 1102
    .local v4, "_arg2":Ljava/lang/String;
    sget-object v5, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    .line 1103
    .local v5, "_arg3":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1104
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->revokeHealthPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 1105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1106
    goto :goto_83e

    .line 1083
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_arg3":Landroid/os/UserHandle;
    :pswitch_824
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1085
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1087
    .restart local v3    # "_arg1":Ljava/lang/String;
    sget-object v4, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserHandle;

    .line 1088
    .local v4, "_arg2":Landroid/os/UserHandle;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1089
    invoke-virtual {p0, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 1090
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1091
    nop

    .line 1959
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_arg2":Landroid/os/UserHandle;
    :goto_83e
    return v1

    nop

    :pswitch_data_840
    .packed-switch 0x1
        :pswitch_824
        :pswitch_806
        :pswitch_7ec
        :pswitch_7d2
        :pswitch_7b4
        :pswitch_795
        :pswitch_77a
        :pswitch_757
        :pswitch_734
        :pswitch_711
        :pswitch_6ee
        :pswitch_6cb
        :pswitch_6a8
        :pswitch_685
        :pswitch_666
        :pswitch_643
        :pswitch_624
        :pswitch_60d
        :pswitch_5f2
        :pswitch_5d7
        :pswitch_5c0
        :pswitch_5a5
        :pswitch_58e
        :pswitch_577
        :pswitch_558
        :pswitch_53d
        :pswitch_51a
        :pswitch_4ff
        :pswitch_4ec
        :pswitch_4d9
        :pswitch_4ca
        :pswitch_4b7
        :pswitch_4a4
        :pswitch_489
        :pswitch_472
        :pswitch_457
        :pswitch_43c
        :pswitch_42d
        :pswitch_412
        :pswitch_3ef
        :pswitch_3d4
        :pswitch_3b1
        :pswitch_392
        :pswitch_36f
        :pswitch_350
        :pswitch_32d
        :pswitch_30c
        :pswitch_2e9
        :pswitch_2c8
        :pswitch_2a5
        :pswitch_292
        :pswitch_27b
        :pswitch_268
        :pswitch_24d
        :pswitch_236
        :pswitch_21d
        :pswitch_20a
        :pswitch_1f7
        :pswitch_1e4
        :pswitch_1d1
        :pswitch_1ae
        :pswitch_18b
        :pswitch_152
        :pswitch_137
        :pswitch_124
        :pswitch_10d
        :pswitch_ec
        :pswitch_c5
        :pswitch_9e
        :pswitch_7b
        :pswitch_54
        :pswitch_39
        :pswitch_1e
    .end packed-switch
.end method
