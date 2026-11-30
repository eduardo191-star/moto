.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda58;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$OEXg4xpvA34fs6aJ1wFYoRTKYi8(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;)Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    move-result-object p0

    return-object p0
.end method
