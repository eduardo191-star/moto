.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/os/IBinder;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/net/wifi/IDppCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;ILandroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$2:Landroid/os/IBinder;

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$4:I

    iput-object p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$5:Landroid/net/wifi/IDppCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$2:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$4:I

    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda190;->f$5:Landroid/net/wifi/IDppCallback;

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$daOKPcoLSlvazWHK4VXarRwNcq4(Lcom/android/server/wifi/WifiServiceImpl;ILandroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V

    return-void
.end method
