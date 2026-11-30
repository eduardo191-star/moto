.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

.field public final synthetic f$2:Ljava/util/concurrent/ArrayBlockingQueue;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$2:Ljava/util/concurrent/ArrayBlockingQueue;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-object v1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;->f$2:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$HuWhp3sCqBSDhvPIX-zXDtXjlxA(Lcom/android/server/wifi/WifiShellCommand;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V

    return-void
.end method
