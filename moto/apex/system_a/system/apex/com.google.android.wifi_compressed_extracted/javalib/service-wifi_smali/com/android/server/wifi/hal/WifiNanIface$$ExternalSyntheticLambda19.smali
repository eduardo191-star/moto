.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$2:I

.field public final synthetic f$3:Z

.field public final synthetic f$4:B

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SIZBI)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$1:S

    iput p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$2:I

    iput-boolean p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$3:Z

    iput-byte p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$4:B

    iput p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$5:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$1:S

    iget v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$2:I

    iget-boolean v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$3:Z

    iget-byte v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$4:B

    iget v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;->f$5:I

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$kQK0yAtMokp7vzDVTvx6XR4oe44(Lcom/android/server/wifi/hal/WifiNanIface;SIZBI)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
