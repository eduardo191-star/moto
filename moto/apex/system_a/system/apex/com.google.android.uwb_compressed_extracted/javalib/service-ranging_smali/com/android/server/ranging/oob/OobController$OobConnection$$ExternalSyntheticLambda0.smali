.class public final synthetic Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;

    check-cast p1, Landroid/util/Pair;

    invoke-static {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->$r8$lambda$OLT0Ps9GGnVObtbwrIzjdZoXP6M(Lcom/android/server/ranging/oob/OobController$OobConnection;Landroid/util/Pair;)V

    return-void
.end method
