.class public final synthetic Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/uwb/UwbAdapter;

.field public final synthetic f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda10;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    invoke-static {v0, p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->$r8$lambda$s6ICCWyTMAMHKeV2HzIVb6W7QUM(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
