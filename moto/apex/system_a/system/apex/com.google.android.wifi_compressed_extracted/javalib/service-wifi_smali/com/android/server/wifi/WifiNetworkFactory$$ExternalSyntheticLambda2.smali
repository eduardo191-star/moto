.class public final synthetic Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Landroid/net/wifi/ScanResult;

    check-cast p2, Landroid/net/wifi/ScanResult;

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->$r8$lambda$g2hvvNtoLN7Rsu3WC90IxjnYOpE(Landroid/net/wifi/ScanResult;Landroid/net/wifi/ScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0
.end method
