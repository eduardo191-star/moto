.class public final synthetic Ljava/lang/StackStreamFactory$AbstractStackWalker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic blacklist f$0:Ljava/lang/StackStreamFactory$AbstractStackWalker;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/lang/StackStreamFactory$AbstractStackWalker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/lang/StackStreamFactory$AbstractStackWalker$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StackStreamFactory$AbstractStackWalker;

    return-void
.end method


# virtual methods
.method public final whitelist test-api get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Ljava/lang/StackStreamFactory$AbstractStackWalker$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StackStreamFactory$AbstractStackWalker;

    invoke-static {v0}, Ljava/lang/StackStreamFactory$AbstractStackWalker;->$r8$lambda$A30Lg6Xb37iOfSaQxUiFNhelOgM(Ljava/lang/StackStreamFactory$AbstractStackWalker;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
