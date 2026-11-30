.class public abstract Lcom/android/server/adservices/FlagsFactory;
.super Ljava/lang/Object;
.source "FlagsFactory.java"


# direct methods
.method public static getFlags()Lcom/android/server/adservices/Flags;
    .registers 1

    .line 28
    invoke-static {}, Lcom/android/server/adservices/PhFlags;->getInstance()Lcom/android/server/adservices/PhFlags;

    move-result-object v0

    return-object v0
.end method
