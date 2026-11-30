.class public final synthetic Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/hal/WifiChip$Response;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$2:Lcom/android/server/wifi/hal/WifiChip$Response;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;->f$2:Lcom/android/server/wifi/hal/WifiChip$Response;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->$r8$lambda$A8kAZUIlXVlYzJiYMi3pQYqBBJo(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method
