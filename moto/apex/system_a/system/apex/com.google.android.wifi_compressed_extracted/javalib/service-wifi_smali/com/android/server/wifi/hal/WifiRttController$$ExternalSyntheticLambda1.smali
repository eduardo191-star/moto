.class public final synthetic Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiRttController;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hal/WifiRttController;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/hal/WifiRttController;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiRttController;->$r8$lambda$DkOwcuZm5TKOrSeQsZlv3SgBNHk(Lcom/android/server/wifi/hal/WifiRttController;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object p0

    return-object p0
.end method
