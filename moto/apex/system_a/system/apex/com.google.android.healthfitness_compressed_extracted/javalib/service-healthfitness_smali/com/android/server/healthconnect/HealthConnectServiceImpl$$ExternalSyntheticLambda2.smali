.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->$r8$classId:I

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
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_30

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 9
    .line 10
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p1, p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :pswitch_14
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 24
    .line 25
    check-cast p1, Ljava/util/Map$Entry;

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 28
    .line 29
    .line 30
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    check-cast p0, Ljava/lang/String;

    .line 35
    .line 36
    return-object p0

    .line 37
    :pswitch_24
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 38
    .line 39
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 40
    .line 41
    check-cast p1, Landroid/health/connect/device/DeviceDataAdvertisement;

    .line 42
    .line 43
    invoke-virtual {v0, p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$advertiseDeviceDataSources$60(Ljava/lang/String;Landroid/health/connect/device/DeviceDataAdvertisement;)Landroid/health/connect/device/DeviceDataAdvertisement;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    nop

    .line 49
    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_24
        :pswitch_14
    .end packed-switch
.end method
