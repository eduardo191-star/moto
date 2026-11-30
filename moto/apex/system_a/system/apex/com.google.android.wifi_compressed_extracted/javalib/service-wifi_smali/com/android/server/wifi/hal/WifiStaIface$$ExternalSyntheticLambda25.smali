.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:I

.field public final synthetic f$2:[B

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/net/MacAddress;

.field public final synthetic f$5:Landroid/net/MacAddress;

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$2:[B

    iput p4, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$4:Landroid/net/MacAddress;

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$5:Landroid/net/MacAddress;

    iput p7, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$6:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$2:[B

    iget v3, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$3:I

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$4:Landroid/net/MacAddress;

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$5:Landroid/net/MacAddress;

    iget v6, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;->f$6:I

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$eaoiFVASz5abvoeP3IzlazqHP48(Lcom/android/server/wifi/hal/WifiStaIface;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
