.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$CallAndMessageControlPolicyType;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "CallAndMessageControlPolicyType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist INCOMING_CALL_BLOCK:I = 0x1

.field public static final whitelist INCOMING_SMS_BLOCK:I = 0x3

.field public static final whitelist OUTGOING_CALL_BLOCK:I = 0x2

.field public static final whitelist OUTGOING_SMS_BLOCK:I = 0x4
