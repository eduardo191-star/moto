.class public Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256Aes128Gcm;
.super Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XwingHkdfSha256Aes128Gcm"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 4

    .line 264
    new-instance v0, Lcom/android/org/conscrypt/HpkeSuite;

    const/16 v1, 0x647a

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/org/conscrypt/HpkeSuite;-><init>(III)V

    invoke-direct {p0, v0}, Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;-><init>(Lcom/android/org/conscrypt/HpkeSuite;)V

    .line 265
    return-void
.end method
