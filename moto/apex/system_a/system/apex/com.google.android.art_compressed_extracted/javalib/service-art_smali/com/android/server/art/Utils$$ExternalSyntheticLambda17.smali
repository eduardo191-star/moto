.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/pm/pkg/PackageUserState;

    invoke-static {p1}, Lcom/android/server/art/Utils;->$r8$lambda$FJXW4elvnghed43cl7XrFKqeq0E(Lcom/android/server/pm/pkg/PackageUserState;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method
