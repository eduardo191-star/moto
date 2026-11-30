.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/os/IBinder;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I

.field public final synthetic f$6:I

.field public final synthetic f$7:Landroid/net/wifi/IDppCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$3:Landroid/os/IBinder;

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$4:Ljava/lang/String;

    iput p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$5:I

    iput p7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$6:I

    iput-object p8, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$7:Landroid/net/wifi/IDppCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$3:Landroid/os/IBinder;

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$4:Ljava/lang/String;

    iget v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$5:I

    iget v6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$6:I

    iget-object v7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda110;->f$7:Landroid/net/wifi/IDppCallback;

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$3PSBzyGVipqOaTt70kVmtytpJO4(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V

    return-void
.end method
