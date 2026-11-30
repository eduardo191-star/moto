.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:Lcom/android/server/wifi/hal/WifiStaIface$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;->f$1:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;->f$1:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$P17f6y_iDR6uGvMjUW3X1X6qZ6w(Lcom/android/server/wifi/hal/WifiStaIface;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
