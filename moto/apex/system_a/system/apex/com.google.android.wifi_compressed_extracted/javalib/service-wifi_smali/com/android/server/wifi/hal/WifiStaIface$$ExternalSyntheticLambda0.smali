.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$qNKEkaxOUvVcQ5J_u7Rfep_BRX0(Lcom/android/server/wifi/hal/WifiStaIface;)Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method
