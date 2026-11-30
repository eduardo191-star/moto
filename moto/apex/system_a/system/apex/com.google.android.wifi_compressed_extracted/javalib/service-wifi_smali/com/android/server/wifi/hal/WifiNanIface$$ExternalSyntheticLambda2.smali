.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

.field public final synthetic f$11:B

.field public final synthetic f$12:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/net/MacAddress;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Z

.field public final synthetic f$8:[B

.field public final synthetic f$9:Lcom/android/server/wifi/aware/Capabilities;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)V
    .registers 14

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$1:S

    iput p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$3:I

    iput p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$4:I

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$5:Landroid/net/MacAddress;

    iput-object p7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$6:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$7:Z

    iput-object p9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$8:[B

    iput-object p10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$9:Lcom/android/server/wifi/aware/Capabilities;

    iput-object p11, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    iput-byte p12, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$11:B

    iput-boolean p13, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$12:Z

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$1:S

    iget v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$3:I

    iget v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$4:I

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$5:Landroid/net/MacAddress;

    iget-object v6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$6:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$7:Z

    iget-object v8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$8:[B

    iget-object v9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$9:Lcom/android/server/wifi/aware/Capabilities;

    iget-object v10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    iget-byte v11, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$11:B

    iget-boolean v12, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;->f$12:Z

    invoke-static/range {v0 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$nKPNFx01frFCDZY4ElOlOtXc3j8(Lcom/android/server/wifi/hal/WifiNanIface;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
