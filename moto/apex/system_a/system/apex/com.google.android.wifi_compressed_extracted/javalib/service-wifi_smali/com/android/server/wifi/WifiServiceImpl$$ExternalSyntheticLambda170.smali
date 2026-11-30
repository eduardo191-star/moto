.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/os/IBinder;

.field public final synthetic f$4:Landroid/os/WorkSource;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;Landroid/os/IBinder;Landroid/os/WorkSource;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$3:Landroid/os/IBinder;

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$4:Landroid/os/WorkSource;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$3:Landroid/os/IBinder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda170;->f$4:Landroid/os/WorkSource;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$vWhDERbtZj7zuShpysSe5P_OP8Y(Lcom/android/server/wifi/WifiServiceImpl;ILjava/lang/String;Landroid/os/IBinder;Landroid/os/WorkSource;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
