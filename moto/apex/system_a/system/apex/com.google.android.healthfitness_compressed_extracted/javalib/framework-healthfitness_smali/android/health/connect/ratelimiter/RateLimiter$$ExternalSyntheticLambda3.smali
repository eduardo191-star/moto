.class public final synthetic Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic blacklist f$0:Landroid/health/connect/ratelimiter/RateLimiter;

.field public final synthetic blacklist f$1:J


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/health/connect/ratelimiter/RateLimiter;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda3;->f$0:Landroid/health/connect/ratelimiter/RateLimiter;

    iput-wide p2, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda3;->f$1:J

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda3;->f$0:Landroid/health/connect/ratelimiter/RateLimiter;

    iget-wide v1, p0, Landroid/health/connect/ratelimiter/RateLimiter$$ExternalSyntheticLambda3;->f$1:J

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Float;

    invoke-static {v0, v1, v2, p1, p2}, Landroid/health/connect/ratelimiter/RateLimiter;->$r8$lambda$Onl5pCawd0Uvwq8UcSULuBFnjMc(Landroid/health/connect/ratelimiter/RateLimiter;JLjava/lang/Integer;Ljava/lang/Float;)V

    return-void
.end method
