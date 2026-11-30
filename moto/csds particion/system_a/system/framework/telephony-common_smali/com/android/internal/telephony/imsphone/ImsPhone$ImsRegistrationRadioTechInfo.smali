.class public final Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;
.super Ljava/lang/Record;
.source "ImsPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/imsphone/ImsPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImsRegistrationRadioTechInfo"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "phoneId",
        "imsRegistrationTech",
        "imsRegistrationState"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        I,
        I,
        I
    }
.end annotation


# instance fields
.field private final blacklist imsRegistrationState:I

.field private final blacklist imsRegistrationTech:I

.field private final blacklist phoneId:I


# direct methods
.method public constructor blacklist <init>(III)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "phoneId",
            "imsRegistrationTech",
            "imsRegistrationState"
        }
    .end annotation

    .line 274
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId:I

    iput p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech:I

    iput p3, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 2

    .line 274
    invoke-custom {p0, p1}, call_site_9("equals", (Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;Ljava/lang/Object;)Z, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;, "phoneId;imsRegistrationTech;imsRegistrationState", instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final whitelist test-api hashCode()I
    .registers 1

    .line 274
    invoke-custom {p0}, call_site_10("hashCode", (Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;)I, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;, "phoneId;imsRegistrationTech;imsRegistrationState", instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public blacklist imsRegistrationState()I
    .registers 1

    .line 274
    iget p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState:I

    return p0
.end method

.method public blacklist imsRegistrationTech()I
    .registers 1

    .line 274
    iget p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech:I

    return p0
.end method

.method public blacklist phoneId()I
    .registers 1

    .line 274
    iget p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId:I

    return p0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 1

    .line 274
    invoke-custom {p0}, call_site_11("toString", (Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;)Ljava/lang/String;, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;, "phoneId;imsRegistrationTech;imsRegistrationState", instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech:I, instance-get@Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
