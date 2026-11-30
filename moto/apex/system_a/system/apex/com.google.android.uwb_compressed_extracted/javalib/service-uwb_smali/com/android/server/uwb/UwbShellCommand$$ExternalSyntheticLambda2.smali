.class public final synthetic Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbShellCommand;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbShellCommand;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbShellCommand;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbShellCommand;

    invoke-static {p0}, Lcom/android/server/uwb/UwbShellCommand;->$r8$lambda$DdsmCyX_i9xb6pwrO-TSV5PMT7g(Lcom/android/server/uwb/UwbShellCommand;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
