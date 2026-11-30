.class public Lcom/android/org/conscrypt/AndroidHpkeSpi$XwingHkdfSha256Aes256Gcm;
.super Lcom/android/org/conscrypt/AndroidHpkeSpi;
.source "AndroidHpkeSpi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/AndroidHpkeSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XwingHkdfSha256Aes256Gcm"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 132
    new-instance v0, Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256Aes256Gcm;

    invoke-direct {v0}, Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256Aes256Gcm;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/org/conscrypt/AndroidHpkeSpi;-><init>(Lcom/android/org/conscrypt/HpkeSpi;)V

    .line 133
    return-void
.end method
