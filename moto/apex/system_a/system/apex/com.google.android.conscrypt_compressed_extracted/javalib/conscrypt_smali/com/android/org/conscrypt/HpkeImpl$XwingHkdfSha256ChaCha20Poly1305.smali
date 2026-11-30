.class public Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256ChaCha20Poly1305;
.super Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XwingHkdfSha256ChaCha20Poly1305"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 5

    .line 284
    new-instance v0, Lcom/android/org/conscrypt/HpkeSuite;

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/16 v3, 0x647a

    invoke-direct {v0, v3, v1, v2}, Lcom/android/org/conscrypt/HpkeSuite;-><init>(III)V

    invoke-direct {p0, v0}, Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;-><init>(Lcom/android/org/conscrypt/HpkeSuite;)V

    .line 285
    return-void
.end method
