.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/net/wifi/IMapListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;ZLandroid/net/wifi/IMapListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$1:Z

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$2:Landroid/net/wifi/IMapListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$1:Z

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda123;->f$2:Landroid/net/wifi/IMapListener;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$3v1Gh0-R28rFcAtRD_RdjXzDBNg(Lcom/android/server/wifi/WifiServiceImpl;ZLandroid/net/wifi/IMapListener;)V

    return-void
.end method
