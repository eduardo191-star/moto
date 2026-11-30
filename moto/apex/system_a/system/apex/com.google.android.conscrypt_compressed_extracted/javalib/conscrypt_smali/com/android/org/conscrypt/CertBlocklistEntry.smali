.class public interface abstract Lcom/android/org/conscrypt/CertBlocklistEntry;
.super Ljava/lang/Object;
.source "CertBlocklistEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    }
.end annotation


# virtual methods
.method public abstract blacklist getIndex()I
.end method

.method public abstract blacklist getOrigin()Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
.end method
