.class public Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;
.super Ljava/lang/Object;
.source "LifetimeAssert.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;,
        Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;,
        Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$LifetimeAssertException;,
        Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$TestHook;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field static blacklist sTestHook:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$TestHook;


# instance fields
.field private final blacklist mTarget:Ljava/lang/Object;

.field final blacklist mWrapper:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 40
    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;Ljava/lang/Object;)V
    .registers 3
    .param p1, "wrapper"    # Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
    .param p2, "target"    # Ljava/lang/Object;

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->mWrapper:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;

    .line 132
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->mTarget:Ljava/lang/Object;

    .line 133
    return-void
.end method

.method public static blacklist assertAllInstancesDestroyedForTesting()V
    .registers 5

    .line 188
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-nez v0, :cond_5

    .line 189
    return-void

    .line 192
    :cond_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->-$$Nest$sfgetsActiveWrappers()Ljava/util/Set;

    move-result-object v0

    monitor-enter v0

    .line 194
    :try_start_a
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->-$$Nest$sfgetsActiveWrappers()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;

    .line 195
    .local v2, "ref":Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
    iget-boolean v3, v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mSafeToGc:Z

    if-eqz v3, :cond_23

    .line 204
    .end local v2    # "ref":Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
    goto :goto_12

    .line 196
    .restart local v2    # "ref":Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
    :cond_23
    const-string v1, "Object of type %s was not destroyed after test completed. Refer to \"Caused by\" for where object was created."

    iget-object v3, v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mTargetClass:Ljava/lang/Class;

    .line 201
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 197
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 202
    .local v1, "msg":Ljava/lang/String;
    new-instance v3, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$LifetimeAssertException;

    iget-object v4, v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mCreationException:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

    invoke-direct {v3, v1, v4}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$LifetimeAssertException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_3b
    .catchall {:try_start_a .. :try_end_3b} :catchall_45

    .line 206
    .end local v1    # "msg":Ljava/lang/String;
    .end local v2    # "ref":Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;
    :cond_3b
    :try_start_3b
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->-$$Nest$sfgetsActiveWrappers()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 207
    nop

    .line 208
    monitor-exit v0

    .line 209
    return-void

    .line 206
    :catchall_45
    move-exception v1

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->-$$Nest$sfgetsActiveWrappers()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 207
    throw v1

    .line 208
    :catchall_4e
    move-exception v1

    monitor-exit v0
    :try_end_50
    .catchall {:try_start_3b .. :try_end_50} :catchall_4e

    throw v1
.end method

.method public static blacklist assertNotDestroyed(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V
    .registers 2
    .param p0, "asserter"    # Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    .line 171
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_5

    .line 172
    nop

    .line 174
    :cond_5
    return-void
.end method

.method public static blacklist create(Ljava/lang/Object;)Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;
    .registers 6
    .param p0, "target"    # Ljava/lang/Object;

    .line 136
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 137
    return-object v1

    .line 139
    :cond_6
    new-instance v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;

    new-instance v3, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

    invoke-direct {v3}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;-><init>()V

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4, v1}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;-><init>(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;ZLandroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert-IA;)V

    invoke-direct {v0, v2, p0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;-><init>(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist create(Ljava/lang/Object;Z)Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;
    .registers 6
    .param p0, "target"    # Ljava/lang/Object;
    .param p1, "safeToGc"    # Z

    .line 145
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 146
    return-object v1

    .line 148
    :cond_6
    new-instance v0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;

    new-instance v3, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;

    invoke-direct {v3}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;-><init>()V

    invoke-direct {v2, p0, v3, p1, v1}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;-><init>(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$CreationException;ZLandroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert-IA;)V

    invoke-direct {v0, v2, p0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;-><init>(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist destroy(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V
    .registers 2
    .param p0, "asserter"    # Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    .line 178
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->assertNotDestroyed(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V

    .line 179
    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->setSafeToGc(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;Z)V

    .line 180
    return-void
.end method

.method public static blacklist resetForTesting()V
    .registers 1

    .line 213
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-nez v0, :cond_5

    .line 214
    return-void

    .line 216
    :cond_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->-$$Nest$sfgetsActiveWrappers()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 217
    return-void
.end method

.method public static blacklist setSafeToGc(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;Z)V
    .registers 4
    .param p0, "asserter"    # Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;
    .param p1, "value"    # Z

    .line 154
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_11

    .line 155
    nop

    .line 162
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->mTarget:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_8
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->mWrapper:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;

    iput-boolean p1, v1, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert$WrappedReference;->mSafeToGc:Z

    .line 165
    monitor-exit v0

    goto :goto_11

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_e

    throw v1

    .line 167
    :cond_11
    :goto_11
    return-void
.end method
