.class public final synthetic Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/uwb/UwbAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbAdapter;->$r8$lambda$REnWEdKLS6HnBc_hVBXka0WQvy8(Lcom/android/server/ranging/uwb/UwbAdapter;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
