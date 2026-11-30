.class public final synthetic Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic blacklist f$0:Landroid/health/connect/ratelimiter/RateLimiter;

.field public final synthetic blacklist f$1:I

.field public final synthetic blacklist f$2:J


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/health/connect/ratelimiter/RateLimiter;IJ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$0:Landroid/health/connect/ratelimiter/RateLimiter;

    iput p2, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$1:I

    iput-wide p3, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 0
    iget-object v0, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$0:Landroid/health/connect/ratelimiter/RateLimiter;

    iget v1, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$1:I

    iget-wide v2, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda0;->f$2:J

    move-object v4, p1

    check-cast v4, Ljava/lang/Integer;

    move-object v5, p2

    check-cast v5, Ljava/lang/Float;

    invoke-static/range {v0 .. v5}, Landroid/health/connect/ratelimiter/RateLimiter;->$r8$lambda$OfqZJBAo2lZBNikNt-9zbYO8nWw(Landroid/health/connect/ratelimiter/RateLimiter;IJLjava/lang/Integer;Ljava/lang/Float;)V

    return-void
.end method
