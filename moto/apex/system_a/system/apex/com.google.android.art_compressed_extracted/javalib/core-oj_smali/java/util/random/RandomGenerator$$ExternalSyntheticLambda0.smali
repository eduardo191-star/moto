.class public final synthetic Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/DoubleSupplier;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/random/RandomGenerator;

.field public final synthetic blacklist f$1:J

.field public final synthetic blacklist f$2:J

.field public final synthetic blacklist f$3:D


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/random/RandomGenerator;JJD)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$0:Ljava/util/random/RandomGenerator;

    iput-wide p2, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$2:J

    iput-wide p6, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$3:D

    return-void
.end method


# virtual methods
.method public final whitelist test-api getAsDouble()D
    .registers 8

    .line 0
    iget-object v0, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$0:Ljava/util/random/RandomGenerator;

    iget-wide v1, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$2:J

    iget-wide v5, p0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;->f$3:D

    invoke-static/range {v0 .. v6}, Ljava/util/random/RandomGenerator;->$r8$lambda$uCo_3M-Toa-8Skfn3MsPb7W3TVM(Ljava/util/random/RandomGenerator;JJD)D

    move-result-wide v0

    return-wide v0
.end method
