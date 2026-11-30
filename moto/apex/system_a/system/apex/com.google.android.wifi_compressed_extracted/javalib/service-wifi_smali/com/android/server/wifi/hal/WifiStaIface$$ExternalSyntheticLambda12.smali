.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;Ljava/util/List;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;->f$2:Ljava/util/List;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$d4doy2JBl2AiCzp-hD99lcjJZ8s(Lcom/android/server/wifi/hal/WifiStaIface;Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
