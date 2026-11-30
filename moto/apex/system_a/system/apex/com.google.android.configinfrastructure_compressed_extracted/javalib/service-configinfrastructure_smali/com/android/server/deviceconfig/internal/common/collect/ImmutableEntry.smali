.class Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/AbstractMapEntry;
.source "ImmutableEntry.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/AbstractMapEntry;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractMapEntry;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->key:Ljava/lang/Object;

    .line 37
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getKey()Ljava/lang/Object;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 55
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
