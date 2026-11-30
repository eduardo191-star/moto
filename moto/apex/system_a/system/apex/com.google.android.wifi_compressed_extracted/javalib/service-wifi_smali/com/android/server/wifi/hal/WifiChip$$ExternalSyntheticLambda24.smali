.class public final synthetic Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChip;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiChip;->$r8$lambda$MOyz8j1cIGkK2kexcWUJ9gaN98g(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method
