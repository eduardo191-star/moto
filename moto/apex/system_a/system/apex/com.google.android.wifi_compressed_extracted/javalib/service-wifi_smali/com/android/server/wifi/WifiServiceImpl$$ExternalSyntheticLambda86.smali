.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

.field public final synthetic f$2:Landroid/net/wifi/IListListener;

.field public final synthetic f$3:Landroid/os/IBinder;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$2:Landroid/net/wifi/IListListener;

    iput-object p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$3:Landroid/os/IBinder;

    iput p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$1:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$2:Landroid/net/wifi/IListListener;

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$3:Landroid/os/IBinder;

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda86;->f$4:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$-DIvJTvk0VuAcb4Q1r1vymceptA(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V

    return-void
.end method
