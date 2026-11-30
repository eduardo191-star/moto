.class public final synthetic Lcom/android/server/art/prereboot/PreRebootStatsReporter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    invoke-static {p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->$r8$lambda$QVypAbGJwB0JfZASHGKWy4eyBYo(Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;)Z

    move-result p0

    return p0
.end method
