.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;S)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;->f$1:S

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short p0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;->f$1:S

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$c69SuVTWiV4HZbQ7tGbXhyM90XY(Lcom/android/server/wifi/hal/WifiNanIface;S)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
