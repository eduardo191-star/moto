.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/MacAddress;

.field public final synthetic f$4:I

.field public final synthetic f$5:[B

.field public final synthetic f$6:B

.field public final synthetic f$7:Z

.field public final synthetic f$8:[B

.field public final synthetic f$9:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;I[BBZ[B[B)V
    .registers 11

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$1:S

    iput p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$3:Landroid/net/MacAddress;

    iput p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$4:I

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$5:[B

    iput-byte p7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$6:B

    iput-boolean p8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$7:Z

    iput-object p9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$8:[B

    iput-object p10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$9:[B

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$1:S

    iget v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$3:Landroid/net/MacAddress;

    iget v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$4:I

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$5:[B

    iget-byte v6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$6:B

    iget-boolean v7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$7:Z

    iget-object v8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$8:[B

    iget-object v9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;->f$9:[B

    invoke-static/range {v0 .. v9}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$C7SHe2eD51hp8Ucgs0-RJg51IKU(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;I[BBZ[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
