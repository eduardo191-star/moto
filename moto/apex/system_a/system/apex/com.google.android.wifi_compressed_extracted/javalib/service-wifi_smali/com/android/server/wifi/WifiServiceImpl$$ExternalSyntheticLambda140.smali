.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IActionListener;

.field public final synthetic f$2:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IActionListener;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$1:Landroid/net/wifi/IActionListener;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$2:Landroid/net/wifi/WifiConfiguration;

    iput p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$1:Landroid/net/wifi/IActionListener;

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$2:Landroid/net/wifi/WifiConfiguration;

    iget v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$3:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda140;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$BFb1fO7-OpZ_CoZSW0D3_QdUUiY(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IActionListener;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V

    return-void
.end method
