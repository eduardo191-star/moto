.class public final synthetic Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->$r8$lambda$_Gjk9UXRJsO5onvVYI87_5NIcpA(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/blerssi/BleRssiConfig;

    move-result-object p0

    return-object p0
.end method
