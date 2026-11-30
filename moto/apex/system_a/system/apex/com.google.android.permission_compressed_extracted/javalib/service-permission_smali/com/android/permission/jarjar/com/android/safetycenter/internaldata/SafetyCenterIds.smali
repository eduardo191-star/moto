.class public abstract Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;
.super Ljava/lang/Object;
.source "SafetyCenterIds.java"


# direct methods
.method private static decodeToProto(Lcom/android/permission/jarjar/com/google/protobuf/Parser;Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 4

    const/16 v0, 0xa

    .line 130
    :try_start_2
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Parser;->parseFrom([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    :try_end_c
    .catch Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_2 .. :try_end_c} :catch_d

    return-object v0

    .line 136
    :catch_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Invalid ID: "

    const-string v1, " couldn\'t be parsed with "

    invoke-static {v0, p1, v1, p0}, Lcom/android/role/controller/model/Role$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;
    .registers 2

    .line 79
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;->toByteArray()[B

    move-result-object p0

    const/16 v0, 0xa

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static entryIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;
    .registers 2

    .line 44
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->decodeToProto(Lcom/android/permission/jarjar/com/google/protobuf/Parser;Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    return-object p0
.end method

.method public static issueActionIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;
    .registers 2

    .line 74
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->decodeToProto(Lcom/android/permission/jarjar/com/google/protobuf/Parser;Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    return-object p0
.end method

.method public static issueIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;
    .registers 2

    .line 54
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->decodeToProto(Lcom/android/permission/jarjar/com/google/protobuf/Parser;Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    return-object p0
.end method

.method public static issueKeyFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 2

    .line 64
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->parser()Lcom/android/permission/jarjar/com/google/protobuf/Parser;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->decodeToProto(Lcom/android/permission/jarjar/com/google/protobuf/Parser;Ljava/lang/String;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-object p0
.end method

.method public static toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;
    .registers 3

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetyCenterIssueActionId{safetyCenterIssueKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", safetySourceIssueActionId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;)Ljava/lang/String;
    .registers 3

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetyCenterIssueId{safetyCenterIssueKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", issueTypeId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getIssueTypeId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', taskId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getTaskId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;
    .registers 3

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetyCenterIssueKey{safetySourceId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', safetySourceIssueId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', userId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
