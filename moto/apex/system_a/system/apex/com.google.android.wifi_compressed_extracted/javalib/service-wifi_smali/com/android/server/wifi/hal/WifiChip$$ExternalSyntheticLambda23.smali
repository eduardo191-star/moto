.class public final synthetic Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChip;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$1:Ljava/util/List;

    iput-boolean p3, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$2:Z

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$1:Ljava/util/List;

    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiChip;->$r8$lambda$hPugMG8LfVgMQqQ0lCNFC0VOExI(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method
