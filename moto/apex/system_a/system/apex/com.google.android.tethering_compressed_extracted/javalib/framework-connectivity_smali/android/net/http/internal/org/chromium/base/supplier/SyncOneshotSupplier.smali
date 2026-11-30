.class public interface abstract Landroid/net/http/internal/org/chromium/base/supplier/SyncOneshotSupplier;
.super Ljava/lang/Object;
.source "SyncOneshotSupplier.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract blacklist onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)TT;"
        }
    .end annotation
.end method
