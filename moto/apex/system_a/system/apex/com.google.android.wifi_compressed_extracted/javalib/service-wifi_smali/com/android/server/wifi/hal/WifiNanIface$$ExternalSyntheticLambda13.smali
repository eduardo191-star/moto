.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$2:B

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/net/MacAddress;

.field public final synthetic f$5:[B

.field public final synthetic f$6:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SBILandroid/net/MacAddress;[B[B)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$1:S

    iput-byte p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$2:B

    iput p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$4:Landroid/net/MacAddress;

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$5:[B

    iput-object p7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$6:[B

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$1:S

    iget-byte v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$2:B

    iget v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$3:I

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$4:Landroid/net/MacAddress;

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$5:[B

    iget-object v6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;->f$6:[B

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$Dhng25wVXmHXNZObTrwwdufXkII(Lcom/android/server/wifi/hal/WifiNanIface;SBILandroid/net/MacAddress;[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
