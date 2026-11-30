.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;->f$1:Z

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$5ZMXyqLrMeiUEUaIzpub5cODCrI(Lcom/android/server/wifi/WifiShellCommand;Z)V

    return-void
.end method
