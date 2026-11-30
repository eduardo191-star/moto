.class interface abstract Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntryHelper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "InternalEntryHelper"
.end annotation


# virtual methods
.method public abstract copy(Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;
.end method

.method public abstract keyStrength()Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Strength;
.end method

.method public abstract newEntry(Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;
.end method

.method public abstract newSegment(Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap;I)Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Segment;
.end method

.method public abstract setValue(Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
.end method

.method public abstract valueStrength()Lcom/android/server/nearby/com/google/common/collect/MapMakerInternalMap$Strength;
.end method
