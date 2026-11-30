.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

.field public final synthetic f$2:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$2:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda151;->f$2:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$YUIxBTP5oo8gezCjHV8znvMFXHA(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
