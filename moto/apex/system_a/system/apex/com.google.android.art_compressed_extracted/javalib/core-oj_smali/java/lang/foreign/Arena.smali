.class public interface abstract Ljava/lang/foreign/Arena;
.super Ljava/lang/Object;
.source "Arena.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public static blacklist global()Ljava/lang/foreign/Arena;
    .registers 1

    .line 251
    sget-object v0, Ljava/lang/foreign/Arena$1Holder;->GLOBAL:Ljava/lang/foreign/Arena;

    return-object v0
.end method


# virtual methods
.method public abstract blacklist allocate(JJ)Ljava/lang/foreign/MemorySegment;
.end method

.method public abstract whitelist test-api close()V
.end method

.method public abstract blacklist scope()Ljava/lang/foreign/MemorySegment$Scope;
.end method
