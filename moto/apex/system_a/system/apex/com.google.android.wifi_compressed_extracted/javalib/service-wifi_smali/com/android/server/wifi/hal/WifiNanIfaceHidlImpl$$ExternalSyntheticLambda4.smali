.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

.field public final synthetic f$1:S

.field public final synthetic f$2:B

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/net/MacAddress;

.field public final synthetic f$5:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBILandroid/net/MacAddress;[B)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$1:S

    iput-byte p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$2:B

    iput p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$4:Landroid/net/MacAddress;

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$5:[B

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$1:S

    iget-byte v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$2:B

    iget v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$3:I

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$4:Landroid/net/MacAddress;

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda4;->f$5:[B

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->$r8$lambda$qJTwLnAKTFmdhmdy_d-57kvC9ow(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBILandroid/net/MacAddress;[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
