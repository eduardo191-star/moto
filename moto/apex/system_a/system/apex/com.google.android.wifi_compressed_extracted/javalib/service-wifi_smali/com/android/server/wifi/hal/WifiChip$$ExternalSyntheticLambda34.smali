.class public final synthetic Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChip;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChip;III)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$3:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iget v1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$2:I

    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/hal/WifiChip;->$r8$lambda$7OFt4DFo90SEQWPCfnLwyiFlJjI(Lcom/android/server/wifi/hal/WifiChip;III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
