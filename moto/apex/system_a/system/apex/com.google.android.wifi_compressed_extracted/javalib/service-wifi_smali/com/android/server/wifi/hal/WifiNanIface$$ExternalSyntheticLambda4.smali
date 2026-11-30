.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$10:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/MacAddress;

.field public final synthetic f$4:[B

.field public final synthetic f$5:Z

.field public final synthetic f$6:I

.field public final synthetic f$7:[B

.field public final synthetic f$8:Ljava/lang/String;

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)V
    .registers 12

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$1:S

    iput p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$3:Landroid/net/MacAddress;

    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$4:[B

    iput-boolean p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$5:Z

    iput p7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$6:I

    iput-object p8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$7:[B

    iput-object p9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$8:Ljava/lang/String;

    iput p10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$9:I

    iput p11, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$10:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$1:S

    iget v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$3:Landroid/net/MacAddress;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$4:[B

    iget-boolean v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$5:Z

    iget v6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$6:I

    iget-object v7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$7:[B

    iget-object v8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$8:Ljava/lang/String;

    iget v9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$9:I

    iget v10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;->f$10:I

    invoke-static/range {v0 .. v10}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$29IDhhZg_nlDMY8X2_A4JwbrEf8(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
