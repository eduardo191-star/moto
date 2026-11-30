.class public interface abstract annotation Lcom/motorola/android/enterprise/ContactsCustomizationInfo$ContactsParams;
.super Ljava/lang/Object;
.source "ContactsCustomizationInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/ContactsCustomizationInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "ContactsParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final DISPLAY_NAME:Ljava/lang/String; = "display_name"

.field public static final EMAIL:Ljava/lang/String; = "email"

.field public static final IS_STARRED:Ljava/lang/String; = "is_starred"

.field public static final PHONE_NUMBER:Ljava/lang/String; = "phone_number"

.field public static final PHONE_TYPE:Ljava/lang/String; = "phone_type"
