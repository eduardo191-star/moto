.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$2:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$1:I

    iget p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$QR-LRuB1icVGwAW22BZd41WQ6z4(Lcom/android/server/wifi/hal/WifiStaIface;II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
