.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl$8;

.field public final synthetic f$1:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl$8;Landroid/os/UserHandle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiServiceImpl$8;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;->f$1:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiServiceImpl$8;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;->f$1:Landroid/os/UserHandle;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$8;->$r8$lambda$YjdoQarHp_8-XM1Z6nqF5B8IBEM(Lcom/android/server/wifi/WifiServiceImpl$8;Landroid/os/UserHandle;)V

    return-void
.end method
