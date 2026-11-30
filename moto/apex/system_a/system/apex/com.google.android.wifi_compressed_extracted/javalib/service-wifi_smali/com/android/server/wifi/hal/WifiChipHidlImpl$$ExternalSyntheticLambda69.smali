.class public final synthetic Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$2:Z

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$1:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->$r8$lambda$NvTGejqUV_jUAcP9KjTGZuEdNGA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
