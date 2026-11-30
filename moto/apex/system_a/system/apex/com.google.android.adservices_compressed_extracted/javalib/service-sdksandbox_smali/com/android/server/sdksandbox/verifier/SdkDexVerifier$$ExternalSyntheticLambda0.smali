.class public final synthetic Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/UnaryOperator;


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
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->$r8$lambda$S7XH5yfEs8lPGlqDSNTwYI_s27o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
