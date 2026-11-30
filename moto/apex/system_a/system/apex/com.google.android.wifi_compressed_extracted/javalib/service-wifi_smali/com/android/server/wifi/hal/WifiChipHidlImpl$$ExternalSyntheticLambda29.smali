.class public final synthetic Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;III)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$3:I

    iput p5, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$4:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$2:I

    iget v3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$3:I

    iget p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;->f$4:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->$r8$lambda$GIj3HJHzEL4KpNZvJmMvJx84ZGE(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
