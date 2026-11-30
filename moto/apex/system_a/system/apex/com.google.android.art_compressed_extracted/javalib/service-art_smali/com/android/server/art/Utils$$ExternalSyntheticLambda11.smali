.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/pm/pkg/PackageState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/pm/pkg/PackageState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/pm/pkg/PackageState;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/pm/pkg/PackageState;

    check-cast p1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->$r8$lambda$5-BZPTqnmB3BnJSCZ6GOV7qWHyg(Lcom/android/server/pm/pkg/PackageState;Landroid/app/ActivityManager$RunningAppProcessInfo;)Z

    move-result p0

    return p0
.end method
