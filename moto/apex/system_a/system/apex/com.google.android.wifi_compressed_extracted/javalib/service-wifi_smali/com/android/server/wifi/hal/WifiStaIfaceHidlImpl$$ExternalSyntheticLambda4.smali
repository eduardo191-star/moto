.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->$r8$lambda$qYRK9OTqT30U8D8oCgYMEpHF6e8(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
