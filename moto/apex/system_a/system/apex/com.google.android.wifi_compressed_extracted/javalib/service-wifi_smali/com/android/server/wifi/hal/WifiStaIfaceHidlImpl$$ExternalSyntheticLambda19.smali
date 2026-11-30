.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->$r8$lambda$LusIymMrSg5f2rsLCyBalHj9wLM(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method
