.class public final synthetic Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ScanResultMatchInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ScanResultMatchInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/ScanResultMatchInfo;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/ScanResultMatchInfo;

    check-cast p1, Landroid/net/wifi/ScanResult;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->$r8$lambda$uvJAryrWzCyJ0vlDuPG6zoz_sWE(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method
