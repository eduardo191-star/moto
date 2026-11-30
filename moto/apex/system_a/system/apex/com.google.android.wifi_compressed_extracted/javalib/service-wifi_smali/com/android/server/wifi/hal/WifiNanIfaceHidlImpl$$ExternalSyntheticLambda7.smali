.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

.field public final synthetic f$1:S

.field public final synthetic f$2:B

.field public final synthetic f$3:Landroid/net/wifi/aware/SubscribeConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/SubscribeConfig;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$1:S

    iput-byte p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$2:B

    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$3:Landroid/net/wifi/aware/SubscribeConfig;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$1:S

    iget-byte v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$2:B

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl$$ExternalSyntheticLambda7;->f$3:Landroid/net/wifi/aware/SubscribeConfig;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;->$r8$lambda$5meeUK5u853EgDB28W6M7s3pO3E(Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;SBLandroid/net/wifi/aware/SubscribeConfig;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
