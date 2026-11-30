.class Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
.super Ljava/lang/ref/PhantomReference;
.source "LifetimeAssert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WrappedReference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/PhantomReference<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final blacklist sActiveWrappers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sReferenceQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final blacklist mCreationException:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

.field blacklist mSafeToGc:Z

.field final blacklist mTargetClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsActiveWrappers()Ljava/util/Set;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sActiveWrappers:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsReferenceQueue()Ljava/lang/ref/ReferenceQueue;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sReferenceQueue:Ljava/lang/ref/ReferenceQueue;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 83
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sReferenceQueue:Ljava/lang/ref/ReferenceQueue;

    .line 84
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 85
    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sActiveWrappers:Ljava/util/Set;

    .line 88
    new-instance v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference$1;

    const-string v1, "GcStateAssertQueue"

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference$1;-><init>(Ljava/lang/String;)V

    .line 127
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;Z)V
    .registers 5
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "creationException"    # Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;
    .param p3, "safeToGc"    # Z

    .line 76
    sget-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sReferenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p0, p1, v0}, Ljava/lang/ref/PhantomReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 77
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->maybeAddTaskOrigin(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mCreationException:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

    .line 78
    iput-boolean p3, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mSafeToGc:Z

    .line 79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mTargetClass:Ljava/lang/Class;

    .line 80
    sget-object v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->sActiveWrappers:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 81
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;ZLandroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;-><init>(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;Z)V

    return-void
.end method
