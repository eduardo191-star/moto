.class public final synthetic Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChip;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChip;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda49;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda49;->f$0:Lcom/android/server/wifi/hal/WifiChip;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChip;->$r8$lambda$_T5pAH3X1l3EPkAsPT_wmFUf98Q(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    move-result-object p0

    return-object p0
.end method
