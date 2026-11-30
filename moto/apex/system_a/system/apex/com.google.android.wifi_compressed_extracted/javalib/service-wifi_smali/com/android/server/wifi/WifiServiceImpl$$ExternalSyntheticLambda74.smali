.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/wifi/IActionListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;IILandroid/net/wifi/IActionListener;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$3:Landroid/net/wifi/IActionListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda74;->f$3:Landroid/net/wifi/IActionListener;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$bpevYDRxQsY-8YD_LNJMryRNr1U(Lcom/android/server/wifi/WifiServiceImpl;IILandroid/net/wifi/IActionListener;)V

    return-void
.end method
