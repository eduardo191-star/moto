.class public final synthetic Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiRttController;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttController;ILjava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiRttController;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiRttController;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttController$$ExternalSyntheticLambda0;->f$2:Ljava/util/ArrayList;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiRttController;->$r8$lambda$Iwlfn4j_nSpTf7gU1UoxFyM6xjQ(Lcom/android/server/wifi/hal/WifiRttController;ILjava/util/ArrayList;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
