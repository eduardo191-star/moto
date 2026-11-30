.class public final synthetic Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/model/Config$Callback;

.field public final synthetic f$1:Lcom/android/server/art/model/DexoptResult;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/art/model/Config$Callback;

    iput-object p2, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;->f$1:Lcom/android/server/art/model/DexoptResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/art/model/Config$Callback;

    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda8;->f$1:Lcom/android/server/art/model/DexoptResult;

    invoke-static {v0, p0}, Lcom/android/server/art/DexoptHelper;->$r8$lambda$x0cf6WjnmWOF55eKFiZfkbgryCY(Lcom/android/server/art/model/Config$Callback;Lcom/android/server/art/model/DexoptResult;)V

    return-void
.end method
