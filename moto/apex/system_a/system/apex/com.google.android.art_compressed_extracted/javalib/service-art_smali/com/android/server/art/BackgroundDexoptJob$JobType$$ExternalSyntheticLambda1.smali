.class public final synthetic Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/BackgroundDexoptJob$JobType$$ExternalSyntheticLambda1;->f$0:I

    invoke-static {p0}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->$r8$lambda$buXT9yzPTmZH5QE_R0XYlO_p9OU(I)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    return-object p0
.end method
