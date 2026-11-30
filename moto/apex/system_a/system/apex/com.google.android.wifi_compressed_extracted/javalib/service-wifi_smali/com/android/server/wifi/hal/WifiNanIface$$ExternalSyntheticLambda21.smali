.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:Lcom/android/server/wifi/hal/WifiNanIface$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;->f$1:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;->f$1:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$tg_GKixomci1S3MdyNCHDMtd0IY(Lcom/android/server/wifi/hal/WifiNanIface;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
