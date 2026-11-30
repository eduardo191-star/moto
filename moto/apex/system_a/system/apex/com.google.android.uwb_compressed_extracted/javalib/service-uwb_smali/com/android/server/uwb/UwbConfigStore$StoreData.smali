.class public interface abstract Lcom/android/server/uwb/UwbConfigStore$StoreData;
.super Ljava/lang/Object;
.source "UwbConfigStore.java"


# virtual methods
.method public abstract deserializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getStoreFileId()I
.end method

.method public abstract hasNewDataToSerialize()Z
.end method

.method public abstract resetData()V
.end method

.method public abstract serializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;)V
.end method
