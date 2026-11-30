.class public final synthetic Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/BackgroundDexoptJob;

.field public final synthetic f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/BackgroundDexoptJob;

    iput-object p2, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/BackgroundDexoptJob;

    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-static {v0, p0}, Lcom/android/server/art/BackgroundDexoptJob;->$r8$lambda$xyLztQkJ3wpwDrMl0ilArv7JxyM(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;)Lcom/android/server/art/BackgroundDexoptJob$Result;

    move-result-object p0

    return-object p0
.end method
