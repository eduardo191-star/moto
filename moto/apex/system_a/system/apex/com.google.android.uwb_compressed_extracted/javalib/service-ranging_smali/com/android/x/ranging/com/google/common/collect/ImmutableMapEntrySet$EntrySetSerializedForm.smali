.class Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet$EntrySetSerializedForm;
.super Ljava/lang/Object;
.source "ImmutableMapEntrySet.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final map:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)V
    .registers 2

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet$EntrySetSerializedForm;->map:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void
.end method


# virtual methods
.method readResolve()Ljava/lang/Object;
    .registers 1

    .line 140
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet$EntrySetSerializedForm;->map:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->entrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method
