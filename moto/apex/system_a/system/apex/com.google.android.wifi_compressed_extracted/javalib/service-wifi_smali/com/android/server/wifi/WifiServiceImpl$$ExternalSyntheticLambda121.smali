.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$1:Landroid/net/wifi/WifiConfiguration;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$4:Z

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$1:Landroid/net/wifi/WifiConfiguration;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$3:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda121;->f$4:Z

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$W7446xmn4P6EHpqvYRKsXEvJhdE(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p0

    return-object p0
.end method
