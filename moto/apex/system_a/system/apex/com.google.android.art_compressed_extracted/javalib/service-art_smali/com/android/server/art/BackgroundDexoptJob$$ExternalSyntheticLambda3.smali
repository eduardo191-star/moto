.class public final synthetic Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;ILjava/util/Map;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$0:Ljava/util/Map;

    iput p2, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$0:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$1:I

    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;->f$2:Ljava/util/Map;

    check-cast p1, Lcom/android/server/art/model/OperationProgress;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/art/BackgroundDexoptJob;->$r8$lambda$ekEeME7CmSg4EiT8-7ol8Ia307g(Ljava/util/Map;ILjava/util/Map;Lcom/android/server/art/model/OperationProgress;)V

    return-void
.end method
