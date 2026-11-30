.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$1:Z

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$1:Z

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$F51o357_1D9ikjq0XZvfRWY62Hk(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;)V

    return-void
.end method
