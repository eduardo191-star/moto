.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIface;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/wifi/hal/WifiStaIface;

    iget p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;->f$1:I

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->$r8$lambda$_ih0i8N0JYQbQffxwdsaNBxZ7vo(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
