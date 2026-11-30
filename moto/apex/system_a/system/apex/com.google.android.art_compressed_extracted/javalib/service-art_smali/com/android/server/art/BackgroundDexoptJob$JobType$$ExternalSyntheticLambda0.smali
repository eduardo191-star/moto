.class public final synthetic Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget p0, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda0;->f$0:I

    check-cast p1, Lcom/android/server/art/BackgroundDexoptJob$JobType;

    invoke-static {p0, p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->$r8$lambda$mCi2Azq95zn4i-Zbl7wrru4R4uc(ILcom/android/server/art/BackgroundDexoptJob$JobType;)Z

    move-result p0

    return p0
.end method
