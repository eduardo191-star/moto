.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IPnoScanResultsCallback;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/os/IBinder;

.field public final synthetic f$5:Ljava/util/List;

.field public final synthetic f$6:[I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IPnoScanResultsCallback;ILjava/lang/String;Landroid/os/IBinder;Ljava/util/List;[I)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$1:Landroid/net/wifi/IPnoScanResultsCallback;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$4:Landroid/os/IBinder;

    iput-object p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$5:Ljava/util/List;

    iput-object p7, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$6:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$1:Landroid/net/wifi/IPnoScanResultsCallback;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$4:Landroid/os/IBinder;

    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$5:Ljava/util/List;

    iget-object v6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda47;->f$6:[I

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$JboUQFrK4VdVqH7KrkhM0VNMuKk(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IPnoScanResultsCallback;ILjava/lang/String;Landroid/os/IBinder;Ljava/util/List;[I)V

    return-void
.end method
