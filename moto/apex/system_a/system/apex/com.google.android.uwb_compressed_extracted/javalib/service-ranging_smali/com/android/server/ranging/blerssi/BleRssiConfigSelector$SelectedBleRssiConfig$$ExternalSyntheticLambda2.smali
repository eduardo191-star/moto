.class public final synthetic Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/ranging/RangingDevice;


# direct methods
.method public synthetic constructor <init>(Landroid/ranging/RangingDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda2;->f$0:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda2;->f$0:Landroid/ranging/RangingDevice;

    check-cast p1, Landroid/ranging/oob/DeviceHandle;

    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->$r8$lambda$YctayB-xJRujOqy2-bx8x0KZA-c(Landroid/ranging/RangingDevice;Landroid/ranging/oob/DeviceHandle;)Z

    move-result p0

    return p0
.end method
