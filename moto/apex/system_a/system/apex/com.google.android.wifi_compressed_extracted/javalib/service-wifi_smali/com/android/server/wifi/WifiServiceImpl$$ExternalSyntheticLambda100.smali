.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$3:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda100;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$IKcmMitET_Fqqb2G946e5xOQw64(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
