.class public final synthetic Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;->$r8$lambda$ziqUR4cd0Q_CUBl31x6fpZbU7ns(Lcom/android/server/wifi/hal/WifiApIfaceHidlImpl;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method
