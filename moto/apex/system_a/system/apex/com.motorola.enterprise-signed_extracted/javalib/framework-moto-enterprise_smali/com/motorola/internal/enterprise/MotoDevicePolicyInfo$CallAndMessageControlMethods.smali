.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$CallAndMessageControlMethods;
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
    name = "CallAndMessageControlMethods"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist METHOD_INCOMING_CALL:Ljava/lang/String; = "method_incoming_call"

.field public static final whitelist METHOD_INCOMING_SMS:Ljava/lang/String; = "method_incoming_sms"

.field public static final whitelist METHOD_OUTGOING_CALL:Ljava/lang/String; = "method_outgoing_call"

.field public static final whitelist METHOD_OUTGOING_SMS:Ljava/lang/String; = "method_outgoing_sms"
