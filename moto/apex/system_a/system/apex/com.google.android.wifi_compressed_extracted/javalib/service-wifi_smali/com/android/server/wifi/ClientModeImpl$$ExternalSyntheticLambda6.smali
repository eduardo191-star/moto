.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ClientModeImpl;

.field public final synthetic f$1:Landroid/net/wifi/SecurityParams;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/SecurityParams;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;->f$1:Landroid/net/wifi/SecurityParams;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda6;->f$1:Landroid/net/wifi/SecurityParams;

    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$ZTIh_m9A1dAxcyxWOrOBOr1idQI(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/SecurityParams;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
