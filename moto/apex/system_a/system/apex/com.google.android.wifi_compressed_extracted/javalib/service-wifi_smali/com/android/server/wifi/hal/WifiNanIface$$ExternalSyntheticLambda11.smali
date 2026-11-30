.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$1:S

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$1:S

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$FiZ2bR9vgXtgkfzseqxDiCMxbCI(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
