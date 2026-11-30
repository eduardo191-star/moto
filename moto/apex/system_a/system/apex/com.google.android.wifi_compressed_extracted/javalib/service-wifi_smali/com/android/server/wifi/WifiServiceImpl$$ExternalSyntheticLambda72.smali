.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda72;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda72;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda72;->f$1:Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda72;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda72;->f$1:Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$uSnmGgNOU-gLZf24EeLFTbJNg58(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
