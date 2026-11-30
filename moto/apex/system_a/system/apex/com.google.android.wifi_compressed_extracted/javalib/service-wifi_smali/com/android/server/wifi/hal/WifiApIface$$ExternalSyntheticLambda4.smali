.class public final synthetic Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiApIface;

.field public final synthetic f$1:Landroid/net/MacAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiApIface;Landroid/net/MacAddress;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiApIface;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;->f$1:Landroid/net/MacAddress;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiApIface;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIface$$ExternalSyntheticLambda4;->f$1:Landroid/net/MacAddress;

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiApIface;->$r8$lambda$u-TxaT7B17MQCZQxPUwf8b-UxjY(Lcom/android/server/wifi/hal/WifiApIface;Landroid/net/MacAddress;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
