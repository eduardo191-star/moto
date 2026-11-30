.class interface abstract Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "InternalEntryHelper"
.end annotation


# virtual methods
.method public abstract copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
.end method

.method public abstract keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
.end method

.method public abstract newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
.end method

.method public abstract newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
.end method

.method public abstract setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
.end method

.method public abstract valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
.end method
