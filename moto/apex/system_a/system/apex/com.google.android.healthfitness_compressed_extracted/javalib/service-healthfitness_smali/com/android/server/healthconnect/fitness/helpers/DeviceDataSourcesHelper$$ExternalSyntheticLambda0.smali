.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->getDataType()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
