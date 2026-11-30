.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

.field public final synthetic f$1:S

.field public final synthetic f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/net/MacAddress;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Z

.field public final synthetic f$8:[B

.field public final synthetic f$9:Lcom/android/server/wifi/aware/Capabilities;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V
    .registers 12

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$1:S

    iput p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$3:I

    iput p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$4:I

    iput-object p6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$5:Landroid/net/MacAddress;

    iput-object p7, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$7:Z

    iput-object p9, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$8:[B

    iput-object p10, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$9:Lcom/android/server/wifi/aware/Capabilities;

    iput-object p11, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$1:S

    iget v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$2:I

    iget v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$3:I

    iget v4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$4:I

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$5:Landroid/net/MacAddress;

    iget-object v6, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$7:Z

    iget-object v8, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$8:[B

    iget-object v9, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$9:Lcom/android/server/wifi/aware/Capabilities;

    iget-object v10, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda11;->f$10:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-static/range {v0 .. v10}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->$r8$lambda$vG0vfp80f30Vq3HkQIitGg8vLP0(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
