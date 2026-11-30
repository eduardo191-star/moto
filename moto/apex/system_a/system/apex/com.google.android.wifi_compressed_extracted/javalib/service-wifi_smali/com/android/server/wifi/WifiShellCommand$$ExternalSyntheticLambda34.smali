.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Ljava/util/concurrent/ArrayBlockingQueue;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;->f$1:Ljava/util/concurrent/ArrayBlockingQueue;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;->f$1:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$DxFIsK0ur7jng4SvuzQ4yY6fOgo(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    return-void
.end method
