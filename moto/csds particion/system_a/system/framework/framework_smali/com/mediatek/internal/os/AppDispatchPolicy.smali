.class public interface abstract Lcom/mediatek/internal/os/AppDispatchPolicy;
.super Ljava/lang/Object;
.source "AppDispatchPolicy.java"


# static fields
.field public static final blacklist EXCLUDED_RUNTIME_FLAGS:I = 0x8189


# virtual methods
.method public abstract blacklist checkPackageName(Ljava/lang/String;)Z
.end method

.method public blacklist checkZygotePolicy(I)Z
    .registers 3
    .param p1, "zygotePolicyFlags"    # I

    .line 37
    const/high16 v0, -0x80000000

    and-int/2addr v0, p1

    if-eqz v0, :cond_b

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public blacklist checkruntimeFlags(I)Z
    .registers 3
    .param p1, "runtimeFlags"    # I

    .line 48
    const v0, 0x8189

    and-int/2addr v0, p1

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method
