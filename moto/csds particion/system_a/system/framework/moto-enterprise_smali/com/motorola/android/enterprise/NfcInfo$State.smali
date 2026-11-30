.class public interface abstract annotation Lcom/motorola/android/enterprise/NfcInfo$State;
.super Ljava/lang/Object;
.source "NfcInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/NfcInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "State"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final NFC_ERROR:I = -0x1

.field public static final NFC_STATE_ALWAYS_OFF:I = 0x2

.field public static final NFC_STATE_ALWAYS_ON:I = 0x1

.field public static final NFC_STATE_USER_DEFINED:I = 0x3
