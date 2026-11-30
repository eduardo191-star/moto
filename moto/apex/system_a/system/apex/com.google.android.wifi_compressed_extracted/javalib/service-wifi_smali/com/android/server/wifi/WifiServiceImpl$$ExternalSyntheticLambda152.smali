.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IActionListener;

.field public final synthetic f$2:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IActionListener;Landroid/net/wifi/WifiConfiguration;IIILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$1:Landroid/net/wifi/IActionListener;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$2:Landroid/net/wifi/WifiConfiguration;

    iput p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$3:I

    iput p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$4:I

    iput p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$5:I

    iput-object p7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$7:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$1:Landroid/net/wifi/IActionListener;

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$2:Landroid/net/wifi/WifiConfiguration;

    iget v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$3:I

    iget v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$4:I

    iget v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$5:I

    iget-object v6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda152;->f$7:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$fsWLv5O8Nm_axT-sg09F6jYl04o(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IActionListener;Landroid/net/wifi/WifiConfiguration;IIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
