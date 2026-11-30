.class public final synthetic Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/x/ranging/com/google/common/collect/BiMap;


# direct methods
.method public synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
