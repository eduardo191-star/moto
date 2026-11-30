.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;III)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$3:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$2:I

    iget p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$sIWEmcdrtLY2uRXx0XxtqWLTeyA(Lcom/android/server/wifi/hal/WifiStaIface;III)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
