.class Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StrongKeyStrongValueEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;
    }
.end annotation


# instance fields
.field private volatile value:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    .line 393
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x0

    .line 390
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V
    .registers 4

    .line 387
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Ljava/lang/Object;
    .registers 1

    .line 387
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 387
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 399
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;

    return-object p0
.end method
