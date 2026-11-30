.class Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;
.super Ljava/lang/Object;
.source "CertBlocklistImpl.java"

# interfaces
.implements Lcom/android/org/conscrypt/CertBlocklistEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/CertBlocklistImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation


# instance fields
.field private final blacklist index:I

.field private final blacklist origin:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;


# direct methods
.method public constructor blacklist <init>(Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;I)V
    .registers 3
    .param p1, "origin"    # Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    .param p2, "index"    # I

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;->origin:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    .line 61
    iput p2, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;->index:I

    .line 62
    return-void
.end method


# virtual methods
.method public blacklist getIndex()I
    .registers 2

    .line 71
    iget v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;->index:I

    return v0
.end method

.method public blacklist getOrigin()Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/android/org/conscrypt/CertBlocklistImpl$Entry;->origin:Lcom/android/org/conscrypt/CertBlocklistEntry$Origin;

    return-object v0
.end method
