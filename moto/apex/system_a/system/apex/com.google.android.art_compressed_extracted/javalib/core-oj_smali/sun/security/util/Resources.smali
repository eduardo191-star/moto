.class public Lsun/security/util/Resources;
.super Ljava/util/ListResourceBundle;
.source "Resources.java"


# static fields
.field private static final blacklist contents:[[Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 67

    .line 35
    const-string v0, "invalid.null.input.s."

    const-string v1, "invalid null input(s)"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v2

    const-string v0, "actions.can.only.be.read."

    const-string v1, "actions can only be \'read\'"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v3

    const-string v0, "permission.name.name.syntax.invalid."

    const-string v1, "permission name [{0}] syntax invalid: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v4

    const-string v0, "Credential.Class.not.followed.by.a.Principal.Class.and.Name"

    const-string v1, "Credential Class not followed by a Principal Class and Name"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v5

    const-string v0, "Principal.Class.not.followed.by.a.Principal.Name"

    const-string v1, "Principal Class not followed by a Principal Name"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v6

    const-string v0, "Principal.Name.must.be.surrounded.by.quotes"

    const-string v1, "Principal Name must be surrounded by quotes"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v7

    const-string v0, "Principal.Name.missing.end.quote"

    const-string v1, "Principal Name missing end quote"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v8

    const-string v0, "PrivateCredentialPermission.Principal.Class.can.not.be.a.wildcard.value.if.Principal.Name.is.not.a.wildcard.value"

    const-string v1, "PrivateCredentialPermission Principal Class can not be a wildcard (*) value if Principal Name is not a wildcard (*) value"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v9

    const-string v0, "CredOwner.Principal.Class.class.Principal.Name.name"

    const-string v1, "CredOwner:\n\tPrincipal Class = {0}\n\tPrincipal Name = {1}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v10

    const-string v0, "provided.null.name"

    const-string v1, "provided null name"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v11

    const-string v0, "provided.null.keyword.map"

    const-string v1, "provided null keyword map"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v12

    const-string v0, "provided.null.OID.map"

    const-string v1, "provided null OID map"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v13

    const-string v0, "NEWLINE"

    const-string v1, "\n"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v14

    const-string v0, "invalid.null.AccessControlContext.provided"

    const-string v1, "invalid null AccessControlContext provided"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v15

    const-string v0, "invalid.null.action.provided"

    const-string v1, "invalid null action provided"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v16

    const-string v0, "invalid.null.Class.provided"

    const-string v1, "invalid null Class provided"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v17

    const-string v0, "Subject."

    const-string v1, "Subject:\n"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v18

    const-string v0, ".Principal."

    const-string v1, "\tPrincipal: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v19

    const-string v0, ".Public.Credential."

    const-string v1, "\tPublic Credential: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v20

    const-string v0, ".Private.Credentials.inaccessible."

    const-string v1, "\tPrivate Credentials inaccessible\n"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v21

    const-string v0, ".Private.Credential."

    const-string v1, "\tPrivate Credential: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v22

    const-string v0, ".Private.Credential.inaccessible."

    const-string v1, "\tPrivate Credential inaccessible\n"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v23

    const-string v0, "Subject.is.read.only"

    const-string v1, "Subject is read-only"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v24

    const-string v0, "attempting.to.add.an.object.which.is.not.an.instance.of.java.security.Principal.to.a.Subject.s.Principal.Set"

    const-string v1, "attempting to add an object which is not an instance of java.security.Principal to a Subject\'s Principal Set"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v25

    const-string v0, "attempting.to.add.an.object.which.is.not.an.instance.of.class"

    const-string v1, "attempting to add an object which is not an instance of {0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v26

    const-string v0, "LoginModuleControlFlag."

    const-string v1, "LoginModuleControlFlag: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v27

    const-string v0, "Invalid.null.input.name"

    const-string v1, "Invalid null input: name"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v28

    const-string v0, "No.LoginModules.configured.for.name"

    const-string v1, "No LoginModules configured for {0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v29

    const-string v0, "invalid.null.Subject.provided"

    const-string v1, "invalid null Subject provided"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v30

    const-string v0, "invalid.null.CallbackHandler.provided"

    const-string v1, "invalid null CallbackHandler provided"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v31

    const-string v0, "null.subject.logout.called.before.login"

    const-string v1, "null subject - logout called before login"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v32

    const-string v0, "unable.to.instantiate.LoginModule.module.because.it.does.not.provide.a.no.argument.constructor"

    const-string v1, "unable to instantiate LoginModule, {0}, because it does not provide a no-argument constructor"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v33

    const-string v0, "unable.to.instantiate.LoginModule"

    const-string v1, "unable to instantiate LoginModule"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v34

    const-string v0, "unable.to.instantiate.LoginModule."

    const-string v1, "unable to instantiate LoginModule: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v35

    const-string v0, "unable.to.find.LoginModule.class."

    const-string v1, "unable to find LoginModule class: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v36

    const-string v0, "unable.to.access.LoginModule."

    const-string v1, "unable to access LoginModule: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v37

    const-string v0, "Login.Failure.all.modules.ignored"

    const-string v1, "Login Failure: all modules ignored"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v38

    const-string v0, "java.security.policy.error.parsing.policy.message"

    const-string v1, "java.security.policy: error parsing {0}:\n\t{1}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v39

    const-string v0, "java.security.policy.error.adding.Permission.perm.message"

    const-string v1, "java.security.policy: error adding Permission, {0}:\n\t{1}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v40

    const-string v0, "java.security.policy.error.adding.Entry.message"

    const-string v1, "java.security.policy: error adding Entry:\n\t{0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v41

    const-string v0, "alias.name.not.provided.pe.name."

    const-string v1, "alias name not provided ({0})"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v42

    const-string v0, "unable.to.perform.substitution.on.alias.suffix"

    const-string v1, "unable to perform substitution on alias, {0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v43

    const-string v0, "substitution.value.prefix.unsupported"

    const-string v1, "substitution value, {0}, unsupported"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v44

    const-string v0, "LPARAM"

    const-string v1, "("

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v45

    const-string v0, "RPARAM"

    const-string v1, ")"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v46

    const-string v0, "type.can.t.be.null"

    const-string v1, "type can\'t be null"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v47

    const-string v0, "keystorePasswordURL.can.not.be.specified.without.also.specifying.keystore"

    const-string v1, "keystorePasswordURL can not be specified without also specifying keystore"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v48

    const-string v0, "expected.keystore.type"

    const-string v1, "expected keystore type"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v49

    const-string v0, "expected.keystore.provider"

    const-string v1, "expected keystore provider"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v50

    const-string v0, "multiple.Codebase.expressions"

    const-string v1, "multiple Codebase expressions"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v51

    const-string v0, "multiple.SignedBy.expressions"

    const-string v1, "multiple SignedBy expressions"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v52

    const-string v0, "duplicate.keystore.domain.name"

    const-string v1, "duplicate keystore domain name: {0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v53

    const-string v0, "duplicate.keystore.name"

    const-string v1, "duplicate keystore name: {0}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v54

    const-string v0, "SignedBy.has.empty.alias"

    const-string v1, "SignedBy has empty alias"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v55

    const-string v0, "can.not.specify.Principal.with.a.wildcard.class.without.a.wildcard.name"

    const-string v1, "can not specify Principal with a wildcard class without a wildcard name"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v56

    const-string v0, "expected.codeBase.or.SignedBy.or.Principal"

    const-string v1, "expected codeBase or SignedBy or Principal"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v57

    const-string v0, "expected.permission.entry"

    const-string v1, "expected permission entry"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v58

    const-string v0, "number."

    const-string v1, "number "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v59

    const-string v0, "expected.expect.read.end.of.file."

    const-string v1, "expected [{0}], read [end of file]"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v60

    const-string v0, "expected.read.end.of.file."

    const-string v1, "expected [;], read [end of file]"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v61

    const-string v0, "line.number.msg"

    const-string v1, "line {0}: {1}"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v62

    const-string v0, "line.number.expected.expect.found.actual."

    const-string v1, "line {0}: expected [{1}], found [{2}]"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v63

    const-string v0, "null.principalClass.or.principalName"

    const-string v1, "null principalClass or principalName"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v64

    const-string v0, "PKCS11.Token.providerName.Password."

    const-string v1, "PKCS11 Token [{0}] Password: "

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v65

    const-string v0, "unable.to.instantiate.Subject.based.policy"

    const-string v1, "unable to instantiate Subject-based policy"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v66

    filled-new-array/range {v2 .. v66}, [[Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lsun/security/util/Resources;->contents:[[Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/util/ListResourceBundle;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api getContents()[[Ljava/lang/Object;
    .registers 2

    .line 169
    sget-object v0, Lsun/security/util/Resources;->contents:[[Ljava/lang/Object;

    return-object v0
.end method
