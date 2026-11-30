.class public final synthetic Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChip;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChip;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;->f$1:I

    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiChip;->$r8$lambda$75otPOnwMnK4xbnp5k-8_T2qZ0o(Lcom/android/server/wifi/hal/WifiChip;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
