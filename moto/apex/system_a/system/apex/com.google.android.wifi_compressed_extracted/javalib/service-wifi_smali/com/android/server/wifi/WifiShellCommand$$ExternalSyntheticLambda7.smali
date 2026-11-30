.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Landroid/util/Pair;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;->f$1:Landroid/util/Pair;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;->f$1:Landroid/util/Pair;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$sS4dx3YDD-iPmuJcnnDoIudHriw(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V

    return-void
.end method
