.class public final synthetic Lcom/android/server/wm/Task$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:[Lcom/android/server/wm/WindowState;


# direct methods
.method public synthetic constructor <init>(Z[Lcom/android/server/wm/WindowState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/android/server/wm/Task$$ExternalSyntheticLambda37;->f$0:Z

    iput-object p2, p0, Lcom/android/server/wm/Task$$ExternalSyntheticLambda37;->f$1:[Lcom/android/server/wm/WindowState;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-boolean v0, p0, Lcom/android/server/wm/Task$$ExternalSyntheticLambda37;->f$0:Z

    iget-object v1, p0, Lcom/android/server/wm/Task$$ExternalSyntheticLambda37;->f$1:[Lcom/android/server/wm/WindowState;

    check-cast p1, Lcom/android/server/wm/ActivityRecord;

    invoke-static {v0, v1, p1}, Lcom/android/server/wm/Task;->$r8$lambda$I7ydi44sluF8doMZIBCEBCLzD20(Z[Lcom/android/server/wm/WindowState;Lcom/android/server/wm/ActivityRecord;)Z

    move-result p1

    return p1
.end method
