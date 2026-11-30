.class public final synthetic Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/wifi/rtt/RangingRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILandroid/net/wifi/rtt/RangingRequest;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$2:Landroid/net/wifi/rtt/RangingRequest;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;->f$2:Landroid/net/wifi/rtt/RangingRequest;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->$r8$lambda$q_dx-S-HGFDom-ScSdrx7GbZ3R4(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
