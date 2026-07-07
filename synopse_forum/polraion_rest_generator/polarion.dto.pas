// DTOs for Polarion REST API
// - <h5>About</h5>The Polarion REST API lets you interact with Polarion programmatically.
// Use this API to integrate Polarion with your applications. This page documents
// the REST resources, including the HTTP response codes and example requests
// and responses. <br/><br/>For a detailed description of the REST API and how
// to use it, see the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
// target="_blank">REST API User Guide</a> (available on Support Center).
// - version v1
// - OpenAPI definition licensed under Apache 2.0 terms
unit polarion.dto;

{$I mormot.defines.inc}

interface

{
  ----------------------------------------------------------------------
  POLARION REST API DTOs

  Generated 7 Jul 2026 by drossdir via mopenapi - DO NOT MODIFY BY HAND!
  ----------------------------------------------------------------------
}

uses
  classes,
  sysutils,
  mormot.core.base,
  mormot.core.rtti,
  mormot.core.json;

type

{ ************ Enumerations and Sets }

  TPolarionEnumPolarion1 = (
    pepNone, pepLinkedworkitems);
  TPolarionEnumPolarion2 = (
    pep2None, pep2Workitems);
  TPolarionEnumPolarion3 = (
    pep3None, pep3Collections);
  TPolarionEnumPolarion4 = (
    pep4None, pep4TextHtml, pep4TextPlain);
  TPolarionEnumPolarion5 = (
    pep5None, pep5Users);
  TPolarionEnumPolarion6 = (
    pep6None, pep6Documents);
  TPolarionEnumPolarion7 = (
    pep7None, pep7Projects);
  TPolarionEnumPolarion8 = (
    pep8None, pep8Pages);
  TPolarionEnumPolarion9 = (
    pep9None, pep9Testruns);
  TPolarionEnumPolarion10 = (
    pep10None, pep10Customfields);
  TPolarionEnumPolarion11 = (
    pep11None, pep11DocumentAttachments);
  TPolarionEnumPolarion12 = (
    pep12None, pep12DocumentComments);
  TPolarionEnumPolarion13 = (
    pep13None, pep13DocumentParts);
  TPolarionEnumPolarion14 = (
    pep14None, pep14Enumerations);
  TPolarionEnumPolarion15 = (
    pep15None, pep15Externallylinkedworkitems);
  TPolarionEnumPolarion16 = (
    pep16None, pep16Featureselections);
  TPolarionEnumPolarion17 = (
    pep17None, pep17Excluded, pep17ImplicitlyIncluded, pep17Included);
  TPolarionEnumPolarion18 = (
    pep18None, pep18Boolean, pep18Currency, pep18Date, pep18DateTime, pep18Float,
    pep18Integer, pep18Relationship, pep18String, pep18Structure, pep18Text,
    pep18TextHtml, pep18Time);
  TPolarionEnumPolarion18Set = set of TPolarionEnumPolarion18;
  TPolarionEnumPolarion19 = (
    pep19None, pep19Boolean, pep19Currency, pep19Date, pep19DateTime, pep19Float,
    pep19Integer, pep19String, pep19Text, pep19TextHtml, pep19Time);
  TPolarionEnumPolarion19Set = set of TPolarionEnumPolarion19;
  TPolarionEnumPolarion20 = (
    pep20None, pep20Globalroles);
  TPolarionEnumPolarion21 = (
    pep21None, pep21Icons);
  TPolarionEnumPolarion22 = (
    pep22None, pep22Jobs);
  TPolarionEnumPolarion23 = (
    pep23None, pep23CANCELLED, pep23FAILED, pep23OK, pep23UNKNOWN);
  TPolarionEnumPolarion24 = (
    pep24None, pep24LicenseAssignments);
  TPolarionEnumPolarion25 = (
    pep25None, pep25EXPIRING, pep25INACTIVE, pep25LOGGEDIN);
  TPolarionEnumPolarion26 = (
    pep26None, pep26LicenseSlots);
  TPolarionEnumPolarion27 = (
    pep27None, pep27License);
  TPolarionEnumPolarion28 = (
    pep28None, pep28Linkedoslcresources);
  TPolarionEnumPolarion29 = (
    pep29None, pep29Metadata);
  TPolarionEnumPolarion30 = (
    pep30None, pep30PageAttachments);
  TPolarionEnumPolarion31 = (
    pep31None, pep31PageComments);
  TPolarionEnumPolarion32 = (
    pep32None, pep32TestrecordAttachments);
  TPolarionEnumPolarion33 = (
    pep33None, pep33TestrunAttachments);
  TPolarionEnumPolarion34 = (
    pep34None, pep34TeststepresultAttachments);
  TPolarionEnumPolarion35 = (
    pep35None, pep35WorkitemAttachments);
  TPolarionEnumPolarion36 = (
    pep36None, pep36Plans);
  TPolarionEnumPolarion37 = (
    pep37None, pep37CustomFieldBased, pep37TimeBased);
  TPolarionEnumPolarion38 = (
    pep38None, pep38TextPlain);
  TPolarionEnumPolarion39 = (
    pep39None, pep39Projecttemplates);
  TPolarionEnumPolarion40 = (
    pep40None, pep40Categories, pep40Collections, pep40Customfields,
    pep40DocumentAttachments, pep40DocumentComments, pep40DocumentParts,
    pep40Documents, pep40Enumerations, pep40Externallylinkedworkitems,
    pep40Featureselections, pep40Globalroles, pep40Icons, pep40Jobs, pep40License,
    pep40LicenseAssignments, pep40LicenseSlots, pep40LicenseTypes,
    pep40Linkedoslcresources, pep40Linkedworkitems, pep40Metadata,
    pep40PageAttachments, pep40PageComments, pep40Pages, pep40Plans,
    pep40Projectgroups, pep40Projectroles, pep40Projects, pep40Projecttemplates,
    pep40Revisions, pep40Spaces, pep40TestparameterDefinitions, pep40Testparameters,
    pep40TestrecordAttachments, pep40Testrecords, pep40TestrunAttachments,
    pep40TestrunComments, pep40Testruns, pep40TeststepResults,
    pep40TeststepresultAttachments, pep40Teststeps, pep40Usergroups, pep40Users,
    pep40WorkitemApprovals, pep40WorkitemAttachments, pep40WorkitemComments,
    pep40Workitems, pep40Workrecords);
  TPolarionEnumPolarion41 = (
    pep41None, pep41Revisions);
  // User's license type
  TPolarionEnumPolarion42 = (
    pep42None, pep42ALM, pep42PRO, pep42QA, pep42REQUIREMENTS, pep42REVIEWER,
    pep42XAdvanced, pep42XAutomotive, pep42XBase, pep42XEnterprise, pep42XEssentials,
    pep42XExtended, pep42XPremium, pep42XPro, pep42XReviewer, pep42XStandard);
  TPolarionEnumPolarion43 = (
    pep43None, pep43TestparameterDefinitions);
  TPolarionEnumPolarion44 = (
    pep44None, pep44Testparameters);
  TPolarionEnumPolarion45 = (
    pep45None, pep45Testrecords);
  TPolarionEnumPolarion46 = (
    pep46None, pep46TestrunComments);
  TPolarionEnumPolarion47 = (
    pep47None, pep47AutomatedProcess, pep47DynamicLiveDoc, pep47DynamicQueryResult,
    pep47ManualSelection, pep47StaticLiveDoc, pep47StaticQueryResult);
  TPolarionEnumPolarion48 = (
    pep48None, pep48TeststepResults);
  TPolarionEnumPolarion49 = (
    pep49None, pep49Teststeps);
  TPolarionEnumPolarion50 = (
    pep50None, pep50Usergroups);
  TPolarionEnumPolarion51 = (
    pep51None, pep51Projectroles);
  TPolarionEnumPolarion52 = (
    pep52None, pep52WorkitemApprovals);
  TPolarionEnumPolarion53 = (
    pep53None, pep53Approved, pep53Disapproved, pep53Waiting);
  TPolarionEnumPolarion54 = (
    pep54None, pep54WorkitemComments);
  TPolarionEnumPolarion55 = (
    pep55None, pep55Categories);
  TPolarionEnumPolarion56 = (
    pep56None, pep56Workrecords);


{ ************ Data Transfert Objects }

  TDtoPolarion2 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2 = ^TDtoPolarion2;

  TDtoPolarion5 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion2;
  end;
  PDtoPolarion5 = ^TDtoPolarion5;

  TDtoPolarion4 = packed record
    Data: TDtoPolarion5;
  end;
  PDtoPolarion4 = ^TDtoPolarion4;

  TDtoPolarion3 = packed record
    SourceWorkItem: TDtoPolarion4;
  end;
  PDtoPolarion3 = ^TDtoPolarion3;

  TDtoPolarion1 = packed record
    _Type: TPolarionEnumPolarion1;
    Attributes: TDtoPolarion2;
    Relationships: TDtoPolarion3;
  end;
  PDtoPolarion1 = ^TDtoPolarion1;
  TDtoPolarion1DynArray = array of TDtoPolarion1;

  // from #/components/schemas/backlinkedworkitemsListPostRequest
  TPolarionBacklinkedworkitemsListPostRequest = packed record
    Data: TDtoPolarion1DynArray;
  end;
  PPolarionBacklinkedworkitemsListPostRequest = ^TPolarionBacklinkedworkitemsListPostRequest;

  // from #/components/schemas/branchDocumentRequestBody
  TPolarionBranchDocumentRequestBody = packed record
    // Specifies that workflow status and signatures should be copied to the branched
    // document.
    // - Example: 0
    CopyWorkflowStatusAndSignatures: boolean;
    // Specifies optional filtering query.
    // - Example: "status:open"
    Query: RawUtf8;
    // Name for new Document.
    // - Example: "MyDocumentId"
    TargetDocumentName: RawUtf8;
    // Project where new document will be created.
    // - Example: "MyProjectId"
    TargetProjectId: RawUtf8;
    // Space where new document will be created.
    // - Example: "MySpaceId"
    TargetSpaceId: RawUtf8;
  end;
  PPolarionBranchDocumentRequestBody = ^TPolarionBranchDocumentRequestBody;

  TDtoPolarion6 = packed record
    // Specifies that workflow status and signatures should be copied to the branched
    // document.
    // - Example: 0
    CopyWorkflowStatusAndSignatures: boolean;
    // Specifies fields of overwritten Work Items that should be initialized (instead
    // of being copied from source Work Items).
    InitializedFields: TRawUtf8DynArray;
    // Specifies that Work Items in the branched Document should be overwritten (instead
    // of being referenced).
    // - Example: 0
    OverwriteWorkItems: boolean;
    // Specifies optional filtering query.
    // - Example: "status:open"
    Query: RawUtf8;
    // Reference path of the source Document.
    // - Example: "MyProjectId/MySpaceId/MyDocumentId"
    SourceDocument: RawUtf8;
    // Revision of the source Document.
    // - Example: "1234"
    SourceRevision: RawUtf8;
    // Name for new Document.
    // - Example: "MyDocumentId"
    TargetDocumentName: RawUtf8;
    // Title for new Document.
    // - Example: "My Document Title"
    TargetDocumentTitle: RawUtf8;
    // Project where new document will be created.
    // - Example: "MyProjectId"
    TargetProjectId: RawUtf8;
    // Space where new document will be created.
    // - Example: "MySpaceId"
    TargetSpaceId: RawUtf8;
    // Specifies that title heading of the target Document should be set to the new
    // Document's title.
    // - Example: 0
    UpdateTitleHeading: boolean;
  end;
  PDtoPolarion6 = ^TDtoPolarion6;
  TDtoPolarion6DynArray = array of TDtoPolarion6;

  // from #/components/schemas/branchDocumentsRequestBody
  TPolarionBranchDocumentsRequestBody = packed record
    DocumentConfigurations: TDtoPolarion6DynArray;
  end;
  PPolarionBranchDocumentsRequestBody = ^TPolarionBranchDocumentsRequestBody;

  TDtoPolarion7 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
  end;
  PDtoPolarion7 = ^TDtoPolarion7;
  TDtoPolarion7DynArray = array of TDtoPolarion7;

  // from #/components/schemas/collectionsListDeleteRequest
  TPolarionCollectionsListDeleteRequest = packed record
    Data: TDtoPolarion7DynArray;
  end;
  PPolarionCollectionsListDeleteRequest = ^TPolarionCollectionsListDeleteRequest;

  TDtoPolarion10 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion10 = ^TDtoPolarion10;

  TDtoPolarion9 = packed record
    ClosedOn: TDateTime;
    Created: TDateTime;
    Description: TDtoPolarion10;
    Id: RawUtf8;
    Name: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion9 = ^TDtoPolarion9;

  TDtoPolarion16 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion5;
  end;
  PDtoPolarion16 = ^TDtoPolarion16;

  TDtoPolarion14 = packed record
    Data: TDtoPolarion16;
  end;
  PDtoPolarion14 = ^TDtoPolarion14;

  TDtoPolarion19 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion6;
  end;
  PDtoPolarion19 = ^TDtoPolarion19;
  TDtoPolarion19DynArray = array of TDtoPolarion19;

  TDtoPolarion20 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion20 = ^TDtoPolarion20;

  TDtoPolarion17 = packed record
    Data: TDtoPolarion19DynArray;
    Meta: TDtoPolarion20;
  end;
  PDtoPolarion17 = ^TDtoPolarion17;

  TDtoPolarion28 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion28 = ^TDtoPolarion28;
  TDtoPolarion28DynArray = array of TDtoPolarion28;

  TDtoPolarion30 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion30 = ^TDtoPolarion30;

  TDtoPolarion26 = packed record
    Data: TDtoPolarion28DynArray;
    Meta: TDtoPolarion30;
  end;
  PDtoPolarion26 = ^TDtoPolarion26;

  TDtoPolarion36 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion7;
  end;
  PDtoPolarion36 = ^TDtoPolarion36;

  TDtoPolarion34 = packed record
    Data: TDtoPolarion36;
  end;
  PDtoPolarion34 = ^TDtoPolarion34;

  TDtoPolarion42 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion42 = ^TDtoPolarion42;

  TDtoPolarion40 = packed record
    Data: TDtoPolarion42;
  end;
  PDtoPolarion40 = ^TDtoPolarion40;

  TDtoPolarion50 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion50 = ^TDtoPolarion50;
  TDtoPolarion50DynArray = array of TDtoPolarion50;

  TDtoPolarion52 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion52 = ^TDtoPolarion52;

  TDtoPolarion48 = packed record
    Data: TDtoPolarion50DynArray;
    Meta: TDtoPolarion52;
  end;
  PDtoPolarion48 = ^TDtoPolarion48;

  TDtoPolarion60 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion60 = ^TDtoPolarion60;
  TDtoPolarion60DynArray = array of TDtoPolarion60;

  TDtoPolarion62 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion62 = ^TDtoPolarion62;

  TDtoPolarion58 = packed record
    Data: TDtoPolarion60DynArray;
    Meta: TDtoPolarion62;
  end;
  PDtoPolarion58 = ^TDtoPolarion58;

  TDtoPolarion70 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion70 = ^TDtoPolarion70;
  TDtoPolarion70DynArray = array of TDtoPolarion70;

  TDtoPolarion72 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion72 = ^TDtoPolarion72;

  TDtoPolarion68 = packed record
    Data: TDtoPolarion70DynArray;
    Meta: TDtoPolarion72;
  end;
  PDtoPolarion68 = ^TDtoPolarion68;

  TDtoPolarion11 = packed record
    Author: TDtoPolarion14;
    Documents: TDtoPolarion17;
    DownstreamCollections: TDtoPolarion26;
    Project: TDtoPolarion34;
    ReusedFrom: TDtoPolarion40;
    RichPages: TDtoPolarion48;
    TestRuns: TDtoPolarion58;
    UpstreamCollections: TDtoPolarion68;
  end;
  PDtoPolarion11 = ^TDtoPolarion11;

  TDtoPolarion73 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion73 = ^TDtoPolarion73;

  TDtoPolarion78 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion78 = ^TDtoPolarion78;

  TDtoPolarion76 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion78;
  end;
  PDtoPolarion76 = ^TDtoPolarion76;

  TDtoPolarion75 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion76;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion75 = ^TDtoPolarion75;
  TDtoPolarion75DynArray = array of TDtoPolarion75;

  TDtoPolarion74 = packed record
    Errors: TDtoPolarion75DynArray;
  end;
  PDtoPolarion74 = ^TDtoPolarion74;

  TDtoPolarion8 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion9;
    Relationships: TDtoPolarion11;
    Links: TDtoPolarion73;
    Meta: TDtoPolarion74;
  end;
  PDtoPolarion8 = ^TDtoPolarion8;
  TDtoPolarion8DynArray = array of TDtoPolarion8;

  TDtoPolarion79 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Portal: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion79 = ^TDtoPolarion79;

  TDtoPolarion81 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion81 = ^TDtoPolarion81;

  // from #/components/schemas/collectionsListGetResponse
  TPolarionCollectionsListGetResponse = packed record
    Data: TDtoPolarion8DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion79;
    Meta: TDtoPolarion81;
  end;
  PPolarionCollectionsListGetResponse = ^TPolarionCollectionsListGetResponse;

  TDtoPolarion13 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion5;
  end;
  PDtoPolarion13 = ^TDtoPolarion13;

  TDtoPolarion23 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion23 = ^TDtoPolarion23;
  TDtoPolarion23DynArray = array of TDtoPolarion23;

  TDtoPolarion25 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion25 = ^TDtoPolarion25;

  TDtoPolarion33 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion7;
  end;
  PDtoPolarion33 = ^TDtoPolarion33;

  TDtoPolarion39 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion39 = ^TDtoPolarion39;

  TDtoPolarion45 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion45 = ^TDtoPolarion45;
  TDtoPolarion45DynArray = array of TDtoPolarion45;

  TDtoPolarion47 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion47 = ^TDtoPolarion47;

  TDtoPolarion55 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion55 = ^TDtoPolarion55;
  TDtoPolarion55DynArray = array of TDtoPolarion55;

  TDtoPolarion57 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion57 = ^TDtoPolarion57;

  TDtoPolarion65 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion65 = ^TDtoPolarion65;
  TDtoPolarion65DynArray = array of TDtoPolarion65;

  TDtoPolarion67 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion67 = ^TDtoPolarion67;

  TDtoPolarion117 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion117 = ^TDtoPolarion117;

  TDtoPolarion115 = packed record
    Description: TDtoPolarion117;
    Id: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion115 = ^TDtoPolarion115;

  TDtoPolarion121 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion6;
  end;
  PDtoPolarion121 = ^TDtoPolarion121;
  TDtoPolarion121DynArray = array of TDtoPolarion121;

  TDtoPolarion143 = packed record
    Data: TDtoPolarion121DynArray;
  end;
  PDtoPolarion143 = ^TDtoPolarion143;

  TDtoPolarion150 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion150 = ^TDtoPolarion150;
  TDtoPolarion150DynArray = array of TDtoPolarion150;

  TDtoPolarion148 = packed record
    Data: TDtoPolarion150DynArray;
  end;
  PDtoPolarion148 = ^TDtoPolarion148;

  TDtoPolarion156 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion156 = ^TDtoPolarion156;
  TDtoPolarion156DynArray = array of TDtoPolarion156;

  TDtoPolarion154 = packed record
    Data: TDtoPolarion156DynArray;
  end;
  PDtoPolarion154 = ^TDtoPolarion154;

  TDtoPolarion159 = packed record
    Data: TDtoPolarion121DynArray;
  end;
  PDtoPolarion159 = ^TDtoPolarion159;

  TDtoPolarion140 = packed record
    Documents: TDtoPolarion143;
    RichPages: TDtoPolarion148;
    TestRuns: TDtoPolarion154;
    UpstreamCollections: TDtoPolarion159;
  end;
  PDtoPolarion140 = ^TDtoPolarion140;

  TDtoPolarion111 = packed record
    _Type: TPolarionEnumPolarion3;
    Attributes: TDtoPolarion115;
    Relationships: TDtoPolarion140;
  end;
  PDtoPolarion111 = ^TDtoPolarion111;
  TDtoPolarion111DynArray = array of TDtoPolarion111;

  // from #/components/schemas/collectionsListPostRequest
  TPolarionCollectionsListPostRequest = packed record
    Data: TDtoPolarion111DynArray;
  end;
  PPolarionCollectionsListPostRequest = ^TPolarionCollectionsListPostRequest;

  TDtoPolarion85 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion85 = ^TDtoPolarion85;

  TDtoPolarion83 = packed record
    Description: TDtoPolarion85;
    Id: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion83 = ^TDtoPolarion83;

  TDtoPolarion92 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion6;
  end;
  PDtoPolarion92 = ^TDtoPolarion92;
  TDtoPolarion92DynArray = array of TDtoPolarion92;

  TDtoPolarion90 = packed record
    Data: TDtoPolarion92DynArray;
  end;
  PDtoPolarion90 = ^TDtoPolarion90;

  TDtoPolarion98 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion98 = ^TDtoPolarion98;
  TDtoPolarion98DynArray = array of TDtoPolarion98;

  TDtoPolarion96 = packed record
    Data: TDtoPolarion98DynArray;
  end;
  PDtoPolarion96 = ^TDtoPolarion96;

  TDtoPolarion104 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion104 = ^TDtoPolarion104;
  TDtoPolarion104DynArray = array of TDtoPolarion104;

  TDtoPolarion102 = packed record
    Data: TDtoPolarion104DynArray;
  end;
  PDtoPolarion102 = ^TDtoPolarion102;

  TDtoPolarion110 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion110 = ^TDtoPolarion110;
  TDtoPolarion110DynArray = array of TDtoPolarion110;

  TDtoPolarion108 = packed record
    Data: TDtoPolarion110DynArray;
  end;
  PDtoPolarion108 = ^TDtoPolarion108;

  TDtoPolarion86 = packed record
    Documents: TDtoPolarion90;
    RichPages: TDtoPolarion96;
    TestRuns: TDtoPolarion102;
    UpstreamCollections: TDtoPolarion108;
  end;
  PDtoPolarion86 = ^TDtoPolarion86;

  TDtoPolarion89 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion6;
  end;
  PDtoPolarion89 = ^TDtoPolarion89;
  TDtoPolarion89DynArray = array of TDtoPolarion89;

  TDtoPolarion95 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion95 = ^TDtoPolarion95;
  TDtoPolarion95DynArray = array of TDtoPolarion95;

  TDtoPolarion101 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion101 = ^TDtoPolarion101;
  TDtoPolarion101DynArray = array of TDtoPolarion101;

  TDtoPolarion107 = packed record
    Id: RawUtf8;
    Revision: RawUtf8;
    _Type: TPolarionEnumPolarion3;
  end;
  PDtoPolarion107 = ^TDtoPolarion107;
  TDtoPolarion107DynArray = array of TDtoPolarion107;

  TDtoPolarion114 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion114 = ^TDtoPolarion114;

  TDtoPolarion122 = packed record
    Data: TDtoPolarion121DynArray;
  end;
  PDtoPolarion122 = ^TDtoPolarion122;

  TDtoPolarion126 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion126 = ^TDtoPolarion126;
  TDtoPolarion126DynArray = array of TDtoPolarion126;

  TDtoPolarion129 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion129 = ^TDtoPolarion129;
  TDtoPolarion129DynArray = array of TDtoPolarion129;

  TDtoPolarion127 = packed record
    Data: TDtoPolarion129DynArray;
  end;
  PDtoPolarion127 = ^TDtoPolarion127;

  TDtoPolarion132 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion132 = ^TDtoPolarion132;
  TDtoPolarion132DynArray = array of TDtoPolarion132;

  TDtoPolarion135 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion135 = ^TDtoPolarion135;
  TDtoPolarion135DynArray = array of TDtoPolarion135;

  TDtoPolarion133 = packed record
    Data: TDtoPolarion135DynArray;
  end;
  PDtoPolarion133 = ^TDtoPolarion133;

  TDtoPolarion138 = packed record
    Data: TDtoPolarion121DynArray;
  end;
  PDtoPolarion138 = ^TDtoPolarion138;

  TDtoPolarion147 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion8;
  end;
  PDtoPolarion147 = ^TDtoPolarion147;
  TDtoPolarion147DynArray = array of TDtoPolarion147;

  TDtoPolarion153 = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion9;
  end;
  PDtoPolarion153 = ^TDtoPolarion153;
  TDtoPolarion153DynArray = array of TDtoPolarion153;

  TDtoPolarion163 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion163 = ^TDtoPolarion163;

  TDtoPolarion161 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
    Links: TDtoPolarion163;
  end;
  PDtoPolarion161 = ^TDtoPolarion161;
  TDtoPolarion161DynArray = array of TDtoPolarion161;

  // from #/components/schemas/collectionsListPostResponse
  TPolarionCollectionsListPostResponse = packed record
    Data: TDtoPolarion161DynArray;
  end;
  PPolarionCollectionsListPostResponse = ^TPolarionCollectionsListPostResponse;

  TDtoPolarion299 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion299 = ^TDtoPolarion299;

  TDtoPolarion297 = packed record
    ClosedOn: TDateTime;
    Created: TDateTime;
    Description: TDtoPolarion299;
    Id: RawUtf8;
    Name: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion297 = ^TDtoPolarion297;

  TDtoPolarion227 = packed record
    Data: TDtoPolarion121;
  end;
  PDtoPolarion227 = ^TDtoPolarion227;

  TDtoPolarion223 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion223 = ^TDtoPolarion223;

  TDtoPolarion334 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion334 = ^TDtoPolarion334;

  TDtoPolarion337 = packed record
    Author: TDtoPolarion227;
    Documents: TDtoPolarion334;
    DownstreamCollections: TDtoPolarion334;
    Project: TDtoPolarion227;
    ReusedFrom: TDtoPolarion227;
    RichPages: TDtoPolarion334;
    TestRuns: TDtoPolarion334;
    UpstreamCollections: TDtoPolarion334;
  end;
  PDtoPolarion337 = ^TDtoPolarion337;

  TDtoPolarion360 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion360 = ^TDtoPolarion360;

  TDtoPolarion287 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion287 = ^TDtoPolarion287;
  TDtoPolarion287DynArray = array of TDtoPolarion287;

  TDtoPolarion381 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion381 = ^TDtoPolarion381;

  TDtoPolarion378 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion381;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion378 = ^TDtoPolarion378;
  TDtoPolarion378DynArray = array of TDtoPolarion378;

  TDtoPolarion372 = packed record
    Errors: TDtoPolarion378DynArray;
  end;
  PDtoPolarion372 = ^TDtoPolarion372;

  TDtoPolarion293 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion297;
    Relationships: TDtoPolarion337;
    Links: TDtoPolarion360;
    Meta: TDtoPolarion372;
  end;
  PDtoPolarion293 = ^TDtoPolarion293;

  TDtoPolarion383 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion383 = ^TDtoPolarion383;

  // from #/components/schemas/collectionsSingleGetResponse
  TPolarionCollectionsSingleGetResponse = packed record
    Data: TDtoPolarion293;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion383;
  end;
  PPolarionCollectionsSingleGetResponse = ^TPolarionCollectionsSingleGetResponse;

  TDtoPolarion167 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion167 = ^TDtoPolarion167;

  TDtoPolarion170 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion170 = ^TDtoPolarion170;

  TDtoPolarion168 = packed record
    ClosedOn: TDateTime;
    Created: TDateTime;
    Description: TDtoPolarion170;
    Id: RawUtf8;
    Name: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion168 = ^TDtoPolarion168;

  TDtoPolarion174 = packed record
    Data: TDtoPolarion121;
  end;
  PDtoPolarion174 = ^TDtoPolarion174;

  TDtoPolarion179 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion179 = ^TDtoPolarion179;

  TDtoPolarion183 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion183 = ^TDtoPolarion183;

  TDtoPolarion180 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion183;
  end;
  PDtoPolarion180 = ^TDtoPolarion180;

  TDtoPolarion187 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion187 = ^TDtoPolarion187;

  TDtoPolarion191 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion191 = ^TDtoPolarion191;

  TDtoPolarion188 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion191;
  end;
  PDtoPolarion188 = ^TDtoPolarion188;

  TDtoPolarion194 = packed record
    Data: TDtoPolarion121;
  end;
  PDtoPolarion194 = ^TDtoPolarion194;

  TDtoPolarion198 = packed record
    Data: TDtoPolarion121;
  end;
  PDtoPolarion198 = ^TDtoPolarion198;

  TDtoPolarion203 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion203 = ^TDtoPolarion203;

  TDtoPolarion207 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion207 = ^TDtoPolarion207;

  TDtoPolarion204 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion207;
  end;
  PDtoPolarion204 = ^TDtoPolarion204;

  TDtoPolarion211 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion211 = ^TDtoPolarion211;

  TDtoPolarion215 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion215 = ^TDtoPolarion215;

  TDtoPolarion212 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion215;
  end;
  PDtoPolarion212 = ^TDtoPolarion212;

  TDtoPolarion219 = packed record
    TotalCount: integer;
  end;
  PDtoPolarion219 = ^TDtoPolarion219;

  TDtoPolarion220 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion220 = ^TDtoPolarion220;

  TDtoPolarion232 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion232 = ^TDtoPolarion232;

  TDtoPolarion238 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion238 = ^TDtoPolarion238;

  TDtoPolarion248 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion248 = ^TDtoPolarion248;

  TDtoPolarion254 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion254 = ^TDtoPolarion254;

  TDtoPolarion260 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion260 = ^TDtoPolarion260;

  TDtoPolarion224 = packed record
    Author: TDtoPolarion227;
    Documents: TDtoPolarion232;
    DownstreamCollections: TDtoPolarion238;
    Project: TDtoPolarion227;
    ReusedFrom: TDtoPolarion227;
    RichPages: TDtoPolarion248;
    TestRuns: TDtoPolarion254;
    UpstreamCollections: TDtoPolarion260;
  end;
  PDtoPolarion224 = ^TDtoPolarion224;

  TDtoPolarion264 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion264 = ^TDtoPolarion264;

  TDtoPolarion269 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion269 = ^TDtoPolarion269;

  TDtoPolarion272 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion272 = ^TDtoPolarion272;

  TDtoPolarion270 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion272;
  end;
  PDtoPolarion270 = ^TDtoPolarion270;

  TDtoPolarion279 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion279 = ^TDtoPolarion279;

  TDtoPolarion277 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion279;
  end;
  PDtoPolarion277 = ^TDtoPolarion277;

  TDtoPolarion273 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion277;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion273 = ^TDtoPolarion273;
  TDtoPolarion273DynArray = array of TDtoPolarion273;

  TDtoPolarion276 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion276 = ^TDtoPolarion276;

  TDtoPolarion291 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion291 = ^TDtoPolarion291;

  TDtoPolarion288 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion291;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion288 = ^TDtoPolarion288;
  TDtoPolarion288DynArray = array of TDtoPolarion288;

  TDtoPolarion280 = packed record
    Errors: TDtoPolarion288DynArray;
  end;
  PDtoPolarion280 = ^TDtoPolarion280;

  TDtoPolarion284 = packed record
    Id: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion284 = ^TDtoPolarion284;

  TDtoPolarion285 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion285 = ^TDtoPolarion285;

  TDtoPolarion296 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion296 = ^TDtoPolarion296;

  TDtoPolarion306 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion306 = ^TDtoPolarion306;

  TDtoPolarion312 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion312 = ^TDtoPolarion312;

  TDtoPolarion322 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion322 = ^TDtoPolarion322;

  TDtoPolarion328 = packed record
    Data: TDtoPolarion121DynArray;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion328 = ^TDtoPolarion328;

  TDtoPolarion365 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion365 = ^TDtoPolarion365;

  TDtoPolarion370 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion370 = ^TDtoPolarion370;

  TDtoPolarion367 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion370;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion367 = ^TDtoPolarion367;
  TDtoPolarion367DynArray = array of TDtoPolarion367;

  TDtoPolarion376 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion376 = ^TDtoPolarion376;

  TDtoPolarion387 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion387 = ^TDtoPolarion387;

  TDtoPolarion385 = packed record
    Description: TDtoPolarion387;
    Name: RawUtf8;
  end;
  PDtoPolarion385 = ^TDtoPolarion385;

  TDtoPolarion397 = packed record
    Documents: TDtoPolarion227;
    RichPages: TDtoPolarion227;
    TestRuns: TDtoPolarion227;
    UpstreamCollections: TDtoPolarion227;
  end;
  PDtoPolarion397 = ^TDtoPolarion397;

  TDtoPolarion384 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
    Attributes: TDtoPolarion385;
    Relationships: TDtoPolarion397;
  end;
  PDtoPolarion384 = ^TDtoPolarion384;

  // from #/components/schemas/collectionsSinglePatchRequest
  TPolarionCollectionsSinglePatchRequest = packed record
    Data: TDtoPolarion384;
  end;
  PPolarionCollectionsSinglePatchRequest = ^TPolarionCollectionsSinglePatchRequest;

  TDtoPolarion409 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion409 = ^TDtoPolarion409;

  TDtoPolarion407 = packed record
    ClosedOn: TDateTime;
    Created: TDateTime;
    Description: TDtoPolarion409;
    Name: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion407 = ^TDtoPolarion407;

  TDtoPolarion427 = packed record
    Author: TDtoPolarion227;
    Documents: TDtoPolarion227;
    DownstreamCollections: TDtoPolarion227;
    Project: TDtoPolarion227;
    ReusedFrom: TDtoPolarion227;
    RichPages: TDtoPolarion227;
    TestRuns: TDtoPolarion227;
    UpstreamCollections: TDtoPolarion227;
  end;
  PDtoPolarion427 = ^TDtoPolarion427;

  TDtoPolarion445 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion445 = ^TDtoPolarion445;

  TDtoPolarion406 = packed record
    _Type: TPolarionEnumPolarion3;
    Id: RawUtf8;
    Attributes: TDtoPolarion407;
    Relationships: TDtoPolarion427;
    Links: TDtoPolarion445;
  end;
  PDtoPolarion406 = ^TDtoPolarion406;

  // from #/components/schemas/collectionsSinglePostResponse
  TPolarionCollectionsSinglePostResponse = packed record
    Data: TDtoPolarion406;
  end;
  PPolarionCollectionsSinglePostResponse = ^TPolarionCollectionsSinglePostResponse;

  // from #/components/schemas/copyDocumentRequestBody
  TPolarionCopyDocumentRequestBody = packed record
    // Link a copy of the document to the original.
    // - Example: "duplicates"
    LinkOriginalItemsWithRole: RawUtf8;
    // Should outgoing links be removed?
    // - Example: 1
    RemoveOutgoingLinks: boolean;
    // Name for new Document.
    // - Example: "MyDocumentId"
    TargetDocumentName: RawUtf8;
    // Project where new document will be created.
    // - Example: "MyProjectId"
    TargetProjectId: RawUtf8;
    // Space where new document will be created.
    // - Example: "MySpaceId"
    TargetSpaceId: RawUtf8;
  end;
  PPolarionCopyDocumentRequestBody = ^TPolarionCopyDocumentRequestBody;

  // from #/components/schemas/createProjectRequestBody
  TPolarionCreateProjectRequestBody = packed record
    // Location of the new Project to be created.
    // - Example: "MyLocation"
    Location: RawUtf8;
    // Parameters of new Project to be created.
    Params: variant;
    // Id of the new Project to be created.
    // - Example: "MyProjectId"
    ProjectId: RawUtf8;
    // Id of the template to create the new Project from.
    // - Example: "MyProjectTemplateId"
    TemplateId: RawUtf8;
    // Tracker prefix of the new Project to be created.
    // - Example: "MyTrackerPrefix"
    TrackerPrefix: RawUtf8;
  end;
  PPolarionCreateProjectRequestBody = ^TPolarionCreateProjectRequestBody;

  TDtoPolarion449 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion449 = ^TDtoPolarion449;
  TDtoPolarion449DynArray = array of TDtoPolarion449;

  TDtoPolarion450 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion450 = ^TDtoPolarion450;

  TDtoPolarion448 = packed record
    DefaultValue: RawUtf8;
    DependsOn: RawUtf8;
    Description: RawUtf8;
    Id: RawUtf8;
    Name: RawUtf8;
    Parameters: TDtoPolarion449DynArray;
    Required: boolean;
    _Type: TDtoPolarion450;
  end;
  PDtoPolarion448 = ^TDtoPolarion448;
  TDtoPolarion448DynArray = array of TDtoPolarion448;

  TDtoPolarion447 = packed record
    Fields: TDtoPolarion448DynArray;
    ResourceType: RawUtf8;
    TargetType: RawUtf8;
  end;
  PDtoPolarion447 = ^TDtoPolarion447;

  TDtoPolarion446 = packed record
    _Type: TPolarionEnumPolarion10;
    Attributes: TDtoPolarion447;
  end;
  PDtoPolarion446 = ^TDtoPolarion446;
  TDtoPolarion446DynArray = array of TDtoPolarion446;

  // from #/components/schemas/customfieldsListPostRequest
  TPolarionCustomfieldsListPostRequest = packed record
    Data: TDtoPolarion446DynArray;
  end;
  PPolarionCustomfieldsListPostRequest = ^TPolarionCustomfieldsListPostRequest;

  TDtoPolarion456 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion456 = ^TDtoPolarion456;

  TDtoPolarion454 = packed record
    _Type: TPolarionEnumPolarion10;
    Id: RawUtf8;
    Links: TDtoPolarion456;
  end;
  PDtoPolarion454 = ^TDtoPolarion454;
  TDtoPolarion454DynArray = array of TDtoPolarion454;

  // from #/components/schemas/customfieldsListPostResponse
  TPolarionCustomfieldsListPostResponse = packed record
    Data: TDtoPolarion454DynArray;
  end;
  PPolarionCustomfieldsListPostResponse = ^TPolarionCustomfieldsListPostResponse;

  TDtoPolarion453 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion453 = ^TDtoPolarion453;

  TDtoPolarion477 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion477 = ^TDtoPolarion477;
  TDtoPolarion477DynArray = array of TDtoPolarion477;

  TDtoPolarion479 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion479 = ^TDtoPolarion479;

  TDtoPolarion475 = packed record
    DefaultValue: RawUtf8;
    DependsOn: RawUtf8;
    Description: RawUtf8;
    Id: RawUtf8;
    Name: RawUtf8;
    Parameters: TDtoPolarion477DynArray;
    Required: boolean;
    _Type: TDtoPolarion479;
  end;
  PDtoPolarion475 = ^TDtoPolarion475;
  TDtoPolarion475DynArray = array of TDtoPolarion475;

  TDtoPolarion469 = packed record
    Fields: TDtoPolarion475DynArray;
    ResourceType: RawUtf8;
    TargetType: RawUtf8;
  end;
  PDtoPolarion469 = ^TDtoPolarion469;

  TDtoPolarion481 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion481 = ^TDtoPolarion481;

  TDtoPolarion502 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion502 = ^TDtoPolarion502;

  TDtoPolarion499 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion502;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion499 = ^TDtoPolarion499;
  TDtoPolarion499DynArray = array of TDtoPolarion499;

  TDtoPolarion493 = packed record
    Errors: TDtoPolarion499DynArray;
  end;
  PDtoPolarion493 = ^TDtoPolarion493;

  TDtoPolarion457 = packed record
    _Type: TPolarionEnumPolarion10;
    Id: RawUtf8;
    Attributes: TDtoPolarion469;
    Links: TDtoPolarion481;
    Meta: TDtoPolarion493;
  end;
  PDtoPolarion457 = ^TDtoPolarion457;

  TDtoPolarion505 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion505 = ^TDtoPolarion505;

  // from #/components/schemas/customfieldsSingleGetResponse
  TPolarionCustomfieldsSingleGetResponse = packed record
    Data: TDtoPolarion457;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion505;
  end;
  PPolarionCustomfieldsSingleGetResponse = ^TPolarionCustomfieldsSingleGetResponse;

  TDtoPolarion461 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion461 = ^TDtoPolarion461;
  TDtoPolarion461DynArray = array of TDtoPolarion461;

  TDtoPolarion463 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion463 = ^TDtoPolarion463;

  TDtoPolarion466 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion466 = ^TDtoPolarion466;
  TDtoPolarion466DynArray = array of TDtoPolarion466;

  TDtoPolarion468 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion468 = ^TDtoPolarion468;

  TDtoPolarion464 = packed record
    DefaultValue: RawUtf8;
    DependsOn: RawUtf8;
    Description: RawUtf8;
    Id: RawUtf8;
    Name: RawUtf8;
    Parameters: TDtoPolarion466DynArray;
    Required: boolean;
    _Type: TDtoPolarion468;
  end;
  PDtoPolarion464 = ^TDtoPolarion464;
  TDtoPolarion464DynArray = array of TDtoPolarion464;

  TDtoPolarion472 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion472 = ^TDtoPolarion472;
  TDtoPolarion472DynArray = array of TDtoPolarion472;

  TDtoPolarion474 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion474 = ^TDtoPolarion474;

  TDtoPolarion486 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion486 = ^TDtoPolarion486;

  TDtoPolarion491 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion491 = ^TDtoPolarion491;

  TDtoPolarion488 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion491;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion488 = ^TDtoPolarion488;
  TDtoPolarion488DynArray = array of TDtoPolarion488;

  TDtoPolarion497 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion497 = ^TDtoPolarion497;

  TDtoPolarion515 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion515 = ^TDtoPolarion515;
  TDtoPolarion515DynArray = array of TDtoPolarion515;

  TDtoPolarion517 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion517 = ^TDtoPolarion517;

  TDtoPolarion513 = packed record
    DefaultValue: RawUtf8;
    DependsOn: RawUtf8;
    Description: RawUtf8;
    Id: RawUtf8;
    Name: RawUtf8;
    Parameters: TDtoPolarion515DynArray;
    Required: boolean;
    _Type: TDtoPolarion517;
  end;
  PDtoPolarion513 = ^TDtoPolarion513;
  TDtoPolarion513DynArray = array of TDtoPolarion513;

  TDtoPolarion507 = packed record
    Fields: TDtoPolarion513DynArray;
  end;
  PDtoPolarion507 = ^TDtoPolarion507;

  TDtoPolarion506 = packed record
    _Type: TPolarionEnumPolarion10;
    Id: RawUtf8;
    Attributes: TDtoPolarion507;
  end;
  PDtoPolarion506 = ^TDtoPolarion506;

  // from #/components/schemas/customfieldsSinglePatchRequest
  TPolarionCustomfieldsSinglePatchRequest = packed record
    Data: TDtoPolarion506;
  end;
  PPolarionCustomfieldsSinglePatchRequest = ^TPolarionCustomfieldsSinglePatchRequest;

  TDtoPolarion510 = packed record
    Key: RawUtf8;
    Name: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion510 = ^TDtoPolarion510;
  TDtoPolarion510DynArray = array of TDtoPolarion510;

  TDtoPolarion512 = packed record
    Kind: RawUtf8;
  end;
  PDtoPolarion512 = ^TDtoPolarion512;

  TDtoPolarion550 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion550 = ^TDtoPolarion550;

  TDtoPolarion556 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion556 = ^TDtoPolarion556;

  TDtoPolarion562 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion562 = ^TDtoPolarion562;

  TDtoPolarion578 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion578 = ^TDtoPolarion578;

  TDtoPolarion580 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion580 = ^TDtoPolarion580;
  TDtoPolarion580DynArray = array of TDtoPolarion580;

  TDtoPolarion574 = packed record
    Errors: TDtoPolarion580DynArray;
  end;
  PDtoPolarion574 = ^TDtoPolarion574;

  TDtoPolarion548 = packed record
    _Type: TPolarionEnumPolarion11;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion550;
    Relationships: TDtoPolarion556;
    Links: TDtoPolarion562;
    Meta: TDtoPolarion574;
  end;
  PDtoPolarion548 = ^TDtoPolarion548;
  TDtoPolarion548DynArray = array of TDtoPolarion548;

  TDtoPolarion583 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion583 = ^TDtoPolarion583;

  // from #/components/schemas/document_attachmentsListGetResponse
  TPolarionDocumentAttachmentsListGetResponse = packed record
    Data: TDtoPolarion548DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion583;
    Meta: TDtoPolarion223;
  end;
  PPolarionDocumentAttachmentsListGetResponse = ^TPolarionDocumentAttachmentsListGetResponse;

  TDtoPolarion519 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion519 = ^TDtoPolarion519;

  TDtoPolarion520 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion520 = ^TDtoPolarion520;

  TDtoPolarion525 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion525 = ^TDtoPolarion525;

  TDtoPolarion530 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion530 = ^TDtoPolarion530;

  TDtoPolarion535 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion535 = ^TDtoPolarion535;

  TDtoPolarion532 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion535;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion532 = ^TDtoPolarion532;
  TDtoPolarion532DynArray = array of TDtoPolarion532;

  TDtoPolarion546 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion546 = ^TDtoPolarion546;

  TDtoPolarion543 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion546;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion543 = ^TDtoPolarion543;
  TDtoPolarion543DynArray = array of TDtoPolarion543;

  TDtoPolarion537 = packed record
    Errors: TDtoPolarion543DynArray;
  end;
  PDtoPolarion537 = ^TDtoPolarion537;

  TDtoPolarion541 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion541 = ^TDtoPolarion541;

  TDtoPolarion567 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion567 = ^TDtoPolarion567;

  TDtoPolarion572 = packed record
    // String indicating which URI query parameter caused the error.
    // - Example: "revision"
    Parameter: RawUtf8;
    // JSON Pointer to the associated entity in the request document.
    // - Example: "$.data"
    Pointer: RawUtf8;
    // Resource causing the error.
    Resource: TDtoPolarion287;
  end;
  PDtoPolarion572 = ^TDtoPolarion572;

  TDtoPolarion569 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion572;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion569 = ^TDtoPolarion569;
  TDtoPolarion569DynArray = array of TDtoPolarion569;

  TDtoPolarion586 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion586 = ^TDtoPolarion586;

  TDtoPolarion585 = packed record
    _Type: TPolarionEnumPolarion11;
    Attributes: TDtoPolarion586;
    Lid: RawUtf8;
  end;
  PDtoPolarion585 = ^TDtoPolarion585;
  TDtoPolarion585DynArray = array of TDtoPolarion585;

  // from #/components/schemas/document_attachmentsListPostRequest
  TPolarionDocumentAttachmentsListPostRequest = packed record
    Data: TDtoPolarion585DynArray;
  end;
  PPolarionDocumentAttachmentsListPostRequest = ^TPolarionDocumentAttachmentsListPostRequest;

  TDtoPolarion592 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion592 = ^TDtoPolarion592;

  TDtoPolarion590 = packed record
    _Type: TPolarionEnumPolarion11;
    Id: RawUtf8;
    Links: TDtoPolarion592;
  end;
  PDtoPolarion590 = ^TDtoPolarion590;
  TDtoPolarion590DynArray = array of TDtoPolarion590;

  // from #/components/schemas/document_attachmentsListPostResponse
  TPolarionDocumentAttachmentsListPostResponse = packed record
    Data: TDtoPolarion590DynArray;
  end;
  PPolarionDocumentAttachmentsListPostResponse = ^TPolarionDocumentAttachmentsListPostResponse;

  TDtoPolarion589 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion589 = ^TDtoPolarion589;

  TDtoPolarion624 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion624 = ^TDtoPolarion624;

  TDtoPolarion630 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion630 = ^TDtoPolarion630;

  TDtoPolarion636 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion636 = ^TDtoPolarion636;

  TDtoPolarion648 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion648 = ^TDtoPolarion648;
  TDtoPolarion648DynArray = array of TDtoPolarion648;

  TDtoPolarion644 = packed record
    Errors: TDtoPolarion648DynArray;
  end;
  PDtoPolarion644 = ^TDtoPolarion644;

  TDtoPolarion622 = packed record
    _Type: TPolarionEnumPolarion11;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion624;
    Relationships: TDtoPolarion630;
    Links: TDtoPolarion636;
    Meta: TDtoPolarion644;
  end;
  PDtoPolarion622 = ^TDtoPolarion622;

  TDtoPolarion652 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion652 = ^TDtoPolarion652;

  // from #/components/schemas/document_attachmentsSingleGetResponse
  TPolarionDocumentAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion622;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion652;
  end;
  PPolarionDocumentAttachmentsSingleGetResponse = ^TPolarionDocumentAttachmentsSingleGetResponse;

  TDtoPolarion595 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion595 = ^TDtoPolarion595;

  TDtoPolarion601 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion601 = ^TDtoPolarion601;

  TDtoPolarion607 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion607 = ^TDtoPolarion607;

  TDtoPolarion612 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion612 = ^TDtoPolarion612;
  TDtoPolarion612DynArray = array of TDtoPolarion612;

  TDtoPolarion619 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion619 = ^TDtoPolarion619;
  TDtoPolarion619DynArray = array of TDtoPolarion619;

  TDtoPolarion615 = packed record
    Errors: TDtoPolarion619DynArray;
  end;
  PDtoPolarion615 = ^TDtoPolarion615;

  TDtoPolarion641 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion641 = ^TDtoPolarion641;
  TDtoPolarion641DynArray = array of TDtoPolarion641;

  TDtoPolarion657 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion657 = ^TDtoPolarion657;

  TDtoPolarion655 = packed record
    _Type: TPolarionEnumPolarion11;
    Id: RawUtf8;
    Attributes: TDtoPolarion657;
  end;
  PDtoPolarion655 = ^TDtoPolarion655;

  // from #/components/schemas/document_attachmentsSinglePatchRequest
  TPolarionDocumentAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion655;
  end;
  PPolarionDocumentAttachmentsSinglePatchRequest = ^TPolarionDocumentAttachmentsSinglePatchRequest;

  TDtoPolarion654 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion654 = ^TDtoPolarion654;

  TDtoPolarion694 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion694 = ^TDtoPolarion694;

  TDtoPolarion692 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion694;
  end;
  PDtoPolarion692 = ^TDtoPolarion692;

  TDtoPolarion705 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion705 = ^TDtoPolarion705;

  TDtoPolarion716 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion716 = ^TDtoPolarion716;

  TDtoPolarion728 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion728 = ^TDtoPolarion728;
  TDtoPolarion728DynArray = array of TDtoPolarion728;

  TDtoPolarion724 = packed record
    Errors: TDtoPolarion728DynArray;
  end;
  PDtoPolarion724 = ^TDtoPolarion724;

  TDtoPolarion688 = packed record
    _Type: TPolarionEnumPolarion12;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion692;
    Relationships: TDtoPolarion705;
    Links: TDtoPolarion716;
    Meta: TDtoPolarion724;
  end;
  PDtoPolarion688 = ^TDtoPolarion688;
  TDtoPolarion688DynArray = array of TDtoPolarion688;

  TDtoPolarion732 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion732 = ^TDtoPolarion732;

  // from #/components/schemas/document_commentsListGetResponse
  TPolarionDocumentCommentsListGetResponse = packed record
    Data: TDtoPolarion688DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion732;
    Meta: TDtoPolarion223;
  end;
  PPolarionDocumentCommentsListGetResponse = ^TPolarionDocumentCommentsListGetResponse;

  TDtoPolarion661 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion661 = ^TDtoPolarion661;

  TDtoPolarion659 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion661;
  end;
  PDtoPolarion659 = ^TDtoPolarion659;

  TDtoPolarion662 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion662 = ^TDtoPolarion662;

  TDtoPolarion673 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion673 = ^TDtoPolarion673;

  TDtoPolarion678 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion678 = ^TDtoPolarion678;
  TDtoPolarion678DynArray = array of TDtoPolarion678;

  TDtoPolarion685 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion685 = ^TDtoPolarion685;
  TDtoPolarion685DynArray = array of TDtoPolarion685;

  TDtoPolarion681 = packed record
    Errors: TDtoPolarion685DynArray;
  end;
  PDtoPolarion681 = ^TDtoPolarion681;

  TDtoPolarion691 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion691 = ^TDtoPolarion691;

  TDtoPolarion721 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion721 = ^TDtoPolarion721;
  TDtoPolarion721DynArray = array of TDtoPolarion721;

  TDtoPolarion749 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion749 = ^TDtoPolarion749;

  TDtoPolarion747 = packed record
    Resolved: boolean;
    Text: TDtoPolarion749;
  end;
  PDtoPolarion747 = ^TDtoPolarion747;

  TDtoPolarion755 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion755 = ^TDtoPolarion755;

  TDtoPolarion743 = packed record
    _Type: TPolarionEnumPolarion12;
    Attributes: TDtoPolarion747;
    Relationships: TDtoPolarion755;
  end;
  PDtoPolarion743 = ^TDtoPolarion743;
  TDtoPolarion743DynArray = array of TDtoPolarion743;

  // from #/components/schemas/document_commentsListPostRequest
  TPolarionDocumentCommentsListPostRequest = packed record
    Data: TDtoPolarion743DynArray;
  end;
  PPolarionDocumentCommentsListPostRequest = ^TPolarionDocumentCommentsListPostRequest;

  TDtoPolarion737 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion737 = ^TDtoPolarion737;

  TDtoPolarion735 = packed record
    Resolved: boolean;
    Text: TDtoPolarion737;
  end;
  PDtoPolarion735 = ^TDtoPolarion735;

  TDtoPolarion738 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion738 = ^TDtoPolarion738;

  TDtoPolarion746 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion746 = ^TDtoPolarion746;

  TDtoPolarion765 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion765 = ^TDtoPolarion765;

  TDtoPolarion763 = packed record
    _Type: TPolarionEnumPolarion12;
    Id: RawUtf8;
    Links: TDtoPolarion765;
  end;
  PDtoPolarion763 = ^TDtoPolarion763;
  TDtoPolarion763DynArray = array of TDtoPolarion763;

  // from #/components/schemas/document_commentsListPostResponse
  TPolarionDocumentCommentsListPostResponse = packed record
    Data: TDtoPolarion763DynArray;
  end;
  PPolarionDocumentCommentsListPostResponse = ^TPolarionDocumentCommentsListPostResponse;

  TDtoPolarion762 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion762 = ^TDtoPolarion762;

  TDtoPolarion812 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion812 = ^TDtoPolarion812;
  TDtoPolarion812DynArray = array of TDtoPolarion812;

  TDtoPolarion810 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion810 = ^TDtoPolarion810;

  TDtoPolarion823 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion823 = ^TDtoPolarion823;

  TDtoPolarion834 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion834 = ^TDtoPolarion834;

  TDtoPolarion799 = packed record
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
  end;
  PDtoPolarion799 = ^TDtoPolarion799;
  TDtoPolarion799DynArray = array of TDtoPolarion799;

  TDtoPolarion839 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion839 = ^TDtoPolarion839;

  TDtoPolarion806 = packed record
    _Type: TPolarionEnumPolarion12;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion810;
    Relationships: TDtoPolarion823;
    Links: TDtoPolarion834;
    Meta: TDtoPolarion839;
  end;
  PDtoPolarion806 = ^TDtoPolarion806;

  TDtoPolarion844 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion844 = ^TDtoPolarion844;

  // from #/components/schemas/document_commentsSingleGetResponse
  TPolarionDocumentCommentsSingleGetResponse = packed record
    Data: TDtoPolarion806;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion844;
  end;
  PPolarionDocumentCommentsSingleGetResponse = ^TPolarionDocumentCommentsSingleGetResponse;

  TDtoPolarion769 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion769 = ^TDtoPolarion769;

  TDtoPolarion772 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion772 = ^TDtoPolarion772;

  TDtoPolarion770 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion772;
  end;
  PDtoPolarion770 = ^TDtoPolarion770;

  TDtoPolarion783 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion783 = ^TDtoPolarion783;

  TDtoPolarion794 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion794 = ^TDtoPolarion794;

  TDtoPolarion802 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion802 = ^TDtoPolarion802;

  TDtoPolarion809 = packed record
    _Type: TPolarionEnumPolarion4;
    Value: RawUtf8;
  end;
  PDtoPolarion809 = ^TDtoPolarion809;

  TDtoPolarion849 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion849 = ^TDtoPolarion849;

  TDtoPolarion847 = packed record
    _Type: TPolarionEnumPolarion12;
    Id: RawUtf8;
    Attributes: TDtoPolarion849;
  end;
  PDtoPolarion847 = ^TDtoPolarion847;

  // from #/components/schemas/document_commentsSinglePatchRequest
  TPolarionDocumentCommentsSinglePatchRequest = packed record
    Data: TDtoPolarion847;
  end;
  PPolarionDocumentCommentsSinglePatchRequest = ^TPolarionDocumentCommentsSinglePatchRequest;

  TDtoPolarion846 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion846 = ^TDtoPolarion846;

  TDtoPolarion871 = packed record
    Content: RawUtf8;
    _External: boolean;
    Id: RawUtf8;
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion871 = ^TDtoPolarion871;

  TDtoPolarion879 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion879 = ^TDtoPolarion879;

  TDtoPolarion887 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion887 = ^TDtoPolarion887;

  TDtoPolarion892 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion892 = ^TDtoPolarion892;

  TDtoPolarion869 = packed record
    _Type: TPolarionEnumPolarion13;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion871;
    Relationships: TDtoPolarion879;
    Links: TDtoPolarion887;
    Meta: TDtoPolarion892;
  end;
  PDtoPolarion869 = ^TDtoPolarion869;
  TDtoPolarion869DynArray = array of TDtoPolarion869;

  TDtoPolarion897 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion897 = ^TDtoPolarion897;

  // from #/components/schemas/document_partsListGetResponse
  TPolarionDocumentPartsListGetResponse = packed record
    Data: TDtoPolarion869DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion897;
    Meta: TDtoPolarion223;
  end;
  PPolarionDocumentPartsListGetResponse = ^TPolarionDocumentPartsListGetResponse;

  TDtoPolarion851 = packed record
    Content: RawUtf8;
    _External: boolean;
    Id: RawUtf8;
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion851 = ^TDtoPolarion851;

  TDtoPolarion852 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion852 = ^TDtoPolarion852;

  TDtoPolarion860 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion860 = ^TDtoPolarion860;

  TDtoPolarion865 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion865 = ^TDtoPolarion865;

  TDtoPolarion917 = packed record
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion917 = ^TDtoPolarion917;

  TDtoPolarion925 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion925 = ^TDtoPolarion925;

  TDtoPolarion915 = packed record
    _Type: TPolarionEnumPolarion13;
    Attributes: TDtoPolarion917;
    Relationships: TDtoPolarion925;
  end;
  PDtoPolarion915 = ^TDtoPolarion915;
  TDtoPolarion915DynArray = array of TDtoPolarion915;

  // from #/components/schemas/document_partsListPostRequest
  TPolarionDocumentPartsListPostRequest = packed record
    Data: TDtoPolarion915DynArray;
  end;
  PPolarionDocumentPartsListPostRequest = ^TPolarionDocumentPartsListPostRequest;

  TDtoPolarion900 = packed record
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion900 = ^TDtoPolarion900;

  TDtoPolarion908 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion908 = ^TDtoPolarion908;

  TDtoPolarion937 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion937 = ^TDtoPolarion937;

  TDtoPolarion935 = packed record
    _Type: TPolarionEnumPolarion13;
    Id: RawUtf8;
    Links: TDtoPolarion937;
  end;
  PDtoPolarion935 = ^TDtoPolarion935;
  TDtoPolarion935DynArray = array of TDtoPolarion935;

  // from #/components/schemas/document_partsListPostResponse
  TPolarionDocumentPartsListPostResponse = packed record
    Data: TDtoPolarion935DynArray;
  end;
  PPolarionDocumentPartsListPostResponse = ^TPolarionDocumentPartsListPostResponse;

  TDtoPolarion934 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion934 = ^TDtoPolarion934;

  TDtoPolarion967 = packed record
    Content: RawUtf8;
    _External: boolean;
    Id: RawUtf8;
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion967 = ^TDtoPolarion967;

  TDtoPolarion975 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion975 = ^TDtoPolarion975;

  TDtoPolarion983 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion983 = ^TDtoPolarion983;

  TDtoPolarion988 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion988 = ^TDtoPolarion988;

  TDtoPolarion965 = packed record
    _Type: TPolarionEnumPolarion13;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion967;
    Relationships: TDtoPolarion975;
    Links: TDtoPolarion983;
    Meta: TDtoPolarion988;
  end;
  PDtoPolarion965 = ^TDtoPolarion965;

  TDtoPolarion993 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion993 = ^TDtoPolarion993;

  // from #/components/schemas/document_partsSingleGetResponse
  TPolarionDocumentPartsSingleGetResponse = packed record
    Data: TDtoPolarion965;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionDocumentPartsSingleGetResponse = ^TPolarionDocumentPartsSingleGetResponse;

  TDtoPolarion940 = packed record
    Content: RawUtf8;
    _External: boolean;
    Id: RawUtf8;
    Layout: integer;
    Level: integer;
    _Type: RawUtf8;
  end;
  PDtoPolarion940 = ^TDtoPolarion940;

  TDtoPolarion948 = packed record
    NextPart: TDtoPolarion227;
    PreviousPart: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion948 = ^TDtoPolarion948;

  TDtoPolarion956 = packed record
    _Self: RawUtf8;
  end;
  PDtoPolarion956 = ^TDtoPolarion956;

  TDtoPolarion961 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion961 = ^TDtoPolarion961;

  TDtoPolarion1050 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1050 = ^TDtoPolarion1050;

  TDtoPolarion1056 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1056 = ^TDtoPolarion1056;
  TDtoPolarion1056DynArray = array of TDtoPolarion1056;

  TDtoPolarion1054 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1056DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1054 = ^TDtoPolarion1054;
  TDtoPolarion1054DynArray = array of TDtoPolarion1054;

  TDtoPolarion1047 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion1050;
    RenderingLayouts: TDtoPolarion1054DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1047 = ^TDtoPolarion1047;

  TDtoPolarion1099 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1099 = ^TDtoPolarion1099;

  TDtoPolarion1096 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1099;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1096 = ^TDtoPolarion1096;

  TDtoPolarion1113 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1113 = ^TDtoPolarion1113;

  TDtoPolarion1110 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1113;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1110 = ^TDtoPolarion1110;

  TDtoPolarion1090 = packed record
    Attachments: TDtoPolarion1096;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1110;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1090 = ^TDtoPolarion1090;

  TDtoPolarion1128 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion1128 = ^TDtoPolarion1128;

  TDtoPolarion1036 = packed record
    _Type: TPolarionEnumPolarion6;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1047;
    Relationships: TDtoPolarion1090;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1128;
  end;
  PDtoPolarion1036 = ^TDtoPolarion1036;
  TDtoPolarion1036DynArray = array of TDtoPolarion1036;

  TDtoPolarion1133 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1133 = ^TDtoPolarion1133;

  // from #/components/schemas/documentsListGetResponse
  TPolarionDocumentsListGetResponse = packed record
    Data: TDtoPolarion1036DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1133;
    Meta: TDtoPolarion223;
  end;
  PPolarionDocumentsListGetResponse = ^TPolarionDocumentsListGetResponse;

  TDtoPolarion997 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion997 = ^TDtoPolarion997;

  TDtoPolarion999 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion999 = ^TDtoPolarion999;
  TDtoPolarion999DynArray = array of TDtoPolarion999;

  TDtoPolarion998 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion999DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion998 = ^TDtoPolarion998;
  TDtoPolarion998DynArray = array of TDtoPolarion998;

  TDtoPolarion995 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion997;
    RenderingLayouts: TDtoPolarion998DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion995 = ^TDtoPolarion995;

  TDtoPolarion1003 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1003 = ^TDtoPolarion1003;

  TDtoPolarion1001 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1003;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1001 = ^TDtoPolarion1001;

  TDtoPolarion1017 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1017 = ^TDtoPolarion1017;

  TDtoPolarion1014 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1017;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1014 = ^TDtoPolarion1014;

  TDtoPolarion1000 = packed record
    Attachments: TDtoPolarion1001;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1014;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1000 = ^TDtoPolarion1000;

  TDtoPolarion1012 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1012 = ^TDtoPolarion1012;

  TDtoPolarion1032 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion1032 = ^TDtoPolarion1032;

  TDtoPolarion1040 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1040 = ^TDtoPolarion1040;

  TDtoPolarion1043 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1043 = ^TDtoPolarion1043;
  TDtoPolarion1043DynArray = array of TDtoPolarion1043;

  TDtoPolarion1046 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1046 = ^TDtoPolarion1046;
  TDtoPolarion1046DynArray = array of TDtoPolarion1046;

  TDtoPolarion1044 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1046DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1044 = ^TDtoPolarion1044;
  TDtoPolarion1044DynArray = array of TDtoPolarion1044;

  TDtoPolarion1053 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1053 = ^TDtoPolarion1053;
  TDtoPolarion1053DynArray = array of TDtoPolarion1053;

  TDtoPolarion1061 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1061 = ^TDtoPolarion1061;

  TDtoPolarion1066 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1066 = ^TDtoPolarion1066;

  TDtoPolarion1063 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1066;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1063 = ^TDtoPolarion1063;

  TDtoPolarion1075 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1075 = ^TDtoPolarion1075;

  TDtoPolarion1080 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1080 = ^TDtoPolarion1080;

  TDtoPolarion1077 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1080;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1077 = ^TDtoPolarion1077;

  TDtoPolarion1094 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1094 = ^TDtoPolarion1094;

  TDtoPolarion1108 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1108 = ^TDtoPolarion1108;

  TDtoPolarion1160 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1160 = ^TDtoPolarion1160;

  TDtoPolarion1166 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1166 = ^TDtoPolarion1166;
  TDtoPolarion1166DynArray = array of TDtoPolarion1166;

  TDtoPolarion1164 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1166DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1164 = ^TDtoPolarion1164;
  TDtoPolarion1164DynArray = array of TDtoPolarion1164;

  TDtoPolarion1157 = packed record
    AutoSuspect: boolean;
    HomePageContent: TDtoPolarion812;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion1160;
    RenderingLayouts: TDtoPolarion1164DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1157 = ^TDtoPolarion1157;

  TDtoPolarion1146 = packed record
    _Type: TPolarionEnumPolarion6;
    Attributes: TDtoPolarion1157;
  end;
  PDtoPolarion1146 = ^TDtoPolarion1146;
  TDtoPolarion1146DynArray = array of TDtoPolarion1146;

  // from #/components/schemas/documentsListPostRequest
  TPolarionDocumentsListPostRequest = packed record
    Data: TDtoPolarion1146DynArray;
  end;
  PPolarionDocumentsListPostRequest = ^TPolarionDocumentsListPostRequest;

  TDtoPolarion1139 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1139 = ^TDtoPolarion1139;

  TDtoPolarion1145 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1145 = ^TDtoPolarion1145;
  TDtoPolarion1145DynArray = array of TDtoPolarion1145;

  TDtoPolarion1143 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1145DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1143 = ^TDtoPolarion1143;
  TDtoPolarion1143DynArray = array of TDtoPolarion1143;

  TDtoPolarion1136 = packed record
    AutoSuspect: boolean;
    HomePageContent: TDtoPolarion812;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion1139;
    RenderingLayouts: TDtoPolarion1143DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1136 = ^TDtoPolarion1136;

  TDtoPolarion1142 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1142 = ^TDtoPolarion1142;
  TDtoPolarion1142DynArray = array of TDtoPolarion1142;

  TDtoPolarion1150 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1150 = ^TDtoPolarion1150;

  TDtoPolarion1153 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1153 = ^TDtoPolarion1153;
  TDtoPolarion1153DynArray = array of TDtoPolarion1153;

  TDtoPolarion1156 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1156 = ^TDtoPolarion1156;
  TDtoPolarion1156DynArray = array of TDtoPolarion1156;

  TDtoPolarion1154 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1156DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1154 = ^TDtoPolarion1154;
  TDtoPolarion1154DynArray = array of TDtoPolarion1154;

  TDtoPolarion1163 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1163 = ^TDtoPolarion1163;
  TDtoPolarion1163DynArray = array of TDtoPolarion1163;

  TDtoPolarion1169 = packed record
    _Type: TPolarionEnumPolarion6;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion1169 = ^TDtoPolarion1169;
  TDtoPolarion1169DynArray = array of TDtoPolarion1169;

  // from #/components/schemas/documentsListPostResponse
  TPolarionDocumentsListPostResponse = packed record
    Data: TDtoPolarion1169DynArray;
  end;
  PPolarionDocumentsListPostResponse = ^TPolarionDocumentsListPostResponse;

  TDtoPolarion1281 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1281 = ^TDtoPolarion1281;

  TDtoPolarion1287 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1287 = ^TDtoPolarion1287;
  TDtoPolarion1287DynArray = array of TDtoPolarion1287;

  TDtoPolarion1285 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1287DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1285 = ^TDtoPolarion1285;
  TDtoPolarion1285DynArray = array of TDtoPolarion1285;

  TDtoPolarion1278 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion1281;
    RenderingLayouts: TDtoPolarion1285DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1278 = ^TDtoPolarion1278;

  TDtoPolarion1292 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1292 = ^TDtoPolarion1292;

  TDtoPolarion1323 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1323 = ^TDtoPolarion1323;

  TDtoPolarion1335 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1335 = ^TDtoPolarion1335;

  TDtoPolarion1318 = packed record
    Attachments: TDtoPolarion1323;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1335;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1318 = ^TDtoPolarion1318;

  TDtoPolarion1352 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion1352 = ^TDtoPolarion1352;

  TDtoPolarion1267 = packed record
    _Type: TPolarionEnumPolarion6;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1278;
    Relationships: TDtoPolarion1318;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1267 = ^TDtoPolarion1267;

  // from #/components/schemas/documentsSingleGetResponse
  TPolarionDocumentsSingleGetResponse = packed record
    Data: TDtoPolarion1267;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionDocumentsSingleGetResponse = ^TPolarionDocumentsSingleGetResponse;

  TDtoPolarion1175 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1175 = ^TDtoPolarion1175;

  TDtoPolarion1178 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1178 = ^TDtoPolarion1178;
  TDtoPolarion1178DynArray = array of TDtoPolarion1178;

  TDtoPolarion1181 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1181 = ^TDtoPolarion1181;
  TDtoPolarion1181DynArray = array of TDtoPolarion1181;

  TDtoPolarion1179 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1181DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1179 = ^TDtoPolarion1179;
  TDtoPolarion1179DynArray = array of TDtoPolarion1179;

  TDtoPolarion1185 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1185 = ^TDtoPolarion1185;

  TDtoPolarion1191 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1191 = ^TDtoPolarion1191;
  TDtoPolarion1191DynArray = array of TDtoPolarion1191;

  TDtoPolarion1189 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1191DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1189 = ^TDtoPolarion1189;
  TDtoPolarion1189DynArray = array of TDtoPolarion1189;

  TDtoPolarion1182 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    ModuleName: RawUtf8;
    OutlineNumbering: TDtoPolarion1185;
    RenderingLayouts: TDtoPolarion1189DynArray;
    Status: RawUtf8;
    StructureLinkRole: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1182 = ^TDtoPolarion1182;

  TDtoPolarion1188 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1188 = ^TDtoPolarion1188;
  TDtoPolarion1188DynArray = array of TDtoPolarion1188;

  TDtoPolarion1196 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1196 = ^TDtoPolarion1196;

  TDtoPolarion1201 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1201 = ^TDtoPolarion1201;

  TDtoPolarion1198 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1201;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1198 = ^TDtoPolarion1198;

  TDtoPolarion1210 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1210 = ^TDtoPolarion1210;

  TDtoPolarion1215 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1215 = ^TDtoPolarion1215;

  TDtoPolarion1212 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1215;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1212 = ^TDtoPolarion1212;

  TDtoPolarion1234 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1234 = ^TDtoPolarion1234;

  TDtoPolarion1231 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1234;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1231 = ^TDtoPolarion1231;

  TDtoPolarion1248 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1248 = ^TDtoPolarion1248;

  TDtoPolarion1245 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1248;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1245 = ^TDtoPolarion1245;

  TDtoPolarion1225 = packed record
    Attachments: TDtoPolarion1231;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1245;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1225 = ^TDtoPolarion1225;

  TDtoPolarion1229 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1229 = ^TDtoPolarion1229;

  TDtoPolarion1243 = packed record
    Related: RawUtf8;
  end;
  PDtoPolarion1243 = ^TDtoPolarion1243;

  TDtoPolarion1263 = packed record
    Errors: TDtoPolarion799DynArray;
  end;
  PDtoPolarion1263 = ^TDtoPolarion1263;

  TDtoPolarion1271 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1271 = ^TDtoPolarion1271;

  TDtoPolarion1274 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1274 = ^TDtoPolarion1274;
  TDtoPolarion1274DynArray = array of TDtoPolarion1274;

  TDtoPolarion1277 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1277 = ^TDtoPolarion1277;
  TDtoPolarion1277DynArray = array of TDtoPolarion1277;

  TDtoPolarion1275 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1277DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1275 = ^TDtoPolarion1275;
  TDtoPolarion1275DynArray = array of TDtoPolarion1275;

  TDtoPolarion1284 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1284 = ^TDtoPolarion1284;
  TDtoPolarion1284DynArray = array of TDtoPolarion1284;

  TDtoPolarion1294 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1294 = ^TDtoPolarion1294;

  TDtoPolarion1306 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion1306 = ^TDtoPolarion1306;

  TDtoPolarion1379 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1379 = ^TDtoPolarion1379;

  TDtoPolarion1364 = packed record
    Key: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion1364 = ^TDtoPolarion1364;
  TDtoPolarion1364DynArray = array of TDtoPolarion1364;

  TDtoPolarion1382 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1382 = ^TDtoPolarion1382;
  TDtoPolarion1382DynArray = array of TDtoPolarion1382;

  TDtoPolarion1376 = packed record
    AutoSuspect: boolean;
    HomePageContent: TDtoPolarion812;
    OutlineNumbering: TDtoPolarion1379;
    RenderingLayouts: TDtoPolarion1382DynArray;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1376 = ^TDtoPolarion1376;

  TDtoPolarion1367 = packed record
    _Type: TPolarionEnumPolarion6;
    Id: RawUtf8;
    Attributes: TDtoPolarion1376;
  end;
  PDtoPolarion1367 = ^TDtoPolarion1367;

  // from #/components/schemas/documentsSinglePatchRequest
  TPolarionDocumentsSinglePatchRequest = packed record
    Data: TDtoPolarion1367;
  end;
  PPolarionDocumentsSinglePatchRequest = ^TPolarionDocumentsSinglePatchRequest;

  TDtoPolarion1361 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1361 = ^TDtoPolarion1361;

  TDtoPolarion1365 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1365 = ^TDtoPolarion1365;
  TDtoPolarion1365DynArray = array of TDtoPolarion1365;

  TDtoPolarion1358 = packed record
    AutoSuspect: boolean;
    HomePageContent: TDtoPolarion812;
    OutlineNumbering: TDtoPolarion1361;
    RenderingLayouts: TDtoPolarion1365DynArray;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1358 = ^TDtoPolarion1358;

  TDtoPolarion1371 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1371 = ^TDtoPolarion1371;

  TDtoPolarion1374 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1374 = ^TDtoPolarion1374;
  TDtoPolarion1374DynArray = array of TDtoPolarion1374;

  TDtoPolarion1453 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1453 = ^TDtoPolarion1453;

  TDtoPolarion1456 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1456 = ^TDtoPolarion1456;
  TDtoPolarion1456DynArray = array of TDtoPolarion1456;

  TDtoPolarion1450 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    OutlineNumbering: TDtoPolarion1453;
    RenderingLayouts: TDtoPolarion1456DynArray;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1450 = ^TDtoPolarion1450;

  TDtoPolarion1487 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1487 = ^TDtoPolarion1487;

  TDtoPolarion1497 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1497 = ^TDtoPolarion1497;

  TDtoPolarion1483 = packed record
    Attachments: TDtoPolarion1487;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1497;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1483 = ^TDtoPolarion1483;

  TDtoPolarion1441 = packed record
    _Type: TPolarionEnumPolarion6;
    Id: RawUtf8;
    Attributes: TDtoPolarion1450;
    Relationships: TDtoPolarion1483;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion1441 = ^TDtoPolarion1441;

  // from #/components/schemas/documentsSinglePostResponse
  TPolarionDocumentsSinglePostResponse = packed record
    Data: TDtoPolarion1441;
  end;
  PPolarionDocumentsSinglePostResponse = ^TPolarionDocumentsSinglePostResponse;

  TDtoPolarion1388 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1388 = ^TDtoPolarion1388;

  TDtoPolarion1391 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1391 = ^TDtoPolarion1391;
  TDtoPolarion1391DynArray = array of TDtoPolarion1391;

  TDtoPolarion1385 = packed record
    AutoSuspect: boolean;
    BranchedWithInitializedFields: TRawUtf8DynArray;
    BranchedWithQuery: RawUtf8;
    Created: TDateTime;
    DerivedFields: TRawUtf8DynArray;
    DerivedFromLinkRole: RawUtf8;
    HomePageContent: TDtoPolarion812;
    ModuleFolder: RawUtf8;
    OutlineNumbering: TDtoPolarion1388;
    RenderingLayouts: TDtoPolarion1391DynArray;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UsesOutlineNumbering: boolean;
  end;
  PDtoPolarion1385 = ^TDtoPolarion1385;

  TDtoPolarion1394 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1394 = ^TDtoPolarion1394;

  TDtoPolarion1404 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1404 = ^TDtoPolarion1404;

  TDtoPolarion1419 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1419 = ^TDtoPolarion1419;

  TDtoPolarion1429 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1429 = ^TDtoPolarion1429;

  TDtoPolarion1415 = packed record
    Attachments: TDtoPolarion1419;
    Author: TDtoPolarion227;
    BranchedFrom: TDtoPolarion227;
    Comments: TDtoPolarion1429;
    DerivedFrom: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    _Variant: TDtoPolarion227;
  end;
  PDtoPolarion1415 = ^TDtoPolarion1415;

  TDtoPolarion1445 = packed record
    Prefix: RawUtf8;
  end;
  PDtoPolarion1445 = ^TDtoPolarion1445;

  TDtoPolarion1448 = packed record
    _Label: RawUtf8;
    Layouter: RawUtf8;
    Properties: TDtoPolarion1364DynArray;
    _Type: RawUtf8;
  end;
  PDtoPolarion1448 = ^TDtoPolarion1448;
  TDtoPolarion1448DynArray = array of TDtoPolarion1448;

  TDtoPolarion1462 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1462 = ^TDtoPolarion1462;

  TDtoPolarion1472 = packed record
    Data: TDtoPolarion287DynArray;
    Links: TDtoPolarion1292;
  end;
  PDtoPolarion1472 = ^TDtoPolarion1472;

  TDtoPolarion1523 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1523 = ^TDtoPolarion1523;
  TDtoPolarion1523DynArray = array of TDtoPolarion1523;

  TDtoPolarion1521 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1523DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1521 = ^TDtoPolarion1521;

  TDtoPolarion1517 = packed record
    _Type: TPolarionEnumPolarion14;
    Id: RawUtf8;
    Attributes: TDtoPolarion1521;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1517 = ^TDtoPolarion1517;
  TDtoPolarion1517DynArray = array of TDtoPolarion1517;

  TDtoPolarion1530 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1530 = ^TDtoPolarion1530;

  // from #/components/schemas/enumerationsListGetResponse
  TPolarionEnumerationsListGetResponse = packed record
    Data: TDtoPolarion1517DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1530;
    Meta: TDtoPolarion223;
  end;
  PPolarionEnumerationsListGetResponse = ^TPolarionEnumerationsListGetResponse;

  TDtoPolarion1511 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1511 = ^TDtoPolarion1511;
  TDtoPolarion1511DynArray = array of TDtoPolarion1511;

  TDtoPolarion1510 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1511DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1510 = ^TDtoPolarion1510;

  TDtoPolarion1520 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1520 = ^TDtoPolarion1520;
  TDtoPolarion1520DynArray = array of TDtoPolarion1520;

  TDtoPolarion1545 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1545 = ^TDtoPolarion1545;
  TDtoPolarion1545DynArray = array of TDtoPolarion1545;

  TDtoPolarion1543 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1545DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1543 = ^TDtoPolarion1543;

  TDtoPolarion1539 = packed record
    _Type: TPolarionEnumPolarion14;
    Attributes: TDtoPolarion1543;
  end;
  PDtoPolarion1539 = ^TDtoPolarion1539;
  TDtoPolarion1539DynArray = array of TDtoPolarion1539;

  // from #/components/schemas/enumerationsListPostRequest
  TPolarionEnumerationsListPostRequest = packed record
    Data: TDtoPolarion1539DynArray;
  end;
  PPolarionEnumerationsListPostRequest = ^TPolarionEnumerationsListPostRequest;

  TDtoPolarion1535 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1535 = ^TDtoPolarion1535;
  TDtoPolarion1535DynArray = array of TDtoPolarion1535;

  TDtoPolarion1538 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1538 = ^TDtoPolarion1538;
  TDtoPolarion1538DynArray = array of TDtoPolarion1538;

  TDtoPolarion1536 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1538DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1536 = ^TDtoPolarion1536;

  TDtoPolarion1542 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1542 = ^TDtoPolarion1542;
  TDtoPolarion1542DynArray = array of TDtoPolarion1542;

  TDtoPolarion1548 = packed record
    _Type: TPolarionEnumPolarion14;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion1548 = ^TDtoPolarion1548;
  TDtoPolarion1548DynArray = array of TDtoPolarion1548;

  // from #/components/schemas/enumerationsListPostResponse
  TPolarionEnumerationsListPostResponse = packed record
    Data: TDtoPolarion1548DynArray;
  end;
  PPolarionEnumerationsListPostResponse = ^TPolarionEnumerationsListPostResponse;

  TDtoPolarion1568 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1568 = ^TDtoPolarion1568;
  TDtoPolarion1568DynArray = array of TDtoPolarion1568;

  TDtoPolarion1566 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1568DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1566 = ^TDtoPolarion1566;

  TDtoPolarion1562 = packed record
    _Type: TPolarionEnumPolarion14;
    Id: RawUtf8;
    Attributes: TDtoPolarion1566;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1562 = ^TDtoPolarion1562;

  // from #/components/schemas/enumerationsSingleGetResponse
  TPolarionEnumerationsSingleGetResponse = packed record
    Data: TDtoPolarion1562;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionEnumerationsSingleGetResponse = ^TPolarionEnumerationsSingleGetResponse;

  TDtoPolarion1553 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1553 = ^TDtoPolarion1553;
  TDtoPolarion1553DynArray = array of TDtoPolarion1553;

  TDtoPolarion1556 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1556 = ^TDtoPolarion1556;
  TDtoPolarion1556DynArray = array of TDtoPolarion1556;

  TDtoPolarion1554 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Options: TDtoPolarion1556DynArray;
    TargetType: RawUtf8;
  end;
  PDtoPolarion1554 = ^TDtoPolarion1554;

  TDtoPolarion1565 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1565 = ^TDtoPolarion1565;
  TDtoPolarion1565DynArray = array of TDtoPolarion1565;

  TDtoPolarion1585 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1585 = ^TDtoPolarion1585;
  TDtoPolarion1585DynArray = array of TDtoPolarion1585;

  TDtoPolarion1583 = packed record
    Options: TDtoPolarion1585DynArray;
  end;
  PDtoPolarion1583 = ^TDtoPolarion1583;

  TDtoPolarion1579 = packed record
    _Type: TPolarionEnumPolarion14;
    Id: RawUtf8;
    Attributes: TDtoPolarion1583;
  end;
  PDtoPolarion1579 = ^TDtoPolarion1579;

  // from #/components/schemas/enumerationsSinglePatchRequest
  TPolarionEnumerationsSinglePatchRequest = packed record
    Data: TDtoPolarion1579;
  end;
  PPolarionEnumerationsSinglePatchRequest = ^TPolarionEnumerationsSinglePatchRequest;

  TDtoPolarion1578 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1578 = ^TDtoPolarion1578;
  TDtoPolarion1578DynArray = array of TDtoPolarion1578;

  TDtoPolarion1576 = packed record
    Options: TDtoPolarion1578DynArray;
  end;
  PDtoPolarion1576 = ^TDtoPolarion1576;

  TDtoPolarion1582 = packed record
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Id: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1582 = ^TDtoPolarion1582;
  TDtoPolarion1582DynArray = array of TDtoPolarion1582;

  TDtoPolarion1586 = packed record
    Id: RawUtf8;
    Color: RawUtf8;
    ColumnWidth: RawUtf8;
    CreateDefect: boolean;
    Default: boolean;
    Description: RawUtf8;
    Hidden: boolean;
    IconURL: RawUtf8;
    Limited: boolean;
    MinValue: double;
    Name: RawUtf8;
    OppositeName: RawUtf8;
    Parent: boolean;
    RequiresSignatureForTestCaseExecution: boolean;
    TemplateWorkItem: RawUtf8;
    Terminal: boolean;
  end;
  PDtoPolarion1586 = ^TDtoPolarion1586;
  TDtoPolarion1586DynArray = array of TDtoPolarion1586;

  TDtoPolarion1588 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1588 = ^TDtoPolarion1588;

  // from #/components/schemas/enumOptionsActionResponseBody
  TPolarionEnumOptionsActionResponseBody = packed record
    Data: TDtoPolarion1586DynArray;
    Links: TDtoPolarion1588;
    Meta: TDtoPolarion223;
  end;
  PPolarionEnumOptionsActionResponseBody = ^TPolarionEnumOptionsActionResponseBody;

  TDtoPolarion1590 = packed record
    // HTTP status code applicable to this problem.
    // - Example: "400"
    Status: RawUtf8;
    // Short, human-readable summary of the problem.
    // - Example: "Bad Request"
    Title: RawUtf8;
    // Human-readable explanation specific to this occurrence of the problem.
    // - Example: "Unexpected token, BEGIN_ARRAY expected, but was : BEGIN_OBJECT (at $.data)"
    Detail: RawUtf8;
    Source: TDtoPolarion578;
  end;
  PDtoPolarion1590 = ^TDtoPolarion1590;
  TDtoPolarion1590DynArray = array of TDtoPolarion1590;

  // from #/components/schemas/errors
  TPolarionErrors = packed record
    Errors: TDtoPolarion1590DynArray;
  end;
  PPolarionErrors = ^TPolarionErrors;

  TDtoPolarion1593 = packed record
    Param1: RawUtf8;
    Param2: RawUtf8;
  end;
  PDtoPolarion1593 = ^TDtoPolarion1593;

  // from #/components/schemas/executeJobRequestBody
  TPolarionExecuteJobRequestBody = packed record
    // Id of job factory, e.g. jobs.cleanup
    // - Example: "MyJobId"
    JobId: RawUtf8;
    Name: RawUtf8;
    NodeId: RawUtf8;
    // Parameters of Job to be executed.
    Params: TDtoPolarion1593;
    // Scope of the job. Accepted formats: 'system', 'project:{projectId}', or 'path:/{path}'.
    // - Example: "system"
    Scope: RawUtf8;
  end;
  PPolarionExecuteJobRequestBody = ^TPolarionExecuteJobRequestBody;

  TDtoPolarion1595 = packed record
    _Type: TPolarionEnumPolarion15;
    Id: RawUtf8;
  end;
  PDtoPolarion1595 = ^TDtoPolarion1595;
  TDtoPolarion1595DynArray = array of TDtoPolarion1595;

  // from #/components/schemas/externallylinkedworkitemsListDeleteRequest
  TPolarionExternallylinkedworkitemsListDeleteRequest = packed record
    Data: TDtoPolarion1595DynArray;
  end;
  PPolarionExternallylinkedworkitemsListDeleteRequest = ^TPolarionExternallylinkedworkitemsListDeleteRequest;

  TDtoPolarion1597 = packed record
    Role: RawUtf8;
    WorkItemURI: RawUtf8;
  end;
  PDtoPolarion1597 = ^TDtoPolarion1597;

  TDtoPolarion1596 = packed record
    _Type: TPolarionEnumPolarion15;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1597;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1596 = ^TDtoPolarion1596;
  TDtoPolarion1596DynArray = array of TDtoPolarion1596;

  TDtoPolarion1604 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1604 = ^TDtoPolarion1604;

  // from #/components/schemas/externallylinkedworkitemsListGetResponse
  TPolarionExternallylinkedworkitemsListGetResponse = packed record
    Data: TDtoPolarion1596DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1604;
    Meta: TDtoPolarion223;
  end;
  PPolarionExternallylinkedworkitemsListGetResponse = ^TPolarionExternallylinkedworkitemsListGetResponse;

  TDtoPolarion1611 = packed record
    Role: RawUtf8;
    WorkItemURI: RawUtf8;
  end;
  PDtoPolarion1611 = ^TDtoPolarion1611;

  TDtoPolarion1609 = packed record
    _Type: TPolarionEnumPolarion15;
    Attributes: TDtoPolarion1611;
  end;
  PDtoPolarion1609 = ^TDtoPolarion1609;
  TDtoPolarion1609DynArray = array of TDtoPolarion1609;

  // from #/components/schemas/externallylinkedworkitemsListPostRequest
  TPolarionExternallylinkedworkitemsListPostRequest = packed record
    Data: TDtoPolarion1609DynArray;
  end;
  PPolarionExternallylinkedworkitemsListPostRequest = ^TPolarionExternallylinkedworkitemsListPostRequest;

  TDtoPolarion1608 = packed record
    Role: RawUtf8;
    WorkItemURI: RawUtf8;
  end;
  PDtoPolarion1608 = ^TDtoPolarion1608;

  TDtoPolarion1614 = packed record
    _Type: TPolarionEnumPolarion15;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion1614 = ^TDtoPolarion1614;
  TDtoPolarion1614DynArray = array of TDtoPolarion1614;

  // from #/components/schemas/externallylinkedworkitemsListPostResponse
  TPolarionExternallylinkedworkitemsListPostResponse = packed record
    Data: TDtoPolarion1614DynArray;
  end;
  PPolarionExternallylinkedworkitemsListPostResponse = ^TPolarionExternallylinkedworkitemsListPostResponse;

  TDtoPolarion1626 = packed record
    Role: RawUtf8;
    WorkItemURI: RawUtf8;
  end;
  PDtoPolarion1626 = ^TDtoPolarion1626;

  TDtoPolarion1624 = packed record
    _Type: TPolarionEnumPolarion15;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1626;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1624 = ^TDtoPolarion1624;

  // from #/components/schemas/externallylinkedworkitemsSingleGetResponse
  TPolarionExternallylinkedworkitemsSingleGetResponse = packed record
    Data: TDtoPolarion1624;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionExternallylinkedworkitemsSingleGetResponse = ^TPolarionExternallylinkedworkitemsSingleGetResponse;

  TDtoPolarion1618 = packed record
    Role: RawUtf8;
    WorkItemURI: RawUtf8;
  end;
  PDtoPolarion1618 = ^TDtoPolarion1618;

  TDtoPolarion1645 = packed record
    SelectionType: TPolarionEnumPolarion17;
  end;
  PDtoPolarion1645 = ^TDtoPolarion1645;

  TDtoPolarion1649 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion1649 = ^TDtoPolarion1649;

  TDtoPolarion1643 = packed record
    _Type: TPolarionEnumPolarion16;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1645;
    Relationships: TDtoPolarion1649;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1643 = ^TDtoPolarion1643;
  TDtoPolarion1643DynArray = array of TDtoPolarion1643;

  TDtoPolarion1658 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1658 = ^TDtoPolarion1658;

  // from #/components/schemas/featureselectionsListGetResponse
  TPolarionFeatureselectionsListGetResponse = packed record
    Data: TDtoPolarion1643DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1658;
    Meta: TDtoPolarion223;
  end;
  PPolarionFeatureselectionsListGetResponse = ^TPolarionFeatureselectionsListGetResponse;

  TDtoPolarion1634 = packed record
    SelectionType: TPolarionEnumPolarion17;
  end;
  PDtoPolarion1634 = ^TDtoPolarion1634;

  TDtoPolarion1635 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion1635 = ^TDtoPolarion1635;

  TDtoPolarion1676 = packed record
    SelectionType: TPolarionEnumPolarion17;
  end;
  PDtoPolarion1676 = ^TDtoPolarion1676;

  TDtoPolarion1680 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion1680 = ^TDtoPolarion1680;

  TDtoPolarion1674 = packed record
    _Type: TPolarionEnumPolarion16;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1676;
    Relationships: TDtoPolarion1680;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1674 = ^TDtoPolarion1674;

  // from #/components/schemas/featureselectionsSingleGetResponse
  TPolarionFeatureselectionsSingleGetResponse = packed record
    Data: TDtoPolarion1674;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionFeatureselectionsSingleGetResponse = ^TPolarionFeatureselectionsSingleGetResponse;

  TDtoPolarion1662 = packed record
    SelectionType: TPolarionEnumPolarion17;
  end;
  PDtoPolarion1662 = ^TDtoPolarion1662;

  TDtoPolarion1666 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion1666 = ^TDtoPolarion1666;

  TDtoPolarion1692 = packed record
    EnumContext: RawUtf8;
    EnumName: RawUtf8;
    Kind: RawUtf8;
  end;
  PDtoPolarion1692 = ^TDtoPolarion1692;

  TDtoPolarion1691 = packed record
    _Label: RawUtf8;
    _Type: TDtoPolarion1692;
  end;
  PDtoPolarion1691 = ^TDtoPolarion1691;

  TDtoPolarion1714 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1714 = ^TDtoPolarion1714;

  TDtoPolarion1712 = packed record
    Kind: TDtoPolarion1714;
  end;
  PDtoPolarion1712 = ^TDtoPolarion1712;

  TDtoPolarion1708 = packed record
    ItemType: TDtoPolarion1712;
    Kind: RawUtf8;
  end;
  PDtoPolarion1708 = ^TDtoPolarion1708;

  TDtoPolarion1700 = packed record
    _Label: RawUtf8;
    _Type: TDtoPolarion1708;
  end;
  PDtoPolarion1700 = ^TDtoPolarion1700;

  TDtoPolarion1728 = packed record
    Enum: TPolarionEnumPolarion19Set;
  end;
  PDtoPolarion1728 = ^TDtoPolarion1728;

  TDtoPolarion1726 = packed record
    Kind: TDtoPolarion1728;
  end;
  PDtoPolarion1726 = ^TDtoPolarion1726;

  TDtoPolarion1722 = packed record
    _Label: RawUtf8;
    _Type: TDtoPolarion1726;
  end;
  PDtoPolarion1722 = ^TDtoPolarion1722;

  TDtoPolarion1733 = packed record
    Kind: RawUtf8;
    StructureName: RawUtf8;
  end;
  PDtoPolarion1733 = ^TDtoPolarion1733;

  TDtoPolarion1731 = packed record
    _Label: RawUtf8;
    _Type: TDtoPolarion1733;
  end;
  PDtoPolarion1731 = ^TDtoPolarion1731;

  TDtoPolarion1690 = packed record
    EnumField: TDtoPolarion1691;
    ListField: TDtoPolarion1700;
    PrimitiveField: TDtoPolarion1722;
    StructField: TDtoPolarion1731;
  end;
  PDtoPolarion1690 = ^TDtoPolarion1690;

  TDtoPolarion1739 = packed record
    Kind: RawUtf8;
    Multi: boolean;
    TargetResourceTypes: TRawUtf8DynArray;
  end;
  PDtoPolarion1739 = ^TDtoPolarion1739;

  TDtoPolarion1737 = packed record
    _Label: RawUtf8;
    _Type: TDtoPolarion1739;
  end;
  PDtoPolarion1737 = ^TDtoPolarion1737;

  TDtoPolarion1734 = packed record
    RelationshipField: TDtoPolarion1737;
  end;
  PDtoPolarion1734 = ^TDtoPolarion1734;

  TDtoPolarion1689 = packed record
    Attributes: TDtoPolarion1690;
    Relationships: TDtoPolarion1734;
  end;
  PDtoPolarion1689 = ^TDtoPolarion1689;

  // from #/components/schemas/fieldsMetadataActionResponseBody
  TPolarionFieldsMetadataActionResponseBody = packed record
    Data: TDtoPolarion1689;
    Links: TDtoPolarion993;
  end;
  PPolarionFieldsMetadataActionResponseBody = ^TPolarionFieldsMetadataActionResponseBody;

  TDtoPolarion1699 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1699 = ^TDtoPolarion1699;

  TDtoPolarion1697 = packed record
    Kind: TDtoPolarion1699;
  end;
  PDtoPolarion1697 = ^TDtoPolarion1697;

  TDtoPolarion1694 = packed record
    ItemType: TDtoPolarion1697;
    Kind: RawUtf8;
  end;
  PDtoPolarion1694 = ^TDtoPolarion1694;

  TDtoPolarion1696 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1696 = ^TDtoPolarion1696;

  TDtoPolarion1704 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1704 = ^TDtoPolarion1704;

  TDtoPolarion1707 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1707 = ^TDtoPolarion1707;

  TDtoPolarion1705 = packed record
    Kind: TDtoPolarion1707;
  end;
  PDtoPolarion1705 = ^TDtoPolarion1705;

  TDtoPolarion1711 = packed record
    Enum: TPolarionEnumPolarion18Set;
  end;
  PDtoPolarion1711 = ^TDtoPolarion1711;

  TDtoPolarion1718 = packed record
    Enum: TPolarionEnumPolarion19Set;
  end;
  PDtoPolarion1718 = ^TDtoPolarion1718;

  TDtoPolarion1721 = packed record
    Enum: TPolarionEnumPolarion19Set;
  end;
  PDtoPolarion1721 = ^TDtoPolarion1721;

  TDtoPolarion1719 = packed record
    Kind: TDtoPolarion1721;
  end;
  PDtoPolarion1719 = ^TDtoPolarion1719;

  TDtoPolarion1725 = packed record
    Enum: TPolarionEnumPolarion19Set;
  end;
  PDtoPolarion1725 = ^TDtoPolarion1725;

  TDtoPolarion1730 = packed record
    Kind: RawUtf8;
    StructureName: RawUtf8;
  end;
  PDtoPolarion1730 = ^TDtoPolarion1730;

  TDtoPolarion1736 = packed record
    Kind: RawUtf8;
    Multi: boolean;
    TargetResourceTypes: TRawUtf8DynArray;
  end;
  PDtoPolarion1736 = ^TDtoPolarion1736;

  TDtoPolarion1742 = packed record
    Users: TDtoPolarion334;
  end;
  PDtoPolarion1742 = ^TDtoPolarion1742;

  TDtoPolarion1741 = packed record
    _Type: TPolarionEnumPolarion20;
    Id: RawUtf8;
    Relationships: TDtoPolarion1742;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1741 = ^TDtoPolarion1741;

  // from #/components/schemas/globalrolesSingleGetResponse
  TPolarionGlobalrolesSingleGetResponse = packed record
    Data: TDtoPolarion1741;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionGlobalrolesSingleGetResponse = ^TPolarionGlobalrolesSingleGetResponse;

  TDtoPolarion1761 = packed record
    IconUrl: RawUtf8;
    Id: RawUtf8;
    Path: RawUtf8;
  end;
  PDtoPolarion1761 = ^TDtoPolarion1761;

  TDtoPolarion1759 = packed record
    _Type: TPolarionEnumPolarion21;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1761;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1759 = ^TDtoPolarion1759;
  TDtoPolarion1759DynArray = array of TDtoPolarion1759;

  TDtoPolarion1768 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1768 = ^TDtoPolarion1768;

  // from #/components/schemas/iconsListGetResponse
  TPolarionIconsListGetResponse = packed record
    Data: TDtoPolarion1759DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1768;
    Meta: TDtoPolarion223;
  end;
  PPolarionIconsListGetResponse = ^TPolarionIconsListGetResponse;

  TDtoPolarion1753 = packed record
    IconUrl: RawUtf8;
    Id: RawUtf8;
    Path: RawUtf8;
  end;
  PDtoPolarion1753 = ^TDtoPolarion1753;

  TDtoPolarion1770 = packed record
    _Type: TPolarionEnumPolarion21;
  end;
  PDtoPolarion1770 = ^TDtoPolarion1770;
  TDtoPolarion1770DynArray = array of TDtoPolarion1770;

  // from #/components/schemas/iconsListPostRequest
  TPolarionIconsListPostRequest = packed record
    Data: TDtoPolarion1770DynArray;
  end;
  PPolarionIconsListPostRequest = ^TPolarionIconsListPostRequest;

  TDtoPolarion1773 = packed record
    _Type: TPolarionEnumPolarion21;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion1773 = ^TDtoPolarion1773;
  TDtoPolarion1773DynArray = array of TDtoPolarion1773;

  // from #/components/schemas/iconsListPostResponse
  TPolarionIconsListPostResponse = packed record
    Data: TDtoPolarion1773DynArray;
  end;
  PPolarionIconsListPostResponse = ^TPolarionIconsListPostResponse;

  TDtoPolarion1785 = packed record
    IconUrl: RawUtf8;
    Id: RawUtf8;
    Path: RawUtf8;
  end;
  PDtoPolarion1785 = ^TDtoPolarion1785;

  TDtoPolarion1783 = packed record
    _Type: TPolarionEnumPolarion21;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion1785;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1783 = ^TDtoPolarion1783;

  // from #/components/schemas/iconsSingleGetResponse
  TPolarionIconsSingleGetResponse = packed record
    Data: TDtoPolarion1783;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionIconsSingleGetResponse = ^TPolarionIconsSingleGetResponse;

  TDtoPolarion1777 = packed record
    IconUrl: RawUtf8;
    Id: RawUtf8;
    Path: RawUtf8;
  end;
  PDtoPolarion1777 = ^TDtoPolarion1777;

  // from #/components/schemas/importTestResultsRequestBody
  TPolarionImportTestResultsRequestBody = packed record
    DefectTemplateId: RawUtf8;
    Retest: boolean;
  end;
  PPolarionImportTestResultsRequestBody = ^TPolarionImportTestResultsRequestBody;

  TDtoPolarion1794 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1794 = ^TDtoPolarion1794;

  TDtoPolarion1793 = packed record
    JobId: RawUtf8;
    Name: RawUtf8;
    State: RawUtf8;
    Status: TDtoPolarion1794;
  end;
  PDtoPolarion1793 = ^TDtoPolarion1793;

  TDtoPolarion1795 = packed record
    Document: TDtoPolarion227;
    Documents: TDtoPolarion334;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion1795 = ^TDtoPolarion1795;

  TDtoPolarion1803 = packed record
    Downloads: variant;
    Log: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1803 = ^TDtoPolarion1803;

  TDtoPolarion1792 = packed record
    _Type: TPolarionEnumPolarion22;
    Id: RawUtf8;
    Attributes: TDtoPolarion1793;
    Relationships: TDtoPolarion1795;
    Links: TDtoPolarion1803;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1792 = ^TDtoPolarion1792;
  TDtoPolarion1792DynArray = array of TDtoPolarion1792;

  TDtoPolarion1809 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1809 = ^TDtoPolarion1809;

  // from #/components/schemas/jobsListGetResponse
  TPolarionJobsListGetResponse = packed record
    Data: TDtoPolarion1792DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1809;
    Meta: TDtoPolarion223;
  end;
  PPolarionJobsListGetResponse = ^TPolarionJobsListGetResponse;

  TDtoPolarion1846 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1846 = ^TDtoPolarion1846;

  TDtoPolarion1844 = packed record
    JobId: RawUtf8;
    Name: RawUtf8;
    State: RawUtf8;
    Status: TDtoPolarion1846;
  end;
  PDtoPolarion1844 = ^TDtoPolarion1844;

  TDtoPolarion1855 = packed record
    Document: TDtoPolarion227;
    Documents: TDtoPolarion334;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion1855 = ^TDtoPolarion1855;

  TDtoPolarion1864 = packed record
    Downloads: variant;
    Log: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1864 = ^TDtoPolarion1864;

  TDtoPolarion1840 = packed record
    _Type: TPolarionEnumPolarion22;
    Id: RawUtf8;
    Attributes: TDtoPolarion1844;
    Relationships: TDtoPolarion1855;
    Links: TDtoPolarion1864;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1840 = ^TDtoPolarion1840;

  // from #/components/schemas/jobsSingleGetResponse
  TPolarionJobsSingleGetResponse = packed record
    Data: TDtoPolarion1840;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionJobsSingleGetResponse = ^TPolarionJobsSingleGetResponse;

  TDtoPolarion1814 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1814 = ^TDtoPolarion1814;

  TDtoPolarion1817 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1817 = ^TDtoPolarion1817;

  TDtoPolarion1815 = packed record
    JobId: RawUtf8;
    Name: RawUtf8;
    State: RawUtf8;
    Status: TDtoPolarion1817;
  end;
  PDtoPolarion1815 = ^TDtoPolarion1815;

  TDtoPolarion1826 = packed record
    Document: TDtoPolarion227;
    Documents: TDtoPolarion334;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion1826 = ^TDtoPolarion1826;

  TDtoPolarion1835 = packed record
    Downloads: variant;
    Log: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1835 = ^TDtoPolarion1835;

  TDtoPolarion1843 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1843 = ^TDtoPolarion1843;

  TDtoPolarion1899 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1899 = ^TDtoPolarion1899;

  TDtoPolarion1897 = packed record
    JobId: RawUtf8;
    Name: RawUtf8;
    State: RawUtf8;
    Status: TDtoPolarion1899;
  end;
  PDtoPolarion1897 = ^TDtoPolarion1897;

  TDtoPolarion1907 = packed record
    Document: TDtoPolarion227;
    Documents: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion1907 = ^TDtoPolarion1907;

  TDtoPolarion1915 = packed record
    Downloads: variant;
    Log: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1915 = ^TDtoPolarion1915;

  TDtoPolarion1893 = packed record
    _Type: TPolarionEnumPolarion22;
    Id: RawUtf8;
    Attributes: TDtoPolarion1897;
    Relationships: TDtoPolarion1907;
    Links: TDtoPolarion1915;
  end;
  PDtoPolarion1893 = ^TDtoPolarion1893;

  // from #/components/schemas/jobsSinglePostResponse
  TPolarionJobsSinglePostResponse = packed record
    Data: TDtoPolarion1893;
  end;
  PPolarionJobsSinglePostResponse = ^TPolarionJobsSinglePostResponse;

  TDtoPolarion1873 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1873 = ^TDtoPolarion1873;

  TDtoPolarion1876 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1876 = ^TDtoPolarion1876;

  TDtoPolarion1874 = packed record
    JobId: RawUtf8;
    Name: RawUtf8;
    State: RawUtf8;
    Status: TDtoPolarion1876;
  end;
  PDtoPolarion1874 = ^TDtoPolarion1874;

  TDtoPolarion1884 = packed record
    Document: TDtoPolarion227;
    Documents: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion1884 = ^TDtoPolarion1884;

  TDtoPolarion1892 = packed record
    Downloads: variant;
    Log: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1892 = ^TDtoPolarion1892;

  TDtoPolarion1896 = packed record
    Message: RawUtf8;
    _Type: TPolarionEnumPolarion23;
  end;
  PDtoPolarion1896 = ^TDtoPolarion1896;

  TDtoPolarion1933 = packed record
    Status: TPolarionEnumPolarion25;
  end;
  PDtoPolarion1933 = ^TDtoPolarion1933;

  TDtoPolarion1942 = packed record
    AddOnSlots: TDtoPolarion334;
    BaseSlot: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion1942 = ^TDtoPolarion1942;

  TDtoPolarion1931 = packed record
    _Type: TPolarionEnumPolarion24;
    Id: RawUtf8;
    Attributes: TDtoPolarion1933;
    Relationships: TDtoPolarion1942;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1931 = ^TDtoPolarion1931;
  TDtoPolarion1931DynArray = array of TDtoPolarion1931;

  TDtoPolarion1956 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion1956 = ^TDtoPolarion1956;

  // from #/components/schemas/license_assignmentsListGetResponse
  TPolarionLicenseAssignmentsListGetResponse = packed record
    Data: TDtoPolarion1931DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion1956;
    Meta: TDtoPolarion223;
  end;
  PPolarionLicenseAssignmentsListGetResponse = ^TPolarionLicenseAssignmentsListGetResponse;

  TDtoPolarion1917 = packed record
    Status: TPolarionEnumPolarion25;
  end;
  PDtoPolarion1917 = ^TDtoPolarion1917;

  TDtoPolarion1918 = packed record
    AddOnSlots: TDtoPolarion334;
    BaseSlot: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion1918 = ^TDtoPolarion1918;

  TDtoPolarion1959 = packed record
    AddOnSlots: TDtoPolarion227;
    BaseSlot: TDtoPolarion227;
  end;
  PDtoPolarion1959 = ^TDtoPolarion1959;

  TDtoPolarion1958 = packed record
    _Type: TPolarionEnumPolarion24;
    Id: RawUtf8;
    Relationships: TDtoPolarion1959;
  end;
  PDtoPolarion1958 = ^TDtoPolarion1958;
  TDtoPolarion1958DynArray = array of TDtoPolarion1958;

  // from #/components/schemas/license_assignmentsListPatchRequest
  TPolarionLicenseAssignmentsListPatchRequest = packed record
    Data: TDtoPolarion1958DynArray;
  end;
  PPolarionLicenseAssignmentsListPatchRequest = ^TPolarionLicenseAssignmentsListPatchRequest;

  TDtoPolarion1990 = packed record
    Status: TPolarionEnumPolarion25;
  end;
  PDtoPolarion1990 = ^TDtoPolarion1990;

  TDtoPolarion1999 = packed record
    AddOnSlots: TDtoPolarion334;
    BaseSlot: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion1999 = ^TDtoPolarion1999;

  TDtoPolarion1988 = packed record
    _Type: TPolarionEnumPolarion24;
    Id: RawUtf8;
    Attributes: TDtoPolarion1990;
    Relationships: TDtoPolarion1999;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion1988 = ^TDtoPolarion1988;

  // from #/components/schemas/license_assignmentsSingleGetResponse
  TPolarionLicenseAssignmentsSingleGetResponse = packed record
    Data: TDtoPolarion1988;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionLicenseAssignmentsSingleGetResponse = ^TPolarionLicenseAssignmentsSingleGetResponse;

  TDtoPolarion1966 = packed record
    Status: TPolarionEnumPolarion25;
  end;
  PDtoPolarion1966 = ^TDtoPolarion1966;

  TDtoPolarion1975 = packed record
    AddOnSlots: TDtoPolarion334;
    BaseSlot: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion1975 = ^TDtoPolarion1975;

  TDtoPolarion2014 = packed record
    _Type: TPolarionEnumPolarion26;
    Id: RawUtf8;
  end;
  PDtoPolarion2014 = ^TDtoPolarion2014;
  TDtoPolarion2014DynArray = array of TDtoPolarion2014;

  // from #/components/schemas/license_slotsListDeleteRequest
  TPolarionLicenseSlotsListDeleteRequest = packed record
    Data: TDtoPolarion2014DynArray;
  end;
  PPolarionLicenseSlotsListDeleteRequest = ^TPolarionLicenseSlotsListDeleteRequest;

  TDtoPolarion2024 = packed record
    Configured: integer;
    ExpirationDate: TDate;
    Free: integer;
    Group: RawUtf8;
    Model: RawUtf8;
    Peak: integer;
    Total: integer;
  end;
  PDtoPolarion2024 = ^TDtoPolarion2024;

  TDtoPolarion2022 = packed record
    _Type: TPolarionEnumPolarion26;
    Id: RawUtf8;
    Attributes: TDtoPolarion2024;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2022 = ^TDtoPolarion2022;
  TDtoPolarion2022DynArray = array of TDtoPolarion2022;

  TDtoPolarion2031 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2031 = ^TDtoPolarion2031;

  // from #/components/schemas/license_slotsListGetResponse
  TPolarionLicenseSlotsListGetResponse = packed record
    Data: TDtoPolarion2022DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2031;
    Meta: TDtoPolarion223;
  end;
  PPolarionLicenseSlotsListGetResponse = ^TPolarionLicenseSlotsListGetResponse;

  TDtoPolarion2016 = packed record
    Configured: integer;
    ExpirationDate: TDate;
    Free: integer;
    Group: RawUtf8;
    Model: RawUtf8;
    Peak: integer;
    Total: integer;
  end;
  PDtoPolarion2016 = ^TDtoPolarion2016;

  TDtoPolarion2037 = packed record
    Group: RawUtf8;
    Total: integer;
  end;
  PDtoPolarion2037 = ^TDtoPolarion2037;

  TDtoPolarion2035 = packed record
    _Type: TPolarionEnumPolarion26;
    Attributes: TDtoPolarion2037;
  end;
  PDtoPolarion2035 = ^TDtoPolarion2035;
  TDtoPolarion2035DynArray = array of TDtoPolarion2035;

  // from #/components/schemas/license_slotsListPostRequest
  TPolarionLicenseSlotsListPostRequest = packed record
    Data: TDtoPolarion2035DynArray;
  end;
  PPolarionLicenseSlotsListPostRequest = ^TPolarionLicenseSlotsListPostRequest;

  TDtoPolarion2034 = packed record
    Group: RawUtf8;
    Total: integer;
  end;
  PDtoPolarion2034 = ^TDtoPolarion2034;

  TDtoPolarion2040 = packed record
    _Type: TPolarionEnumPolarion26;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion2040 = ^TDtoPolarion2040;
  TDtoPolarion2040DynArray = array of TDtoPolarion2040;

  // from #/components/schemas/license_slotsListPostResponse
  TPolarionLicenseSlotsListPostResponse = packed record
    Data: TDtoPolarion2040DynArray;
  end;
  PPolarionLicenseSlotsListPostResponse = ^TPolarionLicenseSlotsListPostResponse;

  TDtoPolarion2052 = packed record
    Configured: integer;
    ExpirationDate: TDate;
    Free: integer;
    Group: RawUtf8;
    Model: RawUtf8;
    Peak: integer;
    Total: integer;
  end;
  PDtoPolarion2052 = ^TDtoPolarion2052;

  TDtoPolarion2050 = packed record
    _Type: TPolarionEnumPolarion26;
    Id: RawUtf8;
    Attributes: TDtoPolarion2052;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2050 = ^TDtoPolarion2050;

  // from #/components/schemas/license_slotsSingleGetResponse
  TPolarionLicenseSlotsSingleGetResponse = packed record
    Data: TDtoPolarion2050;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionLicenseSlotsSingleGetResponse = ^TPolarionLicenseSlotsSingleGetResponse;

  TDtoPolarion2044 = packed record
    Configured: integer;
    ExpirationDate: TDate;
    Free: integer;
    Group: RawUtf8;
    Model: RawUtf8;
    Peak: integer;
    Total: integer;
  end;
  PDtoPolarion2044 = ^TDtoPolarion2044;

  TDtoPolarion2104 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2104 = ^TDtoPolarion2104;

  TDtoPolarion2106 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2106 = ^TDtoPolarion2106;

  TDtoPolarion2108 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2108 = ^TDtoPolarion2108;

  TDtoPolarion2102 = packed record
    DocumentsAndPages: TDtoPolarion2104;
    Projects: TDtoPolarion2106;
    Workitems: TDtoPolarion2108;
  end;
  PDtoPolarion2102 = ^TDtoPolarion2102;

  TDtoPolarion2094 = packed record
    Limits: TDtoPolarion2102;
  end;
  PDtoPolarion2094 = ^TDtoPolarion2094;

  TDtoPolarion2115 = packed record
    DefaultAddOnLicenseSlots: TDtoPolarion334;
    DefaultBaseLicenseSlot: TDtoPolarion227;
  end;
  PDtoPolarion2115 = ^TDtoPolarion2115;

  TDtoPolarion2078 = packed record
    _Type: TPolarionEnumPolarion27;
    Id: RawUtf8;
    Attributes: TDtoPolarion2094;
    Relationships: TDtoPolarion2115;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2078 = ^TDtoPolarion2078;

  // from #/components/schemas/licenseSingleGetResponse
  TPolarionLicenseSingleGetResponse = packed record
    Data: TDtoPolarion2078;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionLicenseSingleGetResponse = ^TPolarionLicenseSingleGetResponse;

  TDtoPolarion2062 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2062 = ^TDtoPolarion2062;

  TDtoPolarion2064 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2064 = ^TDtoPolarion2064;

  TDtoPolarion2066 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2066 = ^TDtoPolarion2066;

  TDtoPolarion2061 = packed record
    DocumentsAndPages: TDtoPolarion2062;
    Projects: TDtoPolarion2064;
    Workitems: TDtoPolarion2066;
  end;
  PDtoPolarion2061 = ^TDtoPolarion2061;

  TDtoPolarion2060 = packed record
    Limits: TDtoPolarion2061;
  end;
  PDtoPolarion2060 = ^TDtoPolarion2060;

  TDtoPolarion2067 = packed record
    DefaultAddOnLicenseSlots: TDtoPolarion334;
    DefaultBaseLicenseSlot: TDtoPolarion227;
  end;
  PDtoPolarion2067 = ^TDtoPolarion2067;

  TDtoPolarion2082 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2082 = ^TDtoPolarion2082;

  TDtoPolarion2084 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2084 = ^TDtoPolarion2084;

  TDtoPolarion2086 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2086 = ^TDtoPolarion2086;

  TDtoPolarion2089 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2089 = ^TDtoPolarion2089;

  TDtoPolarion2091 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2091 = ^TDtoPolarion2091;

  TDtoPolarion2093 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2093 = ^TDtoPolarion2093;

  TDtoPolarion2087 = packed record
    DocumentsAndPages: TDtoPolarion2089;
    Projects: TDtoPolarion2091;
    Workitems: TDtoPolarion2093;
  end;
  PDtoPolarion2087 = ^TDtoPolarion2087;

  TDtoPolarion2097 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2097 = ^TDtoPolarion2097;

  TDtoPolarion2099 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2099 = ^TDtoPolarion2099;

  TDtoPolarion2101 = packed record
    CurrentCount: integer;
    Limit: integer;
  end;
  PDtoPolarion2101 = ^TDtoPolarion2101;

  TDtoPolarion2144 = packed record
    DefaultAddOnLicenseSlots: TDtoPolarion227;
    DefaultBaseLicenseSlot: TDtoPolarion227;
  end;
  PDtoPolarion2144 = ^TDtoPolarion2144;

  TDtoPolarion2138 = packed record
    _Type: TPolarionEnumPolarion27;
    Id: RawUtf8;
    Relationships: TDtoPolarion2144;
  end;
  PDtoPolarion2138 = ^TDtoPolarion2138;

  // from #/components/schemas/licenseSinglePatchRequest
  TPolarionLicenseSinglePatchRequest = packed record
    Data: TDtoPolarion2138;
  end;
  PPolarionLicenseSinglePatchRequest = ^TPolarionLicenseSinglePatchRequest;

  TDtoPolarion2133 = packed record
    DefaultAddOnLicenseSlots: TDtoPolarion227;
    DefaultBaseLicenseSlot: TDtoPolarion227;
  end;
  PDtoPolarion2133 = ^TDtoPolarion2133;

  TDtoPolarion2150 = packed record
    _Type: TPolarionEnumPolarion28;
    Id: RawUtf8;
  end;
  PDtoPolarion2150 = ^TDtoPolarion2150;
  TDtoPolarion2150DynArray = array of TDtoPolarion2150;

  // from #/components/schemas/linkedoslcresourcesListDeleteRequest
  TPolarionLinkedoslcresourcesListDeleteRequest = packed record
    Data: TDtoPolarion2150DynArray;
  end;
  PPolarionLinkedoslcresourcesListDeleteRequest = ^TPolarionLinkedoslcresourcesListDeleteRequest;

  TDtoPolarion2159 = packed record
    _Label: RawUtf8;
    Role: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion2159 = ^TDtoPolarion2159;

  TDtoPolarion2157 = packed record
    _Type: TPolarionEnumPolarion28;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2159;
    Links: variant;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2157 = ^TDtoPolarion2157;
  TDtoPolarion2157DynArray = array of TDtoPolarion2157;

  // from #/components/schemas/linkedoslcresourcesListGetResponse
  TPolarionLinkedoslcresourcesListGetResponse = packed record
    Data: TDtoPolarion2157DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Meta: TDtoPolarion223;
  end;
  PPolarionLinkedoslcresourcesListGetResponse = ^TPolarionLinkedoslcresourcesListGetResponse;

  TDtoPolarion2152 = packed record
    _Label: RawUtf8;
    Role: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion2152 = ^TDtoPolarion2152;

  TDtoPolarion2170 = packed record
    _Label: RawUtf8;
    Role: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion2170 = ^TDtoPolarion2170;

  TDtoPolarion2168 = packed record
    _Type: TPolarionEnumPolarion28;
    Attributes: TDtoPolarion2170;
  end;
  PDtoPolarion2168 = ^TDtoPolarion2168;
  TDtoPolarion2168DynArray = array of TDtoPolarion2168;

  // from #/components/schemas/linkedoslcresourcesListPostRequest
  TPolarionLinkedoslcresourcesListPostRequest = packed record
    Data: TDtoPolarion2168DynArray;
  end;
  PPolarionLinkedoslcresourcesListPostRequest = ^TPolarionLinkedoslcresourcesListPostRequest;

  TDtoPolarion2167 = packed record
    _Label: RawUtf8;
    Role: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion2167 = ^TDtoPolarion2167;

  TDtoPolarion2172 = packed record
    _Type: TPolarionEnumPolarion28;
    Id: RawUtf8;
    Links: variant;
  end;
  PDtoPolarion2172 = ^TDtoPolarion2172;
  TDtoPolarion2172DynArray = array of TDtoPolarion2172;

  // from #/components/schemas/linkedoslcresourcesListPostResponse
  TPolarionLinkedoslcresourcesListPostResponse = packed record
    Data: TDtoPolarion2172DynArray;
  end;
  PPolarionLinkedoslcresourcesListPostResponse = ^TPolarionLinkedoslcresourcesListPostResponse;

  TDtoPolarion2174 = packed record
    _Type: TPolarionEnumPolarion1;
    Id: RawUtf8;
  end;
  PDtoPolarion2174 = ^TDtoPolarion2174;
  TDtoPolarion2174DynArray = array of TDtoPolarion2174;

  // from #/components/schemas/linkedworkitemsListDeleteRequest
  TPolarionLinkedworkitemsListDeleteRequest = packed record
    Data: TDtoPolarion2174DynArray;
  end;
  PPolarionLinkedworkitemsListDeleteRequest = ^TPolarionLinkedworkitemsListDeleteRequest;

  TDtoPolarion2190 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2190 = ^TDtoPolarion2190;

  TDtoPolarion2196 = packed record
    SourceWorkItem: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2196 = ^TDtoPolarion2196;

  TDtoPolarion2188 = packed record
    _Type: TPolarionEnumPolarion1;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2190;
    Relationships: TDtoPolarion2196;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2188 = ^TDtoPolarion2188;
  TDtoPolarion2188DynArray = array of TDtoPolarion2188;

  TDtoPolarion2207 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2207 = ^TDtoPolarion2207;

  // from #/components/schemas/linkedworkitemsListGetResponse
  TPolarionLinkedworkitemsListGetResponse = packed record
    Data: TDtoPolarion2188DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2207;
    Meta: TDtoPolarion223;
  end;
  PPolarionLinkedworkitemsListGetResponse = ^TPolarionLinkedworkitemsListGetResponse;

  TDtoPolarion2177 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2177 = ^TDtoPolarion2177;

  TDtoPolarion2178 = packed record
    SourceWorkItem: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2178 = ^TDtoPolarion2178;

  TDtoPolarion2220 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2220 = ^TDtoPolarion2220;

  TDtoPolarion2224 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2224 = ^TDtoPolarion2224;

  TDtoPolarion2218 = packed record
    _Type: TPolarionEnumPolarion1;
    Attributes: TDtoPolarion2220;
    Relationships: TDtoPolarion2224;
  end;
  PDtoPolarion2218 = ^TDtoPolarion2218;
  TDtoPolarion2218DynArray = array of TDtoPolarion2218;

  // from #/components/schemas/linkedworkitemsListPostRequest
  TPolarionLinkedworkitemsListPostRequest = packed record
    Data: TDtoPolarion2218DynArray;
  end;
  PPolarionLinkedworkitemsListPostRequest = ^TPolarionLinkedworkitemsListPostRequest;

  TDtoPolarion2211 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2211 = ^TDtoPolarion2211;

  TDtoPolarion2215 = packed record
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2215 = ^TDtoPolarion2215;

  TDtoPolarion2229 = packed record
    _Type: TPolarionEnumPolarion1;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion2229 = ^TDtoPolarion2229;
  TDtoPolarion2229DynArray = array of TDtoPolarion2229;

  // from #/components/schemas/linkedworkitemsListPostResponse
  TPolarionLinkedworkitemsListPostResponse = packed record
    Data: TDtoPolarion2229DynArray;
  end;
  PPolarionLinkedworkitemsListPostResponse = ^TPolarionLinkedworkitemsListPostResponse;

  TDtoPolarion2251 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2251 = ^TDtoPolarion2251;

  TDtoPolarion2257 = packed record
    SourceWorkItem: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2257 = ^TDtoPolarion2257;

  TDtoPolarion2249 = packed record
    _Type: TPolarionEnumPolarion1;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2251;
    Relationships: TDtoPolarion2257;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2249 = ^TDtoPolarion2249;

  // from #/components/schemas/linkedworkitemsSingleGetResponse
  TPolarionLinkedworkitemsSingleGetResponse = packed record
    Data: TDtoPolarion2249;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionLinkedworkitemsSingleGetResponse = ^TPolarionLinkedworkitemsSingleGetResponse;

  TDtoPolarion2233 = packed record
    Revision: RawUtf8;
    Role: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2233 = ^TDtoPolarion2233;

  TDtoPolarion2239 = packed record
    SourceWorkItem: TDtoPolarion227;
    WorkItem: TDtoPolarion227;
  end;
  PDtoPolarion2239 = ^TDtoPolarion2239;

  TDtoPolarion2272 = packed record
    Revision: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2272 = ^TDtoPolarion2272;

  TDtoPolarion2270 = packed record
    _Type: TPolarionEnumPolarion1;
    Id: RawUtf8;
    Attributes: TDtoPolarion2272;
  end;
  PDtoPolarion2270 = ^TDtoPolarion2270;

  // from #/components/schemas/linkedworkitemsSinglePatchRequest
  TPolarionLinkedworkitemsSinglePatchRequest = packed record
    Data: TDtoPolarion2270;
  end;
  PPolarionLinkedworkitemsSinglePatchRequest = ^TPolarionLinkedworkitemsSinglePatchRequest;

  TDtoPolarion2269 = packed record
    Revision: RawUtf8;
    Suspect: boolean;
  end;
  PDtoPolarion2269 = ^TDtoPolarion2269;

  // from #/components/schemas/mergeDocumentRequestBody
  TPolarionMergeDocumentRequestBody = packed record
    // Specifies whether the Baseline should be created.
    // - Example: 1
    CreateBaseline: boolean;
    // Specifies the query to filter the source Work Items for the merge.
    // - Example: "status:open"
    UserFilter: RawUtf8;
  end;
  PPolarionMergeDocumentRequestBody = ^TPolarionMergeDocumentRequestBody;

  TDtoPolarion2287 = packed record
    BodySizeLimit: integer;
    DefaultPageSize: integer;
    MaxIncludedSize: integer;
    MaxPageSize: integer;
    MaxRelationshipSize: integer;
  end;
  PDtoPolarion2287 = ^TDtoPolarion2287;

  TDtoPolarion2285 = packed record
    ApiProperties: TDtoPolarion2287;
    Build: RawUtf8;
    Cluster: RawUtf8;
    LogoUrl: RawUtf8;
    Node: RawUtf8;
    Timezone: RawUtf8;
    Version: RawUtf8;
  end;
  PDtoPolarion2285 = ^TDtoPolarion2285;

  TDtoPolarion2281 = packed record
    _Type: TPolarionEnumPolarion29;
    Id: RawUtf8;
    Attributes: TDtoPolarion2285;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2281 = ^TDtoPolarion2281;

  // from #/components/schemas/metadataSingleGetResponse
  TPolarionMetadataSingleGetResponse = packed record
    Data: TDtoPolarion2281;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionMetadataSingleGetResponse = ^TPolarionMetadataSingleGetResponse;

  TDtoPolarion2275 = packed record
    BodySizeLimit: integer;
    DefaultPageSize: integer;
    MaxIncludedSize: integer;
    MaxPageSize: integer;
    MaxRelationshipSize: integer;
  end;
  PDtoPolarion2275 = ^TDtoPolarion2275;

  TDtoPolarion2274 = packed record
    ApiProperties: TDtoPolarion2275;
    Build: RawUtf8;
    Cluster: RawUtf8;
    LogoUrl: RawUtf8;
    Node: RawUtf8;
    Timezone: RawUtf8;
    Version: RawUtf8;
  end;
  PDtoPolarion2274 = ^TDtoPolarion2274;

  TDtoPolarion2284 = packed record
    BodySizeLimit: integer;
    DefaultPageSize: integer;
    MaxIncludedSize: integer;
    MaxPageSize: integer;
    MaxRelationshipSize: integer;
  end;
  PDtoPolarion2284 = ^TDtoPolarion2284;

  // from #/components/schemas/moveDocumentPartRequestBody
  TPolarionMoveDocumentPartRequestBody = packed record
    After: RawUtf8;
    Before: RawUtf8;
    Parent: RawUtf8;
  end;
  PPolarionMoveDocumentPartRequestBody = ^TPolarionMoveDocumentPartRequestBody;

  // from #/components/schemas/moveProjectRequestBody
  TPolarionMoveProjectRequestBody = packed record
    // Location of the new Project to be created.
    // - Example: "MyLocation"
    Location: RawUtf8;
  end;
  PPolarionMoveProjectRequestBody = ^TPolarionMoveProjectRequestBody;

  // from #/components/schemas/moveWorkItemToDocumentRequestBody
  TPolarionMoveWorkItemToDocumentRequestBody = packed record
    NextPart: RawUtf8;
    PreviousPart: RawUtf8;
    TargetDocument: RawUtf8;
  end;
  PPolarionMoveWorkItemToDocumentRequestBody = ^TPolarionMoveWorkItemToDocumentRequestBody;

  TDtoPolarion2315 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2315 = ^TDtoPolarion2315;

  TDtoPolarion2321 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2321 = ^TDtoPolarion2321;

  TDtoPolarion2327 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2327 = ^TDtoPolarion2327;

  TDtoPolarion2313 = packed record
    _Type: TPolarionEnumPolarion30;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2315;
    Relationships: TDtoPolarion2321;
    Links: TDtoPolarion2327;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2313 = ^TDtoPolarion2313;
  TDtoPolarion2313DynArray = array of TDtoPolarion2313;

  TDtoPolarion2333 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2333 = ^TDtoPolarion2333;

  // from #/components/schemas/page_attachmentsListGetResponse
  TPolarionPageAttachmentsListGetResponse = packed record
    Data: TDtoPolarion2313DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2333;
    Meta: TDtoPolarion223;
  end;
  PPolarionPageAttachmentsListGetResponse = ^TPolarionPageAttachmentsListGetResponse;

  TDtoPolarion2296 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2296 = ^TDtoPolarion2296;

  TDtoPolarion2302 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2302 = ^TDtoPolarion2302;

  TDtoPolarion2308 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2308 = ^TDtoPolarion2308;

  TDtoPolarion2340 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2340 = ^TDtoPolarion2340;

  TDtoPolarion2338 = packed record
    _Type: TPolarionEnumPolarion30;
    Attributes: TDtoPolarion2340;
    Lid: RawUtf8;
  end;
  PDtoPolarion2338 = ^TDtoPolarion2338;
  TDtoPolarion2338DynArray = array of TDtoPolarion2338;

  // from #/components/schemas/page_attachmentsListPostRequest
  TPolarionPageAttachmentsListPostRequest = packed record
    Data: TDtoPolarion2338DynArray;
  end;
  PPolarionPageAttachmentsListPostRequest = ^TPolarionPageAttachmentsListPostRequest;

  TDtoPolarion2337 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2337 = ^TDtoPolarion2337;

  TDtoPolarion2346 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2346 = ^TDtoPolarion2346;

  TDtoPolarion2344 = packed record
    _Type: TPolarionEnumPolarion30;
    Id: RawUtf8;
    Links: TDtoPolarion2346;
  end;
  PDtoPolarion2344 = ^TDtoPolarion2344;
  TDtoPolarion2344DynArray = array of TDtoPolarion2344;

  // from #/components/schemas/page_attachmentsListPostResponse
  TPolarionPageAttachmentsListPostResponse = packed record
    Data: TDtoPolarion2344DynArray;
  end;
  PPolarionPageAttachmentsListPostResponse = ^TPolarionPageAttachmentsListPostResponse;

  TDtoPolarion2343 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2343 = ^TDtoPolarion2343;

  TDtoPolarion2368 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2368 = ^TDtoPolarion2368;

  TDtoPolarion2374 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2374 = ^TDtoPolarion2374;

  TDtoPolarion2380 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2380 = ^TDtoPolarion2380;

  TDtoPolarion2366 = packed record
    _Type: TPolarionEnumPolarion30;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2368;
    Relationships: TDtoPolarion2374;
    Links: TDtoPolarion2380;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2366 = ^TDtoPolarion2366;

  // from #/components/schemas/page_attachmentsSingleGetResponse
  TPolarionPageAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion2366;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionPageAttachmentsSingleGetResponse = ^TPolarionPageAttachmentsSingleGetResponse;

  TDtoPolarion2349 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2349 = ^TDtoPolarion2349;

  TDtoPolarion2355 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2355 = ^TDtoPolarion2355;

  TDtoPolarion2361 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2361 = ^TDtoPolarion2361;

  TDtoPolarion2391 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2391 = ^TDtoPolarion2391;

  TDtoPolarion2389 = packed record
    _Type: TPolarionEnumPolarion30;
    Id: RawUtf8;
    Attributes: TDtoPolarion2391;
  end;
  PDtoPolarion2389 = ^TDtoPolarion2389;

  // from #/components/schemas/page_attachmentsSinglePatchRequest
  TPolarionPageAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion2389;
  end;
  PPolarionPageAttachmentsSinglePatchRequest = ^TPolarionPageAttachmentsSinglePatchRequest;

  TDtoPolarion2388 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2388 = ^TDtoPolarion2388;

  TDtoPolarion2425 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2425 = ^TDtoPolarion2425;

  TDtoPolarion2437 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2437 = ^TDtoPolarion2437;

  TDtoPolarion2422 = packed record
    _Type: TPolarionEnumPolarion31;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2425;
    Relationships: TDtoPolarion2437;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2422 = ^TDtoPolarion2422;
  TDtoPolarion2422DynArray = array of TDtoPolarion2422;

  TDtoPolarion2453 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2453 = ^TDtoPolarion2453;

  // from #/components/schemas/page_commentsListGetResponse
  TPolarionPageCommentsListGetResponse = packed record
    Data: TDtoPolarion2422DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2453;
    Meta: TDtoPolarion223;
  end;
  PPolarionPageCommentsListGetResponse = ^TPolarionPageCommentsListGetResponse;

  TDtoPolarion2395 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2395 = ^TDtoPolarion2395;

  TDtoPolarion2407 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2407 = ^TDtoPolarion2407;

  TDtoPolarion2473 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2473 = ^TDtoPolarion2473;

  TDtoPolarion2480 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion2480 = ^TDtoPolarion2480;

  TDtoPolarion2470 = packed record
    _Type: TPolarionEnumPolarion31;
    Attributes: TDtoPolarion2473;
    Relationships: TDtoPolarion2480;
  end;
  PDtoPolarion2470 = ^TDtoPolarion2470;
  TDtoPolarion2470DynArray = array of TDtoPolarion2470;

  // from #/components/schemas/page_commentsListPostRequest
  TPolarionPageCommentsListPostRequest = packed record
    Data: TDtoPolarion2470DynArray;
  end;
  PPolarionPageCommentsListPostRequest = ^TPolarionPageCommentsListPostRequest;

  TDtoPolarion2458 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2458 = ^TDtoPolarion2458;

  TDtoPolarion2465 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion2465 = ^TDtoPolarion2465;

  TDtoPolarion2487 = packed record
    _Type: TPolarionEnumPolarion31;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion2487 = ^TDtoPolarion2487;
  TDtoPolarion2487DynArray = array of TDtoPolarion2487;

  // from #/components/schemas/page_commentsListPostResponse
  TPolarionPageCommentsListPostResponse = packed record
    Data: TDtoPolarion2487DynArray;
  end;
  PPolarionPageCommentsListPostResponse = ^TPolarionPageCommentsListPostResponse;

  TDtoPolarion2522 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2522 = ^TDtoPolarion2522;

  TDtoPolarion2534 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2534 = ^TDtoPolarion2534;

  TDtoPolarion2519 = packed record
    _Type: TPolarionEnumPolarion31;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2522;
    Relationships: TDtoPolarion2534;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2519 = ^TDtoPolarion2519;

  // from #/components/schemas/page_commentsSingleGetResponse
  TPolarionPageCommentsSingleGetResponse = packed record
    Data: TDtoPolarion2519;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionPageCommentsSingleGetResponse = ^TPolarionPageCommentsSingleGetResponse;

  TDtoPolarion2492 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
  end;
  PDtoPolarion2492 = ^TDtoPolarion2492;

  TDtoPolarion2504 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion2504 = ^TDtoPolarion2504;

  TDtoPolarion2555 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion2555 = ^TDtoPolarion2555;

  TDtoPolarion2553 = packed record
    _Type: TPolarionEnumPolarion31;
    Id: RawUtf8;
    Attributes: TDtoPolarion2555;
  end;
  PDtoPolarion2553 = ^TDtoPolarion2553;

  // from #/components/schemas/page_commentsSinglePatchRequest
  TPolarionPageCommentsSinglePatchRequest = packed record
    Data: TDtoPolarion2553;
  end;
  PPolarionPageCommentsSinglePatchRequest = ^TPolarionPageCommentsSinglePatchRequest;

  TDtoPolarion2552 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion2552 = ^TDtoPolarion2552;

  TDtoPolarion2580 = packed record
    Created: TDateTime;
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    SpaceId: RawUtf8;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2580 = ^TDtoPolarion2580;

  TDtoPolarion2595 = packed record
    Attachments: TDtoPolarion334;
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    Watches: TDtoPolarion334;
  end;
  PDtoPolarion2595 = ^TDtoPolarion2595;

  TDtoPolarion2577 = packed record
    _Type: TPolarionEnumPolarion8;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2580;
    Relationships: TDtoPolarion2595;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2577 = ^TDtoPolarion2577;
  TDtoPolarion2577DynArray = array of TDtoPolarion2577;

  TDtoPolarion2614 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2614 = ^TDtoPolarion2614;

  // from #/components/schemas/pagesListGetResponse
  TPolarionPagesListGetResponse = packed record
    Data: TDtoPolarion2577DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2614;
    Meta: TDtoPolarion223;
  end;
  PPolarionPagesListGetResponse = ^TPolarionPagesListGetResponse;

  TDtoPolarion2557 = packed record
    Created: TDateTime;
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    SpaceId: RawUtf8;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2557 = ^TDtoPolarion2557;

  TDtoPolarion2559 = packed record
    Attachments: TDtoPolarion334;
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    Watches: TDtoPolarion334;
  end;
  PDtoPolarion2559 = ^TDtoPolarion2559;

  TDtoPolarion2625 = packed record
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2625 = ^TDtoPolarion2625;

  TDtoPolarion2630 = packed record
    Author: TDtoPolarion227;
  end;
  PDtoPolarion2630 = ^TDtoPolarion2630;

  TDtoPolarion2622 = packed record
    _Type: TPolarionEnumPolarion8;
    Attributes: TDtoPolarion2625;
    Relationships: TDtoPolarion2630;
  end;
  PDtoPolarion2622 = ^TDtoPolarion2622;
  TDtoPolarion2622DynArray = array of TDtoPolarion2622;

  // from #/components/schemas/pagesListPostRequest
  TPolarionPagesListPostRequest = packed record
    Data: TDtoPolarion2622DynArray;
  end;
  PPolarionPagesListPostRequest = ^TPolarionPagesListPostRequest;

  TDtoPolarion2617 = packed record
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2617 = ^TDtoPolarion2617;

  TDtoPolarion2619 = packed record
    Author: TDtoPolarion227;
  end;
  PDtoPolarion2619 = ^TDtoPolarion2619;

  TDtoPolarion2635 = packed record
    _Type: TPolarionEnumPolarion8;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion2635 = ^TDtoPolarion2635;
  TDtoPolarion2635DynArray = array of TDtoPolarion2635;

  // from #/components/schemas/pagesListPostResponse
  TPolarionPagesListPostResponse = packed record
    Data: TDtoPolarion2635DynArray;
  end;
  PPolarionPagesListPostResponse = ^TPolarionPagesListPostResponse;

  TDtoPolarion2676 = packed record
    Created: TDateTime;
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    SpaceId: RawUtf8;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2676 = ^TDtoPolarion2676;

  TDtoPolarion2691 = packed record
    Attachments: TDtoPolarion334;
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    Watches: TDtoPolarion334;
  end;
  PDtoPolarion2691 = ^TDtoPolarion2691;

  TDtoPolarion2673 = packed record
    _Type: TPolarionEnumPolarion8;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2676;
    Relationships: TDtoPolarion2691;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2673 = ^TDtoPolarion2673;
  TDtoPolarion2673DynArray = array of TDtoPolarion2673;

  // from #/components/schemas/pagesSingleGetResponse
  TPolarionPagesSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionPagesSingleGetResponse = ^TPolarionPagesSingleGetResponse;

  TDtoPolarion2640 = packed record
    Created: TDateTime;
    HomePageContent: TDtoPolarion812;
    PageName: RawUtf8;
    SpaceId: RawUtf8;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion2640 = ^TDtoPolarion2640;

  TDtoPolarion2655 = packed record
    Attachments: TDtoPolarion334;
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
    UpdatedBy: TDtoPolarion227;
    Watches: TDtoPolarion334;
  end;
  PDtoPolarion2655 = ^TDtoPolarion2655;

  TDtoPolarion2719 = packed record
    HomePageContent: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion2719 = ^TDtoPolarion2719;

  TDtoPolarion2724 = packed record
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion2724 = ^TDtoPolarion2724;

  TDtoPolarion2716 = packed record
    _Type: TPolarionEnumPolarion8;
    Id: RawUtf8;
    Attributes: TDtoPolarion2719;
    Relationships: TDtoPolarion2724;
  end;
  PDtoPolarion2716 = ^TDtoPolarion2716;

  // from #/components/schemas/pagesSinglePatchRequest
  TPolarionPagesSinglePatchRequest = packed record
    Data: TDtoPolarion2716;
  end;
  PPolarionPagesSinglePatchRequest = ^TPolarionPagesSinglePatchRequest;

  TDtoPolarion2711 = packed record
    HomePageContent: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion2711 = ^TDtoPolarion2711;

  TDtoPolarion2713 = packed record
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion2713 = ^TDtoPolarion2713;

  TPolarionPatchDocumentAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionDocumentAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchDocumentAttachmentsRequestBody = ^TPolarionPatchDocumentAttachmentsRequestBody;

  TPolarionPatchPageAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionPageAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchPageAttachmentsRequestBody = ^TPolarionPatchPageAttachmentsRequestBody;

  TDtoPolarion2732 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2732 = ^TDtoPolarion2732;

  TDtoPolarion2730 = packed record
    _Type: TPolarionEnumPolarion32;
    Id: RawUtf8;
    Attributes: TDtoPolarion2732;
  end;
  PDtoPolarion2730 = ^TDtoPolarion2730;

  // from #/components/schemas/testrecord_attachmentsSinglePatchRequest
  TPolarionTestrecordAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion2730;
  end;
  PPolarionTestrecordAttachmentsSinglePatchRequest = ^TPolarionTestrecordAttachmentsSinglePatchRequest;

  TPolarionPatchTestRecordAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionTestrecordAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchTestRecordAttachmentsRequestBody = ^TPolarionPatchTestRecordAttachmentsRequestBody;

  TDtoPolarion2729 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2729 = ^TDtoPolarion2729;

  TDtoPolarion2738 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2738 = ^TDtoPolarion2738;

  TDtoPolarion2736 = packed record
    _Type: TPolarionEnumPolarion33;
    Id: RawUtf8;
    Attributes: TDtoPolarion2738;
  end;
  PDtoPolarion2736 = ^TDtoPolarion2736;

  // from #/components/schemas/testrun_attachmentsSinglePatchRequest
  TPolarionTestrunAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion2736;
  end;
  PPolarionTestrunAttachmentsSinglePatchRequest = ^TPolarionTestrunAttachmentsSinglePatchRequest;

  TPolarionPatchTestRunAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionTestrunAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchTestRunAttachmentsRequestBody = ^TPolarionPatchTestRunAttachmentsRequestBody;

  TDtoPolarion2735 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2735 = ^TDtoPolarion2735;

  TDtoPolarion2744 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2744 = ^TDtoPolarion2744;

  TDtoPolarion2742 = packed record
    _Type: TPolarionEnumPolarion34;
    Id: RawUtf8;
    Attributes: TDtoPolarion2744;
  end;
  PDtoPolarion2742 = ^TDtoPolarion2742;

  // from #/components/schemas/teststepresult_attachmentsSinglePatchRequest
  TPolarionTeststepresultAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion2742;
  end;
  PPolarionTeststepresultAttachmentsSinglePatchRequest = ^TPolarionTeststepresultAttachmentsSinglePatchRequest;

  TPolarionPatchTestStepResultAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionTeststepresultAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchTestStepResultAttachmentsRequestBody = ^TPolarionPatchTestStepResultAttachmentsRequestBody;

  TDtoPolarion2741 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2741 = ^TDtoPolarion2741;

  TDtoPolarion2750 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2750 = ^TDtoPolarion2750;

  TDtoPolarion2748 = packed record
    _Type: TPolarionEnumPolarion35;
    Id: RawUtf8;
    Attributes: TDtoPolarion2750;
  end;
  PDtoPolarion2748 = ^TDtoPolarion2748;

  // from #/components/schemas/workitem_attachmentsSinglePatchRequest
  TPolarionWorkitemAttachmentsSinglePatchRequest = packed record
    Data: TDtoPolarion2748;
  end;
  PPolarionWorkitemAttachmentsSinglePatchRequest = ^TPolarionWorkitemAttachmentsSinglePatchRequest;

  TPolarionPatchWorkItemAttachmentsRequestBody = packed record
    // attachments content
    Content: RawByteString;
    Resource: TPolarionWorkitemAttachmentsSinglePatchRequest;
  end;
  PPolarionPatchWorkItemAttachmentsRequestBody = ^TPolarionPatchWorkItemAttachmentsRequestBody;

  TDtoPolarion2747 = packed record
    Title: RawUtf8;
  end;
  PDtoPolarion2747 = ^TDtoPolarion2747;

  TDtoPolarion2752 = packed record
    _Type: TPolarionEnumPolarion36;
    Id: RawUtf8;
  end;
  PDtoPolarion2752 = ^TDtoPolarion2752;
  TDtoPolarion2752DynArray = array of TDtoPolarion2752;

  // from #/components/schemas/plansListDeleteRequest
  TPolarionPlansListDeleteRequest = packed record
    Data: TDtoPolarion2752DynArray;
  end;
  PPolarionPlansListDeleteRequest = ^TPolarionPlansListDeleteRequest;

  TDtoPolarion2779 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Portal: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2779 = ^TDtoPolarion2779;

  // from #/components/schemas/plansListGetResponse
  TPolarionPlansListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2779;
    Meta: TDtoPolarion223;
  end;
  PPolarionPlansListGetResponse = ^TPolarionPlansListGetResponse;

  TDtoPolarion2754 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    Created: TDateTime;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    Updated: TDateTime;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2754 = ^TDtoPolarion2754;

  TDtoPolarion2757 = packed record
    Author: TDtoPolarion227;
    Parent: TDtoPolarion227;
    Project: TDtoPolarion227;
    ProjectSpan: TDtoPolarion334;
    Template: TDtoPolarion227;
    WorkItems: TDtoPolarion334;
  end;
  PDtoPolarion2757 = ^TDtoPolarion2757;

  TDtoPolarion2773 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2773 = ^TDtoPolarion2773;

  TDtoPolarion2798 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2798 = ^TDtoPolarion2798;

  TDtoPolarion2810 = packed record
    Parent: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    Template: TDtoPolarion227;
    WorkItems: TDtoPolarion227;
  end;
  PDtoPolarion2810 = ^TDtoPolarion2810;

  TDtoPolarion2794 = packed record
    _Type: TPolarionEnumPolarion36;
    Attributes: TDtoPolarion2798;
    Relationships: TDtoPolarion2810;
  end;
  PDtoPolarion2794 = ^TDtoPolarion2794;
  TDtoPolarion2794DynArray = array of TDtoPolarion2794;

  // from #/components/schemas/plansListPostRequest
  TPolarionPlansListPostRequest = packed record
    Data: TDtoPolarion2794DynArray;
  end;
  PPolarionPlansListPostRequest = ^TPolarionPlansListPostRequest;

  TDtoPolarion2782 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2782 = ^TDtoPolarion2782;

  TDtoPolarion2785 = packed record
    Parent: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    Template: TDtoPolarion227;
    WorkItems: TDtoPolarion227;
  end;
  PDtoPolarion2785 = ^TDtoPolarion2785;

  TDtoPolarion2824 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2824 = ^TDtoPolarion2824;

  TDtoPolarion2822 = packed record
    _Type: TPolarionEnumPolarion36;
    Id: RawUtf8;
    Links: TDtoPolarion2824;
  end;
  PDtoPolarion2822 = ^TDtoPolarion2822;
  TDtoPolarion2822DynArray = array of TDtoPolarion2822;

  // from #/components/schemas/plansListPostResponse
  TPolarionPlansListPostResponse = packed record
    Data: TDtoPolarion2822DynArray;
  end;
  PPolarionPlansListPostResponse = ^TPolarionPlansListPostResponse;

  TDtoPolarion2821 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2821 = ^TDtoPolarion2821;

  // from #/components/schemas/plansSingleGetResponse
  TPolarionPlansSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionPlansSingleGetResponse = ^TPolarionPlansSingleGetResponse;

  TDtoPolarion2829 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    Created: TDateTime;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    Updated: TDateTime;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2829 = ^TDtoPolarion2829;

  TDtoPolarion2847 = packed record
    Author: TDtoPolarion227;
    Parent: TDtoPolarion227;
    Project: TDtoPolarion227;
    ProjectSpan: TDtoPolarion334;
    Template: TDtoPolarion227;
    WorkItems: TDtoPolarion334;
  end;
  PDtoPolarion2847 = ^TDtoPolarion2847;

  TDtoPolarion2863 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2863 = ^TDtoPolarion2863;

  TDtoPolarion2884 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2884 = ^TDtoPolarion2884;

  TDtoPolarion2894 = packed record
    Parent: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    WorkItems: TDtoPolarion227;
  end;
  PDtoPolarion2894 = ^TDtoPolarion2894;

  TDtoPolarion2880 = packed record
    _Type: TPolarionEnumPolarion36;
    Id: RawUtf8;
    Attributes: TDtoPolarion2884;
    Relationships: TDtoPolarion2894;
  end;
  PDtoPolarion2880 = ^TDtoPolarion2880;

  // from #/components/schemas/plansSinglePatchRequest
  TPolarionPlansSinglePatchRequest = packed record
    Data: TDtoPolarion2880;
  end;
  PPolarionPlansSinglePatchRequest = ^TPolarionPlansSinglePatchRequest;

  TDtoPolarion2870 = packed record
    AllowedTypes: TRawUtf8DynArray;
    CalculationType: TPolarionEnumPolarion37;
    Capacity: double;
    Color: RawUtf8;
    DefaultEstimate: double;
    Description: TDtoPolarion812;
    DueDate: TDate;
    EstimationField: RawUtf8;
    FinishedOn: TDateTime;
    HomePageContent: TDtoPolarion812;
    IsTemplate: boolean;
    Name: RawUtf8;
    PreviousTimeSpent: RawUtf8;
    PrioritizationField: RawUtf8;
    SortOrder: integer;
    StartDate: TDate;
    StartedOn: TDateTime;
    Status: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion2870 = ^TDtoPolarion2870;

  TDtoPolarion2873 = packed record
    Parent: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    WorkItems: TDtoPolarion227;
  end;
  PDtoPolarion2873 = ^TDtoPolarion2873;

  TPolarionPostDocumentAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionDocumentAttachmentsListPostRequest;
  end;
  PPolarionPostDocumentAttachmentsRequestBody = ^TPolarionPostDocumentAttachmentsRequestBody;

  TPolarionPostIconsRequestBody = packed record
    // icons' content
    Files: TRawByteStringDynArray;
    Resource: TPolarionIconsListPostRequest;
  end;
  PPolarionPostIconsRequestBody = ^TPolarionPostIconsRequestBody;

  TPolarionPostImportActionRequestBody = packed record
    // excel file content
    _File: RawByteString;
    Resource: TPolarionImportTestResultsRequestBody;
  end;
  PPolarionPostImportActionRequestBody = ^TPolarionPostImportActionRequestBody;

  TPolarionPostPageAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionPageAttachmentsListPostRequest;
  end;
  PPolarionPostPageAttachmentsRequestBody = ^TPolarionPostPageAttachmentsRequestBody;

  TDtoPolarion2906 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2906 = ^TDtoPolarion2906;

  TDtoPolarion2904 = packed record
    _Type: TPolarionEnumPolarion32;
    Attributes: TDtoPolarion2906;
    Lid: RawUtf8;
  end;
  PDtoPolarion2904 = ^TDtoPolarion2904;
  TDtoPolarion2904DynArray = array of TDtoPolarion2904;

  // from #/components/schemas/testrecord_attachmentsListPostRequest
  TPolarionTestrecordAttachmentsListPostRequest = packed record
    Data: TDtoPolarion2904DynArray;
  end;
  PPolarionTestrecordAttachmentsListPostRequest = ^TPolarionTestrecordAttachmentsListPostRequest;

  TPolarionPostTestRecordAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionTestrecordAttachmentsListPostRequest;
  end;
  PPolarionPostTestRecordAttachmentsRequestBody = ^TPolarionPostTestRecordAttachmentsRequestBody;

  TDtoPolarion2903 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2903 = ^TDtoPolarion2903;

  TDtoPolarion2912 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2912 = ^TDtoPolarion2912;

  TDtoPolarion2910 = packed record
    _Type: TPolarionEnumPolarion33;
    Attributes: TDtoPolarion2912;
    Lid: RawUtf8;
  end;
  PDtoPolarion2910 = ^TDtoPolarion2910;
  TDtoPolarion2910DynArray = array of TDtoPolarion2910;

  // from #/components/schemas/testrun_attachmentsListPostRequest
  TPolarionTestrunAttachmentsListPostRequest = packed record
    Data: TDtoPolarion2910DynArray;
  end;
  PPolarionTestrunAttachmentsListPostRequest = ^TPolarionTestrunAttachmentsListPostRequest;

  TPolarionPostTestRunAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionTestrunAttachmentsListPostRequest;
  end;
  PPolarionPostTestRunAttachmentsRequestBody = ^TPolarionPostTestRunAttachmentsRequestBody;

  TDtoPolarion2909 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2909 = ^TDtoPolarion2909;

  TDtoPolarion2918 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2918 = ^TDtoPolarion2918;

  TDtoPolarion2916 = packed record
    _Type: TPolarionEnumPolarion34;
    Attributes: TDtoPolarion2918;
    Lid: RawUtf8;
  end;
  PDtoPolarion2916 = ^TDtoPolarion2916;
  TDtoPolarion2916DynArray = array of TDtoPolarion2916;

  // from #/components/schemas/teststepresult_attachmentsListPostRequest
  TPolarionTeststepresultAttachmentsListPostRequest = packed record
    Data: TDtoPolarion2916DynArray;
  end;
  PPolarionTeststepresultAttachmentsListPostRequest = ^TPolarionTeststepresultAttachmentsListPostRequest;

  TPolarionPostTestStepResultAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionTeststepresultAttachmentsListPostRequest;
  end;
  PPolarionPostTestStepResultAttachmentsRequestBody = ^TPolarionPostTestStepResultAttachmentsRequestBody;

  TDtoPolarion2915 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2915 = ^TDtoPolarion2915;

  TDtoPolarion2924 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2924 = ^TDtoPolarion2924;

  TDtoPolarion2922 = packed record
    _Type: TPolarionEnumPolarion35;
    Attributes: TDtoPolarion2924;
    Lid: RawUtf8;
  end;
  PDtoPolarion2922 = ^TDtoPolarion2922;
  TDtoPolarion2922DynArray = array of TDtoPolarion2922;

  // from #/components/schemas/workitem_attachmentsListPostRequest
  TPolarionWorkitemAttachmentsListPostRequest = packed record
    Data: TDtoPolarion2922DynArray;
  end;
  PPolarionWorkitemAttachmentsListPostRequest = ^TPolarionWorkitemAttachmentsListPostRequest;

  TPolarionPostWorkItemAttachmentsRequestBody = packed record
    // attachments content
    Files: TRawByteStringDynArray;
    Resource: TPolarionWorkitemAttachmentsListPostRequest;
  end;
  PPolarionPostWorkItemAttachmentsRequestBody = ^TPolarionPostWorkItemAttachmentsRequestBody;

  TDtoPolarion2921 = packed record
    FileName: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion2921 = ^TDtoPolarion2921;

  TDtoPolarion2937 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2937 = ^TDtoPolarion2937;

  // from #/components/schemas/projectsListGetResponse
  TPolarionProjectsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2937;
    Meta: TDtoPolarion223;
  end;
  PPolarionProjectsListGetResponse = ^TPolarionProjectsListGetResponse;

  TDtoPolarion2926 = packed record
    Active: boolean;
    Color: RawUtf8;
    Description: TDtoPolarion812;
    Finish: TDate;
    Icon: RawUtf8;
    Id: RawUtf8;
    LockWorkRecordsDate: TDate;
    Name: RawUtf8;
    Start: TDate;
    TrackerPrefix: RawUtf8;
  end;
  PDtoPolarion2926 = ^TDtoPolarion2926;

  TDtoPolarion2928 = packed record
    Lead: TDtoPolarion227;
  end;
  PDtoPolarion2928 = ^TDtoPolarion2928;

  // from #/components/schemas/projectsSingleGetResponse
  TPolarionProjectsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionProjectsSingleGetResponse = ^TPolarionProjectsSingleGetResponse;

  TDtoPolarion2942 = packed record
    Active: boolean;
    Color: RawUtf8;
    Description: TDtoPolarion812;
    Finish: TDate;
    Icon: RawUtf8;
    Id: RawUtf8;
    LockWorkRecordsDate: TDate;
    Name: RawUtf8;
    Start: TDate;
    TrackerPrefix: RawUtf8;
  end;
  PDtoPolarion2942 = ^TDtoPolarion2942;

  TDtoPolarion2947 = packed record
    Lead: TDtoPolarion227;
  end;
  PDtoPolarion2947 = ^TDtoPolarion2947;

  TDtoPolarion2968 = packed record
    Active: boolean;
    Color: RawUtf8;
    Description: TDtoPolarion812;
    Finish: TDate;
    Icon: RawUtf8;
    LockWorkRecordsDate: TDate;
    Name: RawUtf8;
    Start: TDate;
    TrackerPrefix: RawUtf8;
  end;
  PDtoPolarion2968 = ^TDtoPolarion2968;

  TDtoPolarion2973 = packed record
    Lead: TDtoPolarion227;
  end;
  PDtoPolarion2973 = ^TDtoPolarion2973;

  TDtoPolarion2965 = packed record
    _Type: TPolarionEnumPolarion7;
    Id: RawUtf8;
    Attributes: TDtoPolarion2968;
    Relationships: TDtoPolarion2973;
  end;
  PDtoPolarion2965 = ^TDtoPolarion2965;

  // from #/components/schemas/projectsSinglePatchRequest
  TPolarionProjectsSinglePatchRequest = packed record
    Data: TDtoPolarion2965;
  end;
  PPolarionProjectsSinglePatchRequest = ^TPolarionProjectsSinglePatchRequest;

  TDtoPolarion2957 = packed record
    Active: boolean;
    Color: RawUtf8;
    Description: TDtoPolarion812;
    Finish: TDate;
    Icon: RawUtf8;
    LockWorkRecordsDate: TDate;
    Name: RawUtf8;
    Start: TDate;
    TrackerPrefix: RawUtf8;
  end;
  PDtoPolarion2957 = ^TDtoPolarion2957;

  TDtoPolarion2962 = packed record
    Lead: TDtoPolarion227;
  end;
  PDtoPolarion2962 = ^TDtoPolarion2962;

  TDtoPolarion2985 = packed record
    CustomIcon: RawUtf8;
    Description: RawUtf8;
    Distributions: TRawUtf8DynArray;
    Id: RawUtf8;
    IsDefault: boolean;
    Name: RawUtf8;
    Parameters: variant;
  end;
  PDtoPolarion2985 = ^TDtoPolarion2985;

  TDtoPolarion2983 = packed record
    _Type: TPolarionEnumPolarion39;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion2985;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion2983 = ^TDtoPolarion2983;
  TDtoPolarion2983DynArray = array of TDtoPolarion2983;

  TDtoPolarion2992 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion2992 = ^TDtoPolarion2992;

  // from #/components/schemas/projecttemplatesListGetResponse
  TPolarionProjecttemplatesListGetResponse = packed record
    Data: TDtoPolarion2983DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion2992;
    Meta: TDtoPolarion223;
  end;
  PPolarionProjecttemplatesListGetResponse = ^TPolarionProjecttemplatesListGetResponse;

  TDtoPolarion2977 = packed record
    CustomIcon: RawUtf8;
    Description: RawUtf8;
    Distributions: TRawUtf8DynArray;
    Id: RawUtf8;
    IsDefault: boolean;
    Name: RawUtf8;
    Parameters: variant;
  end;
  PDtoPolarion2977 = ^TDtoPolarion2977;

  // from #/components/schemas/RelationshipDataBody
  TPolarionRelationshipDataBody = packed record
    Id: RawUtf8;
    _Type: TPolarionEnumPolarion40;
  end;
  PPolarionRelationshipDataBody = ^TPolarionRelationshipDataBody;
  TPolarionRelationshipDataBodyDynArray = array of TPolarionRelationshipDataBody;

  TPolarionRelationshipDataListRequest = packed record
    Data: TPolarionRelationshipDataBodyDynArray;
  end;
  PPolarionRelationshipDataListRequest = ^TPolarionRelationshipDataListRequest;

  TPolarionRelationshipDataListResponse = packed record
    Data: TPolarionRelationshipDataBodyDynArray;
  end;
  PPolarionRelationshipDataListResponse = ^TPolarionRelationshipDataListResponse;

  TPolarionRelationshipDataSingleRequest = packed record
    Data: TPolarionRelationshipDataBody;
  end;
  PPolarionRelationshipDataSingleRequest = ^TPolarionRelationshipDataSingleRequest;

  TPolarionRelationshipDataSingleResponse = packed record
    Data: TPolarionRelationshipDataBody;
  end;
  PPolarionRelationshipDataSingleResponse = ^TPolarionRelationshipDataSingleResponse;

  TDtoPolarion2995 = packed record
    _Type: TPolarionEnumPolarion40;
    Id: RawUtf8;
  end;
  PDtoPolarion2995 = ^TDtoPolarion2995;
  TDtoPolarion2995DynArray = array of TDtoPolarion2995;

  // from #/components/schemas/relationshipsListDeleteRequest
  TPolarionRelationshipsListDeleteRequest = packed record
    Data: TDtoPolarion2995DynArray;
  end;
  PPolarionRelationshipsListDeleteRequest = ^TPolarionRelationshipsListDeleteRequest;

  // from #/components/schemas/ResourceReference
  TPolarionResourceReference = packed record
    ContainedResource: boolean;
  end;
  PPolarionResourceReference = ^TPolarionResourceReference;

  TPolarionResourceQueryContext = packed record
    ContextResourceReference: TPolarionResourceReference;
  end;
  PPolarionResourceQueryContext = ^TPolarionResourceQueryContext;

  // from #/components/schemas/reuseCollectionRequestBody
  TPolarionReuseCollectionRequestBody = packed record
    // The name of the new Collection.
    // - Example: "Name"
    TargetCollectionName: RawUtf8;
    // Project where new Collection will be created.
    // - Example: "MyProjectId"
    TargetProjectId: RawUtf8;
  end;
  PPolarionReuseCollectionRequestBody = ^TPolarionReuseCollectionRequestBody;

  TDtoPolarion3010 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3010 = ^TDtoPolarion3010;

  // from #/components/schemas/revisionsListGetResponse
  TPolarionRevisionsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3010;
    Meta: TDtoPolarion223;
  end;
  PPolarionRevisionsListGetResponse = ^TPolarionRevisionsListGetResponse;

  TDtoPolarion2997 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    InternalCommit: boolean;
    Message: RawUtf8;
    RepositoryName: RawUtf8;
  end;
  PDtoPolarion2997 = ^TDtoPolarion2997;

  TDtoPolarion3001 = packed record
    Author: TDtoPolarion227;
  end;
  PDtoPolarion3001 = ^TDtoPolarion3001;

  // from #/components/schemas/revisionsSingleGetResponse
  TPolarionRevisionsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionRevisionsSingleGetResponse = ^TPolarionRevisionsSingleGetResponse;

  TDtoPolarion3014 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    InternalCommit: boolean;
    Message: RawUtf8;
    RepositoryName: RawUtf8;
  end;
  PDtoPolarion3014 = ^TDtoPolarion3014;

  TDtoPolarion3018 = packed record
    Author: TDtoPolarion227;
  end;
  PDtoPolarion3018 = ^TDtoPolarion3018;

  // from #/components/schemas/setLicenseRequestBody
  TPolarionSetLicenseRequestBody = packed record
    // Is concurrent user
    // - Example: 1
    Concurrent: boolean;
    // License group
    // - Example: "Department"
    Group: RawUtf8;
    // User's license type
    License: TPolarionEnumPolarion42;
  end;
  PPolarionSetLicenseRequestBody = ^TPolarionSetLicenseRequestBody;

  // from #/components/schemas/sparseFields
  TPolarionSparseFields = packed record
    // Requested fields
    // - Example: "@all"
    Categories: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Collections: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Customfields: RawUtf8;
    // Requested fields
    // - Example: "@all"
    DocumentAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    DocumentComments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    DocumentParts: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Documents: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Enumerations: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Externallylinkedworkitems: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Featureselections: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Globalroles: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Icons: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Jobs: RawUtf8;
    // Requested fields
    // - Example: "@all"
    License: RawUtf8;
    // Requested fields
    // - Example: "@all"
    LicenseAssignments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    LicenseSlots: RawUtf8;
    // Requested fields
    // - Example: "@all"
    LicenseTypes: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Linkedoslcresources: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Linkedworkitems: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Metadata: RawUtf8;
    // Requested fields
    // - Example: "@all"
    PageAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    PageComments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Pages: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Plans: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Projectroles: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Projects: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Projecttemplates: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Revisions: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TestparameterDefinitions: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Testparameters: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TestrecordAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Testrecords: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TestrunAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TestrunComments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Testruns: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TeststepResults: RawUtf8;
    // Requested fields
    // - Example: "@all"
    TeststepresultAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Teststeps: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Usergroups: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Users: RawUtf8;
    // Requested fields
    // - Example: "@all"
    WorkitemApprovals: RawUtf8;
    // Requested fields
    // - Example: "@all"
    WorkitemAttachments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    WorkitemComments: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Workitems: RawUtf8;
    // Requested fields
    // - Example: "@all"
    Workrecords: RawUtf8;
  end;
  PPolarionSparseFields = ^TPolarionSparseFields;

  TDtoPolarion3028 = packed record
    _Type: TPolarionEnumPolarion43;
    Id: RawUtf8;
  end;
  PDtoPolarion3028 = ^TDtoPolarion3028;
  TDtoPolarion3028DynArray = array of TDtoPolarion3028;

  // from #/components/schemas/testparameter_definitionsListDeleteRequest
  TPolarionTestparameterDefinitionsListDeleteRequest = packed record
    Data: TDtoPolarion3028DynArray;
  end;
  PPolarionTestparameterDefinitionsListDeleteRequest = ^TPolarionTestparameterDefinitionsListDeleteRequest;

  TDtoPolarion3038 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3038 = ^TDtoPolarion3038;

  TDtoPolarion3036 = packed record
    _Type: TPolarionEnumPolarion43;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion3038;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion3036 = ^TDtoPolarion3036;
  TDtoPolarion3036DynArray = array of TDtoPolarion3036;

  TDtoPolarion3045 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3045 = ^TDtoPolarion3045;

  // from #/components/schemas/testparameter_definitionsListGetResponse
  TPolarionTestparameterDefinitionsListGetResponse = packed record
    Data: TDtoPolarion3036DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestparameterDefinitionsListGetResponse = ^TPolarionTestparameterDefinitionsListGetResponse;

  TDtoPolarion3030 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3030 = ^TDtoPolarion3030;

  TDtoPolarion3052 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3052 = ^TDtoPolarion3052;

  TDtoPolarion3050 = packed record
    _Type: TPolarionEnumPolarion43;
    Attributes: TDtoPolarion3052;
  end;
  PDtoPolarion3050 = ^TDtoPolarion3050;
  TDtoPolarion3050DynArray = array of TDtoPolarion3050;

  // from #/components/schemas/testparameter_definitionsListPostRequest
  TPolarionTestparameterDefinitionsListPostRequest = packed record
    Data: TDtoPolarion3050DynArray;
  end;
  PPolarionTestparameterDefinitionsListPostRequest = ^TPolarionTestparameterDefinitionsListPostRequest;

  TDtoPolarion3049 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3049 = ^TDtoPolarion3049;

  TDtoPolarion3055 = packed record
    _Type: TPolarionEnumPolarion43;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion3055 = ^TDtoPolarion3055;
  TDtoPolarion3055DynArray = array of TDtoPolarion3055;

  // from #/components/schemas/testparameter_definitionsListPostResponse
  TPolarionTestparameterDefinitionsListPostResponse = packed record
    Data: TDtoPolarion3055DynArray;
  end;
  PPolarionTestparameterDefinitionsListPostResponse = ^TPolarionTestparameterDefinitionsListPostResponse;

  TDtoPolarion3067 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3067 = ^TDtoPolarion3067;

  TDtoPolarion3065 = packed record
    _Type: TPolarionEnumPolarion43;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion3067;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion3065 = ^TDtoPolarion3065;

  // from #/components/schemas/testparameter_definitionsSingleGetResponse
  TPolarionTestparameterDefinitionsSingleGetResponse = packed record
    Data: TDtoPolarion3065;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestparameterDefinitionsSingleGetResponse = ^TPolarionTestparameterDefinitionsSingleGetResponse;

  TDtoPolarion3059 = packed record
    Name: RawUtf8;
  end;
  PDtoPolarion3059 = ^TDtoPolarion3059;

  TDtoPolarion3075 = packed record
    _Type: TPolarionEnumPolarion44;
    Id: RawUtf8;
  end;
  PDtoPolarion3075 = ^TDtoPolarion3075;
  TDtoPolarion3075DynArray = array of TDtoPolarion3075;

  // from #/components/schemas/testparametersListDeleteRequest
  TPolarionTestparametersListDeleteRequest = packed record
    Data: TDtoPolarion3075DynArray;
  end;
  PPolarionTestparametersListDeleteRequest = ^TPolarionTestparametersListDeleteRequest;

  // from #/components/schemas/testparametersListGetResponse
  TPolarionTestparametersListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestparametersListGetResponse = ^TPolarionTestparametersListGetResponse;

  TDtoPolarion3077 = packed record
    Name: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion3077 = ^TDtoPolarion3077;

  TDtoPolarion3078 = packed record
    Definition: TDtoPolarion227;
  end;
  PDtoPolarion3078 = ^TDtoPolarion3078;

  TDtoPolarion3093 = packed record
    Name: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion3093 = ^TDtoPolarion3093;

  TDtoPolarion3091 = packed record
    _Type: TPolarionEnumPolarion44;
    Attributes: TDtoPolarion3093;
  end;
  PDtoPolarion3091 = ^TDtoPolarion3091;
  TDtoPolarion3091DynArray = array of TDtoPolarion3091;

  // from #/components/schemas/testparametersListPostRequest
  TPolarionTestparametersListPostRequest = packed record
    Data: TDtoPolarion3091DynArray;
  end;
  PPolarionTestparametersListPostRequest = ^TPolarionTestparametersListPostRequest;

  TDtoPolarion3090 = packed record
    Name: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion3090 = ^TDtoPolarion3090;

  TDtoPolarion3096 = packed record
    _Type: TPolarionEnumPolarion44;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion3096 = ^TDtoPolarion3096;
  TDtoPolarion3096DynArray = array of TDtoPolarion3096;

  // from #/components/schemas/testparametersListPostResponse
  TPolarionTestparametersListPostResponse = packed record
    Data: TDtoPolarion3096DynArray;
  end;
  PPolarionTestparametersListPostResponse = ^TPolarionTestparametersListPostResponse;

  // from #/components/schemas/testparametersSingleGetResponse
  TPolarionTestparametersSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestparametersSingleGetResponse = ^TPolarionTestparametersSingleGetResponse;

  TDtoPolarion3100 = packed record
    Name: RawUtf8;
    Value: RawUtf8;
  end;
  PDtoPolarion3100 = ^TDtoPolarion3100;

  TDtoPolarion3104 = packed record
    Definition: TDtoPolarion227;
  end;
  PDtoPolarion3104 = ^TDtoPolarion3104;

  TDtoPolarion3114 = packed record
    _Type: TPolarionEnumPolarion32;
    Id: RawUtf8;
  end;
  PDtoPolarion3114 = ^TDtoPolarion3114;
  TDtoPolarion3114DynArray = array of TDtoPolarion3114;

  // from #/components/schemas/testrecord_attachmentsListDeleteRequest
  TPolarionTestrecordAttachmentsListDeleteRequest = packed record
    Data: TDtoPolarion3114DynArray;
  end;
  PPolarionTestrecordAttachmentsListDeleteRequest = ^TPolarionTestrecordAttachmentsListDeleteRequest;

  // from #/components/schemas/testrecord_attachmentsListGetResponse
  TPolarionTestrecordAttachmentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestrecordAttachmentsListGetResponse = ^TPolarionTestrecordAttachmentsListGetResponse;

  TDtoPolarion3117 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3117 = ^TDtoPolarion3117;

  TDtoPolarion3123 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3123 = ^TDtoPolarion3123;

  TDtoPolarion3129 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3129 = ^TDtoPolarion3129;

  TDtoPolarion3141 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3141 = ^TDtoPolarion3141;

  TDtoPolarion3139 = packed record
    _Type: TPolarionEnumPolarion32;
    Id: RawUtf8;
    Links: TDtoPolarion3141;
  end;
  PDtoPolarion3139 = ^TDtoPolarion3139;
  TDtoPolarion3139DynArray = array of TDtoPolarion3139;

  // from #/components/schemas/testrecord_attachmentsListPostResponse
  TPolarionTestrecordAttachmentsListPostResponse = packed record
    Data: TDtoPolarion3139DynArray;
  end;
  PPolarionTestrecordAttachmentsListPostResponse = ^TPolarionTestrecordAttachmentsListPostResponse;

  TDtoPolarion3138 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3138 = ^TDtoPolarion3138;

  // from #/components/schemas/testrecord_attachmentsSingleGetResponse
  TPolarionTestrecordAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestrecordAttachmentsSingleGetResponse = ^TPolarionTestrecordAttachmentsSingleGetResponse;

  TDtoPolarion3144 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3144 = ^TDtoPolarion3144;

  TDtoPolarion3150 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3150 = ^TDtoPolarion3150;

  TDtoPolarion3156 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3156 = ^TDtoPolarion3156;

  // from #/components/schemas/testrecordsListGetResponse
  TPolarionTestrecordsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestrecordsListGetResponse = ^TPolarionTestrecordsListGetResponse;

  TDtoPolarion3163 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Iteration: integer;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3163 = ^TDtoPolarion3163;

  TDtoPolarion3165 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
    TestCase: TDtoPolarion227;
  end;
  PDtoPolarion3165 = ^TDtoPolarion3165;

  TDtoPolarion3190 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3190 = ^TDtoPolarion3190;

  TDtoPolarion3197 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
  end;
  PDtoPolarion3197 = ^TDtoPolarion3197;

  TDtoPolarion3187 = packed record
    _Type: TPolarionEnumPolarion45;
    Id: RawUtf8;
    Attributes: TDtoPolarion3190;
    Relationships: TDtoPolarion3197;
  end;
  PDtoPolarion3187 = ^TDtoPolarion3187;
  TDtoPolarion3187DynArray = array of TDtoPolarion3187;

  // from #/components/schemas/testrecordsListPatchRequest
  TPolarionTestrecordsListPatchRequest = packed record
    Data: TDtoPolarion3187DynArray;
  end;
  PPolarionTestrecordsListPatchRequest = ^TPolarionTestrecordsListPatchRequest;

  TDtoPolarion3180 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3180 = ^TDtoPolarion3180;

  TDtoPolarion3182 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
  end;
  PDtoPolarion3182 = ^TDtoPolarion3182;

  TDtoPolarion3224 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3224 = ^TDtoPolarion3224;

  TDtoPolarion3233 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
    TestCase: TDtoPolarion227;
  end;
  PDtoPolarion3233 = ^TDtoPolarion3233;

  TDtoPolarion3221 = packed record
    _Type: TPolarionEnumPolarion45;
    Attributes: TDtoPolarion3224;
    Relationships: TDtoPolarion3233;
  end;
  PDtoPolarion3221 = ^TDtoPolarion3221;
  TDtoPolarion3221DynArray = array of TDtoPolarion3221;

  // from #/components/schemas/testrecordsListPostRequest
  TPolarionTestrecordsListPostRequest = packed record
    Data: TDtoPolarion3221DynArray;
  end;
  PPolarionTestrecordsListPostRequest = ^TPolarionTestrecordsListPostRequest;

  TDtoPolarion3205 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3205 = ^TDtoPolarion3205;

  TDtoPolarion3214 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
    TestCase: TDtoPolarion227;
  end;
  PDtoPolarion3214 = ^TDtoPolarion3214;

  TDtoPolarion3242 = packed record
    _Type: TPolarionEnumPolarion45;
    Id: RawUtf8;
    Links: TDtoPolarion993;
  end;
  PDtoPolarion3242 = ^TDtoPolarion3242;
  TDtoPolarion3242DynArray = array of TDtoPolarion3242;

  // from #/components/schemas/testrecordsListPostResponse
  TPolarionTestrecordsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTestrecordsListPostResponse = ^TPolarionTestrecordsListPostResponse;

  // from #/components/schemas/testrecordsSingleGetResponse
  TPolarionTestrecordsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestrecordsSingleGetResponse = ^TPolarionTestrecordsSingleGetResponse;

  TDtoPolarion3247 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Iteration: integer;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3247 = ^TDtoPolarion3247;

  TDtoPolarion3256 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
    TestCase: TDtoPolarion227;
  end;
  PDtoPolarion3256 = ^TDtoPolarion3256;

  TDtoPolarion3287 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3287 = ^TDtoPolarion3287;

  TDtoPolarion3294 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
  end;
  PDtoPolarion3294 = ^TDtoPolarion3294;

  TDtoPolarion3284 = packed record
    _Type: TPolarionEnumPolarion45;
    Id: RawUtf8;
    Attributes: TDtoPolarion3287;
    Relationships: TDtoPolarion3294;
  end;
  PDtoPolarion3284 = ^TDtoPolarion3284;

  // from #/components/schemas/testrecordsSinglePatchRequest
  TPolarionTestrecordsSinglePatchRequest = packed record
    Data: TDtoPolarion3284;
  end;
  PPolarionTestrecordsSinglePatchRequest = ^TPolarionTestrecordsSinglePatchRequest;

  TDtoPolarion3272 = packed record
    Comment: TDtoPolarion812;
    Duration: double;
    Executed: TDateTime;
    Result: RawUtf8;
    TestCaseRevision: RawUtf8;
  end;
  PDtoPolarion3272 = ^TDtoPolarion3272;

  TDtoPolarion3279 = packed record
    Defect: TDtoPolarion227;
    ExecutedBy: TDtoPolarion227;
  end;
  PDtoPolarion3279 = ^TDtoPolarion3279;

  TDtoPolarion3300 = packed record
    _Type: TPolarionEnumPolarion33;
    Id: RawUtf8;
  end;
  PDtoPolarion3300 = ^TDtoPolarion3300;
  TDtoPolarion3300DynArray = array of TDtoPolarion3300;

  // from #/components/schemas/testrun_attachmentsListDeleteRequest
  TPolarionTestrunAttachmentsListDeleteRequest = packed record
    Data: TDtoPolarion3300DynArray;
  end;
  PPolarionTestrunAttachmentsListDeleteRequest = ^TPolarionTestrunAttachmentsListDeleteRequest;

  // from #/components/schemas/testrun_attachmentsListGetResponse
  TPolarionTestrunAttachmentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestrunAttachmentsListGetResponse = ^TPolarionTestrunAttachmentsListGetResponse;

  TDtoPolarion3303 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3303 = ^TDtoPolarion3303;

  TDtoPolarion3309 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3309 = ^TDtoPolarion3309;

  TDtoPolarion3315 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3315 = ^TDtoPolarion3315;

  // from #/components/schemas/testrun_attachmentsListPostResponse
  TPolarionTestrunAttachmentsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTestrunAttachmentsListPostResponse = ^TPolarionTestrunAttachmentsListPostResponse;

  TDtoPolarion3324 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3324 = ^TDtoPolarion3324;

  // from #/components/schemas/testrun_attachmentsSingleGetResponse
  TPolarionTestrunAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestrunAttachmentsSingleGetResponse = ^TPolarionTestrunAttachmentsSingleGetResponse;

  TDtoPolarion3327 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3327 = ^TDtoPolarion3327;

  TDtoPolarion3333 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3333 = ^TDtoPolarion3333;

  TDtoPolarion3339 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3339 = ^TDtoPolarion3339;

  // from #/components/schemas/testrun_commentsListGetResponse
  TPolarionTestrunCommentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestrunCommentsListGetResponse = ^TPolarionTestrunCommentsListGetResponse;

  TDtoPolarion3346 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion3346 = ^TDtoPolarion3346;

  TDtoPolarion3358 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3358 = ^TDtoPolarion3358;

  TDtoPolarion3380 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion3380 = ^TDtoPolarion3380;

  TDtoPolarion3378 = packed record
    _Type: TPolarionEnumPolarion46;
    Id: RawUtf8;
    Attributes: TDtoPolarion3380;
  end;
  PDtoPolarion3378 = ^TDtoPolarion3378;
  TDtoPolarion3378DynArray = array of TDtoPolarion3378;

  // from #/components/schemas/testrun_commentsListPatchRequest
  TPolarionTestrunCommentsListPatchRequest = packed record
    Data: TDtoPolarion3378DynArray;
  end;
  PPolarionTestrunCommentsListPatchRequest = ^TPolarionTestrunCommentsListPatchRequest;

  TDtoPolarion3377 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion3377 = ^TDtoPolarion3377;

  TDtoPolarion3397 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion3397 = ^TDtoPolarion3397;

  TDtoPolarion3404 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion3404 = ^TDtoPolarion3404;

  TDtoPolarion3394 = packed record
    _Type: TPolarionEnumPolarion46;
    Attributes: TDtoPolarion3397;
    Relationships: TDtoPolarion3404;
  end;
  PDtoPolarion3394 = ^TDtoPolarion3394;
  TDtoPolarion3394DynArray = array of TDtoPolarion3394;

  // from #/components/schemas/testrun_commentsListPostRequest
  TPolarionTestrunCommentsListPostRequest = packed record
    Data: TDtoPolarion3394DynArray;
  end;
  PPolarionTestrunCommentsListPostRequest = ^TPolarionTestrunCommentsListPostRequest;

  TDtoPolarion3382 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion3382 = ^TDtoPolarion3382;

  TDtoPolarion3389 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion3389 = ^TDtoPolarion3389;

  // from #/components/schemas/testrun_commentsListPostResponse
  TPolarionTestrunCommentsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTestrunCommentsListPostResponse = ^TPolarionTestrunCommentsListPostResponse;

  // from #/components/schemas/testrun_commentsSingleGetResponse
  TPolarionTestrunCommentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestrunCommentsSingleGetResponse = ^TPolarionTestrunCommentsSingleGetResponse;

  TDtoPolarion3414 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion3414 = ^TDtoPolarion3414;

  TDtoPolarion3426 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3426 = ^TDtoPolarion3426;

  TDtoPolarion3447 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion3447 = ^TDtoPolarion3447;

  TDtoPolarion3445 = packed record
    _Type: TPolarionEnumPolarion46;
    Id: RawUtf8;
    Attributes: TDtoPolarion3447;
  end;
  PDtoPolarion3445 = ^TDtoPolarion3445;

  // from #/components/schemas/testrun_commentsSinglePatchRequest
  TPolarionTestrunCommentsSinglePatchRequest = packed record
    Data: TDtoPolarion3445;
  end;
  PPolarionTestrunCommentsSinglePatchRequest = ^TPolarionTestrunCommentsSinglePatchRequest;

  TDtoPolarion3444 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion3444 = ^TDtoPolarion3444;

  TDtoPolarion3449 = packed record
    _Type: TPolarionEnumPolarion9;
    Id: RawUtf8;
  end;
  PDtoPolarion3449 = ^TDtoPolarion3449;
  TDtoPolarion3449DynArray = array of TDtoPolarion3449;

  // from #/components/schemas/testrunsListDeleteRequest
  TPolarionTestrunsListDeleteRequest = packed record
    Data: TDtoPolarion3449DynArray;
  end;
  PPolarionTestrunsListDeleteRequest = ^TPolarionTestrunsListDeleteRequest;

  TDtoPolarion3474 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Portal: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3474 = ^TDtoPolarion3474;

  // from #/components/schemas/testrunsListGetResponse
  TPolarionTestrunsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3474;
    Meta: TDtoPolarion223;
  end;
  PPolarionTestrunsListGetResponse = ^TPolarionTestrunsListGetResponse;

  TDtoPolarion3451 = packed record
    Created: TDateTime;
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IdPrefix: RawUtf8;
    IsTemplate: boolean;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3451 = ^TDtoPolarion3451;

  TDtoPolarion3453 = packed record
    Author: TDtoPolarion227;
    Document: TDtoPolarion227;
    Project: TDtoPolarion227;
    ProjectSpan: TDtoPolarion334;
    SummaryDefect: TDtoPolarion227;
    Template: TDtoPolarion227;
  end;
  PDtoPolarion3453 = ^TDtoPolarion3453;

  TDtoPolarion3468 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3468 = ^TDtoPolarion3468;

  TDtoPolarion3489 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    IdPrefix: RawUtf8;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3489 = ^TDtoPolarion3489;

  TDtoPolarion3498 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
  end;
  PDtoPolarion3498 = ^TDtoPolarion3498;

  TDtoPolarion3486 = packed record
    _Type: TPolarionEnumPolarion9;
    Id: RawUtf8;
    Attributes: TDtoPolarion3489;
    Relationships: TDtoPolarion3498;
  end;
  PDtoPolarion3486 = ^TDtoPolarion3486;
  TDtoPolarion3486DynArray = array of TDtoPolarion3486;

  // from #/components/schemas/testrunsListPatchRequest
  TPolarionTestrunsListPatchRequest = packed record
    Data: TDtoPolarion3486DynArray;
  end;
  PPolarionTestrunsListPatchRequest = ^TPolarionTestrunsListPatchRequest;

  TDtoPolarion3477 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    IdPrefix: RawUtf8;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3477 = ^TDtoPolarion3477;

  TDtoPolarion3479 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
  end;
  PDtoPolarion3479 = ^TDtoPolarion3479;

  TDtoPolarion3520 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IdPrefix: RawUtf8;
    IsTemplate: boolean;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3520 = ^TDtoPolarion3520;

  TDtoPolarion3531 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
    Template: TDtoPolarion227;
  end;
  PDtoPolarion3531 = ^TDtoPolarion3531;

  TDtoPolarion3517 = packed record
    _Type: TPolarionEnumPolarion9;
    Attributes: TDtoPolarion3520;
    Relationships: TDtoPolarion3531;
  end;
  PDtoPolarion3517 = ^TDtoPolarion3517;
  TDtoPolarion3517DynArray = array of TDtoPolarion3517;

  // from #/components/schemas/testrunsListPostRequest
  TPolarionTestrunsListPostRequest = packed record
    Data: TDtoPolarion3517DynArray;
  end;
  PPolarionTestrunsListPostRequest = ^TPolarionTestrunsListPostRequest;

  TDtoPolarion3506 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IdPrefix: RawUtf8;
    IsTemplate: boolean;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3506 = ^TDtoPolarion3506;

  TDtoPolarion3508 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
    Template: TDtoPolarion227;
  end;
  PDtoPolarion3508 = ^TDtoPolarion3508;

  // from #/components/schemas/testrunsListPostResponse
  TPolarionTestrunsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTestrunsListPostResponse = ^TPolarionTestrunsListPostResponse;

  TDtoPolarion3542 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3542 = ^TDtoPolarion3542;

  // from #/components/schemas/testrunsSingleGetResponse
  TPolarionTestrunsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTestrunsSingleGetResponse = ^TPolarionTestrunsSingleGetResponse;

  TDtoPolarion3546 = packed record
    Created: TDateTime;
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    Id: RawUtf8;
    IdPrefix: RawUtf8;
    IsTemplate: boolean;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3546 = ^TDtoPolarion3546;

  TDtoPolarion3562 = packed record
    Author: TDtoPolarion227;
    Document: TDtoPolarion227;
    Project: TDtoPolarion227;
    ProjectSpan: TDtoPolarion334;
    SummaryDefect: TDtoPolarion227;
    Template: TDtoPolarion227;
  end;
  PDtoPolarion3562 = ^TDtoPolarion3562;

  TDtoPolarion3577 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3577 = ^TDtoPolarion3577;

  TDtoPolarion3605 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    IdPrefix: RawUtf8;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3605 = ^TDtoPolarion3605;

  TDtoPolarion3614 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
  end;
  PDtoPolarion3614 = ^TDtoPolarion3614;

  TDtoPolarion3602 = packed record
    _Type: TPolarionEnumPolarion9;
    Id: RawUtf8;
    Attributes: TDtoPolarion3605;
    Relationships: TDtoPolarion3614;
  end;
  PDtoPolarion3602 = ^TDtoPolarion3602;

  // from #/components/schemas/testrunsSinglePatchRequest
  TPolarionTestrunsSinglePatchRequest = packed record
    Data: TDtoPolarion3602;
  end;
  PPolarionTestrunsSinglePatchRequest = ^TPolarionTestrunsSinglePatchRequest;

  TDtoPolarion3586 = packed record
    FinishedOn: TDateTime;
    GroupId: RawUtf8;
    HomePageContent: TDtoPolarion812;
    IdPrefix: RawUtf8;
    KeepInHistory: boolean;
    Query: RawUtf8;
    SelectTestCasesBy: TPolarionEnumPolarion47;
    Status: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    UseReportFromTemplate: boolean;
  end;
  PDtoPolarion3586 = ^TDtoPolarion3586;

  TDtoPolarion3595 = packed record
    Document: TDtoPolarion227;
    ProjectSpan: TDtoPolarion227;
    SummaryDefect: TDtoPolarion227;
  end;
  PDtoPolarion3595 = ^TDtoPolarion3595;

  // from #/components/schemas/teststep_resultsListGetResponse
  TPolarionTeststepResultsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTeststepResultsListGetResponse = ^TPolarionTeststepResultsListGetResponse;

  TDtoPolarion3622 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3622 = ^TDtoPolarion3622;

  TDtoPolarion3624 = packed record
    TestStep: TDtoPolarion227;
  end;
  PDtoPolarion3624 = ^TDtoPolarion3624;

  TDtoPolarion3642 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3642 = ^TDtoPolarion3642;

  TDtoPolarion3639 = packed record
    _Type: TPolarionEnumPolarion48;
    Id: RawUtf8;
    Attributes: TDtoPolarion3642;
  end;
  PDtoPolarion3639 = ^TDtoPolarion3639;
  TDtoPolarion3639DynArray = array of TDtoPolarion3639;

  // from #/components/schemas/teststep_resultsListPatchRequest
  TPolarionTeststepResultsListPatchRequest = packed record
    Data: TDtoPolarion3639DynArray;
  end;
  PPolarionTeststepResultsListPatchRequest = ^TPolarionTeststepResultsListPatchRequest;

  TDtoPolarion3637 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3637 = ^TDtoPolarion3637;

  TDtoPolarion3652 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3652 = ^TDtoPolarion3652;

  TDtoPolarion3649 = packed record
    _Type: TPolarionEnumPolarion48;
    Attributes: TDtoPolarion3652;
  end;
  PDtoPolarion3649 = ^TDtoPolarion3649;
  TDtoPolarion3649DynArray = array of TDtoPolarion3649;

  // from #/components/schemas/teststep_resultsListPostRequest
  TPolarionTeststepResultsListPostRequest = packed record
    Data: TDtoPolarion3649DynArray;
  end;
  PPolarionTeststepResultsListPostRequest = ^TPolarionTeststepResultsListPostRequest;

  TDtoPolarion3647 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3647 = ^TDtoPolarion3647;

  // from #/components/schemas/teststep_resultsListPostResponse
  TPolarionTeststepResultsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTeststepResultsListPostResponse = ^TPolarionTeststepResultsListPostResponse;

  // from #/components/schemas/teststep_resultsSingleGetResponse
  TPolarionTeststepResultsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTeststepResultsSingleGetResponse = ^TPolarionTeststepResultsSingleGetResponse;

  TDtoPolarion3659 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3659 = ^TDtoPolarion3659;

  TDtoPolarion3664 = packed record
    TestStep: TDtoPolarion227;
  end;
  PDtoPolarion3664 = ^TDtoPolarion3664;

  TDtoPolarion3681 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3681 = ^TDtoPolarion3681;

  TDtoPolarion3678 = packed record
    _Type: TPolarionEnumPolarion48;
    Id: RawUtf8;
    Attributes: TDtoPolarion3681;
  end;
  PDtoPolarion3678 = ^TDtoPolarion3678;

  // from #/components/schemas/teststep_resultsSinglePatchRequest
  TPolarionTeststepResultsSinglePatchRequest = packed record
    Data: TDtoPolarion3678;
  end;
  PPolarionTeststepResultsSinglePatchRequest = ^TPolarionTeststepResultsSinglePatchRequest;

  TDtoPolarion3676 = packed record
    Comment: TDtoPolarion812;
    Result: RawUtf8;
  end;
  PDtoPolarion3676 = ^TDtoPolarion3676;

  TDtoPolarion3684 = packed record
    _Type: TPolarionEnumPolarion34;
    Id: RawUtf8;
  end;
  PDtoPolarion3684 = ^TDtoPolarion3684;
  TDtoPolarion3684DynArray = array of TDtoPolarion3684;

  // from #/components/schemas/teststepresult_attachmentsListDeleteRequest
  TPolarionTeststepresultAttachmentsListDeleteRequest = packed record
    Data: TDtoPolarion3684DynArray;
  end;
  PPolarionTeststepresultAttachmentsListDeleteRequest = ^TPolarionTeststepresultAttachmentsListDeleteRequest;

  // from #/components/schemas/teststepresult_attachmentsListGetResponse
  TPolarionTeststepresultAttachmentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTeststepresultAttachmentsListGetResponse = ^TPolarionTeststepresultAttachmentsListGetResponse;

  TDtoPolarion3687 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3687 = ^TDtoPolarion3687;

  TDtoPolarion3693 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3693 = ^TDtoPolarion3693;

  TDtoPolarion3699 = packed record
    Content: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion3699 = ^TDtoPolarion3699;

  // from #/components/schemas/teststepresult_attachmentsListPostResponse
  TPolarionTeststepresultAttachmentsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTeststepresultAttachmentsListPostResponse = ^TPolarionTeststepresultAttachmentsListPostResponse;

  // from #/components/schemas/teststepresult_attachmentsSingleGetResponse
  TPolarionTeststepresultAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTeststepresultAttachmentsSingleGetResponse = ^TPolarionTeststepresultAttachmentsSingleGetResponse;

  TDtoPolarion3710 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion3710 = ^TDtoPolarion3710;

  TDtoPolarion3716 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion3716 = ^TDtoPolarion3716;

  TDtoPolarion3728 = packed record
    _Type: TPolarionEnumPolarion49;
    Id: RawUtf8;
  end;
  PDtoPolarion3728 = ^TDtoPolarion3728;
  TDtoPolarion3728DynArray = array of TDtoPolarion3728;

  // from #/components/schemas/teststepsListDeleteRequest
  TPolarionTeststepsListDeleteRequest = packed record
    Data: TDtoPolarion3728DynArray;
  end;
  PPolarionTeststepsListDeleteRequest = ^TPolarionTeststepsListDeleteRequest;

  TDtoPolarion3740 = packed record
    Index: RawUtf8;
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3740 = ^TDtoPolarion3740;

  TDtoPolarion3737 = packed record
    _Type: TPolarionEnumPolarion49;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion3740;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion3737 = ^TDtoPolarion3737;
  TDtoPolarion3737DynArray = array of TDtoPolarion3737;

  // from #/components/schemas/teststepsListGetResponse
  TPolarionTeststepsListGetResponse = packed record
    Data: TDtoPolarion3737DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionTeststepsListGetResponse = ^TPolarionTeststepsListGetResponse;

  TDtoPolarion3730 = packed record
    Index: RawUtf8;
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3730 = ^TDtoPolarion3730;

  TDtoPolarion3755 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3755 = ^TDtoPolarion3755;

  TDtoPolarion3752 = packed record
    _Type: TPolarionEnumPolarion49;
    Id: RawUtf8;
    Attributes: TDtoPolarion3755;
  end;
  PDtoPolarion3752 = ^TDtoPolarion3752;
  TDtoPolarion3752DynArray = array of TDtoPolarion3752;

  // from #/components/schemas/teststepsListPatchRequest
  TPolarionTeststepsListPatchRequest = packed record
    Data: TDtoPolarion3752DynArray;
  end;
  PPolarionTeststepsListPatchRequest = ^TPolarionTeststepsListPatchRequest;

  TDtoPolarion3750 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3750 = ^TDtoPolarion3750;

  TDtoPolarion3765 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3765 = ^TDtoPolarion3765;

  TDtoPolarion3762 = packed record
    _Type: TPolarionEnumPolarion49;
    Attributes: TDtoPolarion3765;
  end;
  PDtoPolarion3762 = ^TDtoPolarion3762;
  TDtoPolarion3762DynArray = array of TDtoPolarion3762;

  // from #/components/schemas/teststepsListPostRequest
  TPolarionTeststepsListPostRequest = packed record
    Data: TDtoPolarion3762DynArray;
  end;
  PPolarionTeststepsListPostRequest = ^TPolarionTeststepsListPostRequest;

  TDtoPolarion3760 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3760 = ^TDtoPolarion3760;

  // from #/components/schemas/teststepsListPostResponse
  TPolarionTeststepsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionTeststepsListPostResponse = ^TPolarionTeststepsListPostResponse;

  TDtoPolarion3782 = packed record
    Index: RawUtf8;
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3782 = ^TDtoPolarion3782;

  TDtoPolarion3779 = packed record
    _Type: TPolarionEnumPolarion49;
    Id: RawUtf8;
    Revision: RawUtf8;
    Attributes: TDtoPolarion3782;
    Links: TDtoPolarion993;
    Meta: TDtoPolarion1352;
  end;
  PDtoPolarion3779 = ^TDtoPolarion3779;

  // from #/components/schemas/teststepsSingleGetResponse
  TPolarionTeststepsSingleGetResponse = packed record
    Data: TDtoPolarion3779;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionTeststepsSingleGetResponse = ^TPolarionTeststepsSingleGetResponse;

  TDtoPolarion3772 = packed record
    Index: RawUtf8;
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3772 = ^TDtoPolarion3772;

  TDtoPolarion3798 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3798 = ^TDtoPolarion3798;

  TDtoPolarion3795 = packed record
    _Type: TPolarionEnumPolarion49;
    Id: RawUtf8;
    Attributes: TDtoPolarion3798;
  end;
  PDtoPolarion3795 = ^TDtoPolarion3795;

  // from #/components/schemas/teststepsSinglePatchRequest
  TPolarionTeststepsSinglePatchRequest = packed record
    Data: TDtoPolarion3795;
  end;
  PPolarionTeststepsSinglePatchRequest = ^TPolarionTeststepsSinglePatchRequest;

  TDtoPolarion3793 = packed record
    Keys: TRawUtf8DynArray;
    Values: TDtoPolarion812DynArray;
  end;
  PDtoPolarion3793 = ^TDtoPolarion3793;

  TPolarionUpdateAvatarRequestBody = packed record
    // avatar content
    Content: RawByteString;
  end;
  PPolarionUpdateAvatarRequestBody = ^TPolarionUpdateAvatarRequestBody;

  // from #/components/schemas/usergroupsSingleGetResponse
  TPolarionUsergroupsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionUsergroupsSingleGetResponse = ^TPolarionUsergroupsSingleGetResponse;

  TDtoPolarion3801 = packed record
    Description: TDtoPolarion812;
    Id: RawUtf8;
    LdapSearchFilter: RawUtf8;
    Name: RawUtf8;
    SsoSynchronizationAllowed: boolean;
  end;
  PDtoPolarion3801 = ^TDtoPolarion3801;

  TDtoPolarion3803 = packed record
    GlobalRoles: TDtoPolarion334;
    ProjectRoles: TDtoPolarion334;
    Users: TDtoPolarion334;
  end;
  PDtoPolarion3803 = ^TDtoPolarion3803;

  // from #/components/schemas/usersListGetResponse
  TPolarionUsersListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionUsersListGetResponse = ^TPolarionUsersListGetResponse;

  TDtoPolarion3820 = packed record
    AvatarUrl: RawUtf8;
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Id: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3820 = ^TDtoPolarion3820;

  TDtoPolarion3822 = packed record
    AddOnLicenseSlots: TDtoPolarion334;
    BaseLicenseSlot: TDtoPolarion227;
    GlobalRoles: TDtoPolarion334;
    ProjectRoles: TDtoPolarion334;
    UserGroups: TDtoPolarion334;
  end;
  PDtoPolarion3822 = ^TDtoPolarion3822;

  TDtoPolarion3857 = packed record
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Id: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3857 = ^TDtoPolarion3857;

  TDtoPolarion3866 = packed record
    GlobalRoles: TDtoPolarion227;
    ProjectRoles: TDtoPolarion227;
    UserGroups: TDtoPolarion227;
  end;
  PDtoPolarion3866 = ^TDtoPolarion3866;

  TDtoPolarion3854 = packed record
    _Type: TPolarionEnumPolarion5;
    Attributes: TDtoPolarion3857;
    Relationships: TDtoPolarion3866;
  end;
  PDtoPolarion3854 = ^TDtoPolarion3854;
  TDtoPolarion3854DynArray = array of TDtoPolarion3854;

  // from #/components/schemas/usersListPostRequest
  TPolarionUsersListPostRequest = packed record
    Data: TDtoPolarion3854DynArray;
  end;
  PPolarionUsersListPostRequest = ^TPolarionUsersListPostRequest;

  TDtoPolarion3845 = packed record
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Id: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3845 = ^TDtoPolarion3845;

  TDtoPolarion3847 = packed record
    GlobalRoles: TDtoPolarion227;
    ProjectRoles: TDtoPolarion227;
    UserGroups: TDtoPolarion227;
  end;
  PDtoPolarion3847 = ^TDtoPolarion3847;

  // from #/components/schemas/usersListPostResponse
  TPolarionUsersListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionUsersListPostResponse = ^TPolarionUsersListPostResponse;

  // from #/components/schemas/usersSingleGetResponse
  TPolarionUsersSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionUsersSingleGetResponse = ^TPolarionUsersSingleGetResponse;

  TDtoPolarion3878 = packed record
    AvatarUrl: RawUtf8;
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Id: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3878 = ^TDtoPolarion3878;

  TDtoPolarion3895 = packed record
    AddOnLicenseSlots: TDtoPolarion334;
    BaseLicenseSlot: TDtoPolarion227;
    GlobalRoles: TDtoPolarion334;
    ProjectRoles: TDtoPolarion334;
    UserGroups: TDtoPolarion334;
  end;
  PDtoPolarion3895 = ^TDtoPolarion3895;

  TDtoPolarion3936 = packed record
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3936 = ^TDtoPolarion3936;

  TDtoPolarion3945 = packed record
    GlobalRoles: TDtoPolarion227;
    ProjectRoles: TDtoPolarion227;
    UserGroups: TDtoPolarion227;
  end;
  PDtoPolarion3945 = ^TDtoPolarion3945;

  TDtoPolarion3933 = packed record
    _Type: TPolarionEnumPolarion5;
    Id: RawUtf8;
    Attributes: TDtoPolarion3936;
    Relationships: TDtoPolarion3945;
  end;
  PDtoPolarion3933 = ^TDtoPolarion3933;

  // from #/components/schemas/usersSinglePatchRequest
  TPolarionUsersSinglePatchRequest = packed record
    Data: TDtoPolarion3933;
  end;
  PPolarionUsersSinglePatchRequest = ^TPolarionUsersSinglePatchRequest;

  TDtoPolarion3917 = packed record
    Description: TDtoPolarion812;
    DisabledNotifications: boolean;
    Email: RawUtf8;
    Initials: RawUtf8;
    Name: RawUtf8;
  end;
  PDtoPolarion3917 = ^TDtoPolarion3917;

  TDtoPolarion3926 = packed record
    GlobalRoles: TDtoPolarion227;
    ProjectRoles: TDtoPolarion227;
    UserGroups: TDtoPolarion227;
  end;
  PDtoPolarion3926 = ^TDtoPolarion3926;

  TDtoPolarion3952 = packed record
    Id: RawUtf8;
    Available: boolean;
    ClearedFields: TRawUtf8DynArray;
    IsAddingSignature: boolean;
    IsSignatureRequired: boolean;
    Name: RawUtf8;
    NativeActionId: RawUtf8;
    RequiredFields: TRawUtf8DynArray;
    RequiredRoles: TRawUtf8DynArray;
    TargetStatus: RawUtf8;
    UnavailableReason: RawUtf8;
  end;
  PDtoPolarion3952 = ^TDtoPolarion3952;
  TDtoPolarion3952DynArray = array of TDtoPolarion3952;

  // from #/components/schemas/workflowActionsActionResponseBody
  TPolarionWorkflowActionsActionResponseBody = packed record
    Data: TDtoPolarion3952DynArray;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkflowActionsActionResponseBody = ^TPolarionWorkflowActionsActionResponseBody;

  TDtoPolarion3956 = packed record
    _Type: TPolarionEnumPolarion52;
    Id: RawUtf8;
  end;
  PDtoPolarion3956 = ^TDtoPolarion3956;
  TDtoPolarion3956DynArray = array of TDtoPolarion3956;

  // from #/components/schemas/workitem_approvalsListDeleteRequest
  TPolarionWorkitemApprovalsListDeleteRequest = packed record
    Data: TDtoPolarion3956DynArray;
  end;
  PPolarionWorkitemApprovalsListDeleteRequest = ^TPolarionWorkitemApprovalsListDeleteRequest;

  // from #/components/schemas/workitem_approvalsListGetResponse
  TPolarionWorkitemApprovalsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkitemApprovalsListGetResponse = ^TPolarionWorkitemApprovalsListGetResponse;

  TDtoPolarion3959 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3959 = ^TDtoPolarion3959;

  TDtoPolarion3960 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion3960 = ^TDtoPolarion3960;

  TDtoPolarion3975 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3975 = ^TDtoPolarion3975;

  TDtoPolarion3973 = packed record
    _Type: TPolarionEnumPolarion52;
    Id: RawUtf8;
    Attributes: TDtoPolarion3975;
  end;
  PDtoPolarion3973 = ^TDtoPolarion3973;
  TDtoPolarion3973DynArray = array of TDtoPolarion3973;

  // from #/components/schemas/workitem_approvalsListPatchRequest
  TPolarionWorkitemApprovalsListPatchRequest = packed record
    Data: TDtoPolarion3973DynArray;
  end;
  PPolarionWorkitemApprovalsListPatchRequest = ^TPolarionWorkitemApprovalsListPatchRequest;

  TDtoPolarion3972 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3972 = ^TDtoPolarion3972;

  TDtoPolarion3987 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3987 = ^TDtoPolarion3987;

  TDtoPolarion3991 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion3991 = ^TDtoPolarion3991;

  TDtoPolarion3985 = packed record
    _Type: TPolarionEnumPolarion52;
    Attributes: TDtoPolarion3987;
    Relationships: TDtoPolarion3991;
  end;
  PDtoPolarion3985 = ^TDtoPolarion3985;
  TDtoPolarion3985DynArray = array of TDtoPolarion3985;

  // from #/components/schemas/workitem_approvalsListPostRequest
  TPolarionWorkitemApprovalsListPostRequest = packed record
    Data: TDtoPolarion3985DynArray;
  end;
  PPolarionWorkitemApprovalsListPostRequest = ^TPolarionWorkitemApprovalsListPostRequest;

  TDtoPolarion3978 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3978 = ^TDtoPolarion3978;

  TDtoPolarion3982 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion3982 = ^TDtoPolarion3982;

  // from #/components/schemas/workitem_approvalsListPostResponse
  TPolarionWorkitemApprovalsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionWorkitemApprovalsListPostResponse = ^TPolarionWorkitemApprovalsListPostResponse;

  // from #/components/schemas/workitem_approvalsSingleGetResponse
  TPolarionWorkitemApprovalsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionWorkitemApprovalsSingleGetResponse = ^TPolarionWorkitemApprovalsSingleGetResponse;

  TDtoPolarion3998 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion3998 = ^TDtoPolarion3998;

  TDtoPolarion4002 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion4002 = ^TDtoPolarion4002;

  TDtoPolarion4016 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion4016 = ^TDtoPolarion4016;

  TDtoPolarion4014 = packed record
    _Type: TPolarionEnumPolarion52;
    Id: RawUtf8;
    Attributes: TDtoPolarion4016;
  end;
  PDtoPolarion4014 = ^TDtoPolarion4014;

  // from #/components/schemas/workitem_approvalsSinglePatchRequest
  TPolarionWorkitemApprovalsSinglePatchRequest = packed record
    Data: TDtoPolarion4014;
  end;
  PPolarionWorkitemApprovalsSinglePatchRequest = ^TPolarionWorkitemApprovalsSinglePatchRequest;

  TDtoPolarion4013 = packed record
    Status: TPolarionEnumPolarion53;
  end;
  PDtoPolarion4013 = ^TDtoPolarion4013;

  // from #/components/schemas/workitem_attachmentsListGetResponse
  TPolarionWorkitemAttachmentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkitemAttachmentsListGetResponse = ^TPolarionWorkitemAttachmentsListGetResponse;

  TDtoPolarion4019 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion4019 = ^TDtoPolarion4019;

  TDtoPolarion4025 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion4025 = ^TDtoPolarion4025;

  // from #/components/schemas/workitem_attachmentsListPostResponse
  TPolarionWorkitemAttachmentsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionWorkitemAttachmentsListPostResponse = ^TPolarionWorkitemAttachmentsListPostResponse;

  // from #/components/schemas/workitem_attachmentsSingleGetResponse
  TPolarionWorkitemAttachmentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionWorkitemAttachmentsSingleGetResponse = ^TPolarionWorkitemAttachmentsSingleGetResponse;

  TDtoPolarion4041 = packed record
    FileName: RawUtf8;
    Id: RawUtf8;
    Length: integer;
    Title: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion4041 = ^TDtoPolarion4041;

  TDtoPolarion4047 = packed record
    Author: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion4047 = ^TDtoPolarion4047;

  // from #/components/schemas/workitem_commentsListGetResponse
  TPolarionWorkitemCommentsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkitemCommentsListGetResponse = ^TPolarionWorkitemCommentsListGetResponse;

  TDtoPolarion4061 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion4061 = ^TDtoPolarion4061;

  TDtoPolarion4073 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion4073 = ^TDtoPolarion4073;

  TDtoPolarion4108 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion4108 = ^TDtoPolarion4108;

  TDtoPolarion4115 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion4115 = ^TDtoPolarion4115;

  TDtoPolarion4105 = packed record
    _Type: TPolarionEnumPolarion54;
    Attributes: TDtoPolarion4108;
    Relationships: TDtoPolarion4115;
  end;
  PDtoPolarion4105 = ^TDtoPolarion4105;
  TDtoPolarion4105DynArray = array of TDtoPolarion4105;

  // from #/components/schemas/workitem_commentsListPostRequest
  TPolarionWorkitemCommentsListPostRequest = packed record
    Data: TDtoPolarion4105DynArray;
  end;
  PPolarionWorkitemCommentsListPostRequest = ^TPolarionWorkitemCommentsListPostRequest;

  TDtoPolarion4093 = packed record
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion4093 = ^TDtoPolarion4093;

  TDtoPolarion4100 = packed record
    Author: TDtoPolarion227;
    ParentComment: TDtoPolarion227;
  end;
  PDtoPolarion4100 = ^TDtoPolarion4100;

  // from #/components/schemas/workitem_commentsListPostResponse
  TPolarionWorkitemCommentsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionWorkitemCommentsListPostResponse = ^TPolarionWorkitemCommentsListPostResponse;

  // from #/components/schemas/workitem_commentsSingleGetResponse
  TPolarionWorkitemCommentsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionWorkitemCommentsSingleGetResponse = ^TPolarionWorkitemCommentsSingleGetResponse;

  TDtoPolarion4125 = packed record
    Created: TDateTime;
    Id: RawUtf8;
    Resolved: boolean;
    Text: TDtoPolarion812;
    Title: RawUtf8;
  end;
  PDtoPolarion4125 = ^TDtoPolarion4125;

  TDtoPolarion4137 = packed record
    Author: TDtoPolarion227;
    ChildComments: TDtoPolarion334;
    ParentComment: TDtoPolarion227;
    Project: TDtoPolarion227;
  end;
  PDtoPolarion4137 = ^TDtoPolarion4137;

  // from #/components/schemas/workitem_commentsSinglePatchRequest
  TPolarionWorkitemCommentsSinglePatchRequest = packed record
    Data: TDtoPolarion4014;
  end;
  PPolarionWorkitemCommentsSinglePatchRequest = ^TPolarionWorkitemCommentsSinglePatchRequest;

  TDtoPolarion4155 = packed record
    Resolved: boolean;
  end;
  PDtoPolarion4155 = ^TDtoPolarion4155;

  TDtoPolarion4157 = packed record
    _Type: TPolarionEnumPolarion2;
    Id: RawUtf8;
  end;
  PDtoPolarion4157 = ^TDtoPolarion4157;
  TDtoPolarion4157DynArray = array of TDtoPolarion4157;

  // from #/components/schemas/workitemsListDeleteRequest
  TPolarionWorkitemsListDeleteRequest = packed record
    Data: TDtoPolarion4157DynArray;
  end;
  PPolarionWorkitemsListDeleteRequest = ^TPolarionWorkitemsListDeleteRequest;

  TDtoPolarion4236 = packed record
    First: RawUtf8;
    Last: RawUtf8;
    Next: RawUtf8;
    Portal: RawUtf8;
    Prev: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion4236 = ^TDtoPolarion4236;

  // from #/components/schemas/workitemsListGetResponse
  TPolarionWorkitemsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion4236;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkitemsListGetResponse = ^TPolarionWorkitemsListGetResponse;

  TDtoPolarion4161 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4161 = ^TDtoPolarion4161;
  TDtoPolarion4161DynArray = array of TDtoPolarion4161;

  TDtoPolarion4159 = packed record
    Created: TDateTime;
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4161DynArray;
    Id: RawUtf8;
    InitialEstimate: RawUtf8;
    OutlineNumber: RawUtf8;
    PlannedEnd: TDateTime;
    PlannedStart: TDateTime;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion4159 = ^TDtoPolarion4159;

  TDtoPolarion4173 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4173 = ^TDtoPolarion4173;

  TDtoPolarion4189 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4189 = ^TDtoPolarion4189;

  TDtoPolarion4206 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4206 = ^TDtoPolarion4206;

  TDtoPolarion4162 = packed record
    Approvals: TDtoPolarion334;
    Assignee: TDtoPolarion334;
    Attachments: TDtoPolarion4173;
    Author: TDtoPolarion227;
    BacklinkedWorkItems: TDtoPolarion334;
    Categories: TDtoPolarion334;
    Comments: TDtoPolarion4189;
    ExternallyLinkedWorkItems: TDtoPolarion334;
    LinkedOslcResources: TDtoPolarion334;
    LinkedRevisions: TDtoPolarion334;
    LinkedWorkItems: TDtoPolarion4206;
    Module: TDtoPolarion227;
    PlannedIn: TDtoPolarion334;
    Project: TDtoPolarion227;
    TestSteps: TDtoPolarion334;
    Votes: TDtoPolarion334;
    Watches: TDtoPolarion334;
    WorkRecords: TDtoPolarion334;
  end;
  PDtoPolarion4162 = ^TDtoPolarion4162;

  TDtoPolarion4230 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion4230 = ^TDtoPolarion4230;

  TDtoPolarion4262 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4262 = ^TDtoPolarion4262;
  TDtoPolarion4262DynArray = array of TDtoPolarion4262;

  TDtoPolarion4259 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4262DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion4259 = ^TDtoPolarion4259;

  TDtoPolarion4274 = packed record
    Assignee: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Votes: TDtoPolarion227;
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion4274 = ^TDtoPolarion4274;

  TDtoPolarion4254 = packed record
    _Type: TPolarionEnumPolarion2;
    Id: RawUtf8;
    Attributes: TDtoPolarion4259;
    Relationships: TDtoPolarion4274;
  end;
  PDtoPolarion4254 = ^TDtoPolarion4254;
  TDtoPolarion4254DynArray = array of TDtoPolarion4254;

  // from #/components/schemas/workitemsListPatchRequest
  TPolarionWorkitemsListPatchRequest = packed record
    Data: TDtoPolarion4254DynArray;
  end;
  PPolarionWorkitemsListPatchRequest = ^TPolarionWorkitemsListPatchRequest;

  TDtoPolarion4242 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4242 = ^TDtoPolarion4242;
  TDtoPolarion4242DynArray = array of TDtoPolarion4242;

  TDtoPolarion4239 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4242DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion4239 = ^TDtoPolarion4239;

  TDtoPolarion4243 = packed record
    Assignee: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Votes: TDtoPolarion227;
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion4243 = ^TDtoPolarion4243;

  TDtoPolarion4258 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4258 = ^TDtoPolarion4258;
  TDtoPolarion4258DynArray = array of TDtoPolarion4258;

  TDtoPolarion4309 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4309 = ^TDtoPolarion4309;
  TDtoPolarion4309DynArray = array of TDtoPolarion4309;

  TDtoPolarion4306 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4309DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4306 = ^TDtoPolarion4306;

  TDtoPolarion4321 = packed record
    Assignee: TDtoPolarion227;
    Author: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Module: TDtoPolarion227;
  end;
  PDtoPolarion4321 = ^TDtoPolarion4321;

  TDtoPolarion4301 = packed record
    _Type: TPolarionEnumPolarion2;
    Attributes: TDtoPolarion4306;
    Relationships: TDtoPolarion4321;
  end;
  PDtoPolarion4301 = ^TDtoPolarion4301;
  TDtoPolarion4301DynArray = array of TDtoPolarion4301;

  // from #/components/schemas/workitemsListPostRequest
  TPolarionWorkitemsListPostRequest = packed record
    Data: TDtoPolarion4301DynArray;
  end;
  PPolarionWorkitemsListPostRequest = ^TPolarionWorkitemsListPostRequest;

  TDtoPolarion4289 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4289 = ^TDtoPolarion4289;
  TDtoPolarion4289DynArray = array of TDtoPolarion4289;

  TDtoPolarion4286 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4289DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4286 = ^TDtoPolarion4286;

  TDtoPolarion4290 = packed record
    Assignee: TDtoPolarion227;
    Author: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Module: TDtoPolarion227;
  end;
  PDtoPolarion4290 = ^TDtoPolarion4290;

  TDtoPolarion4305 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4305 = ^TDtoPolarion4305;
  TDtoPolarion4305DynArray = array of TDtoPolarion4305;

  // from #/components/schemas/workitemsListPostResponse
  TPolarionWorkitemsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionWorkitemsListPostResponse = ^TPolarionWorkitemsListPostResponse;

  TDtoPolarion4334 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion4334 = ^TDtoPolarion4334;

  // from #/components/schemas/workitemsSingleGetResponse
  TPolarionWorkitemsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionWorkitemsSingleGetResponse = ^TPolarionWorkitemsSingleGetResponse;

  TDtoPolarion4339 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4339 = ^TDtoPolarion4339;
  TDtoPolarion4339DynArray = array of TDtoPolarion4339;

  TDtoPolarion4343 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4343 = ^TDtoPolarion4343;
  TDtoPolarion4343DynArray = array of TDtoPolarion4343;

  TDtoPolarion4340 = packed record
    Created: TDateTime;
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4343DynArray;
    Id: RawUtf8;
    InitialEstimate: RawUtf8;
    OutlineNumber: RawUtf8;
    PlannedEnd: TDateTime;
    PlannedStart: TDateTime;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
    _Type: RawUtf8;
    Updated: TDateTime;
  end;
  PDtoPolarion4340 = ^TDtoPolarion4340;

  TDtoPolarion4355 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4355 = ^TDtoPolarion4355;

  TDtoPolarion4371 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4371 = ^TDtoPolarion4371;

  TDtoPolarion4388 = packed record
    Data: TDtoPolarion121DynArray;
    Links: TDtoPolarion1292;
    Meta: TDtoPolarion223;
  end;
  PDtoPolarion4388 = ^TDtoPolarion4388;

  TDtoPolarion4411 = packed record
    Approvals: TDtoPolarion334;
    Assignee: TDtoPolarion334;
    Attachments: TDtoPolarion4388;
    Author: TDtoPolarion227;
    BacklinkedWorkItems: TDtoPolarion334;
    Categories: TDtoPolarion334;
    Comments: TDtoPolarion4388;
    ExternallyLinkedWorkItems: TDtoPolarion334;
    LinkedOslcResources: TDtoPolarion334;
    LinkedRevisions: TDtoPolarion334;
    LinkedWorkItems: TDtoPolarion4388;
    Module: TDtoPolarion227;
    PlannedIn: TDtoPolarion334;
    Project: TDtoPolarion227;
    TestSteps: TDtoPolarion334;
    Votes: TDtoPolarion334;
    Watches: TDtoPolarion334;
    WorkRecords: TDtoPolarion334;
  end;
  PDtoPolarion4411 = ^TDtoPolarion4411;

  TDtoPolarion4467 = packed record
    Portal: RawUtf8;
    _Self: RawUtf8;
  end;
  PDtoPolarion4467 = ^TDtoPolarion4467;

  TDtoPolarion4512 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4512 = ^TDtoPolarion4512;
  TDtoPolarion4512DynArray = array of TDtoPolarion4512;

  TDtoPolarion4509 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4512DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion4509 = ^TDtoPolarion4509;

  TDtoPolarion4524 = packed record
    Assignee: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Votes: TDtoPolarion227;
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion4524 = ^TDtoPolarion4524;

  TDtoPolarion4504 = packed record
    _Type: TPolarionEnumPolarion2;
    Id: RawUtf8;
    Attributes: TDtoPolarion4509;
    Relationships: TDtoPolarion4524;
  end;
  PDtoPolarion4504 = ^TDtoPolarion4504;

  // from #/components/schemas/workitemsSinglePatchRequest
  TPolarionWorkitemsSinglePatchRequest = packed record
    Data: TDtoPolarion4504;
  end;
  PPolarionWorkitemsSinglePatchRequest = ^TPolarionWorkitemsSinglePatchRequest;

  TDtoPolarion4477 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4477 = ^TDtoPolarion4477;
  TDtoPolarion4477DynArray = array of TDtoPolarion4477;

  TDtoPolarion4481 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4481 = ^TDtoPolarion4481;
  TDtoPolarion4481DynArray = array of TDtoPolarion4481;

  TDtoPolarion4478 = packed record
    Description: TDtoPolarion812;
    DueDate: TDate;
    Hyperlinks: TDtoPolarion4481DynArray;
    InitialEstimate: RawUtf8;
    Priority: RawUtf8;
    RemainingEstimate: RawUtf8;
    Resolution: RawUtf8;
    ResolvedOn: TDateTime;
    Severity: RawUtf8;
    Status: RawUtf8;
    TimeSpent: RawUtf8;
    Title: RawUtf8;
  end;
  PDtoPolarion4478 = ^TDtoPolarion4478;

  TDtoPolarion4493 = packed record
    Assignee: TDtoPolarion227;
    Categories: TDtoPolarion227;
    LinkedRevisions: TDtoPolarion227;
    Votes: TDtoPolarion227;
    Watches: TDtoPolarion227;
  end;
  PDtoPolarion4493 = ^TDtoPolarion4493;

  TDtoPolarion4508 = packed record
    Role: RawUtf8;
    Title: RawUtf8;
    Uri: RawUtf8;
  end;
  PDtoPolarion4508 = ^TDtoPolarion4508;
  TDtoPolarion4508DynArray = array of TDtoPolarion4508;

  TDtoPolarion4536 = packed record
    _Type: TPolarionEnumPolarion56;
    Id: RawUtf8;
  end;
  PDtoPolarion4536 = ^TDtoPolarion4536;
  TDtoPolarion4536DynArray = array of TDtoPolarion4536;

  // from #/components/schemas/workrecordsListDeleteRequest
  TPolarionWorkrecordsListDeleteRequest = packed record
    Data: TDtoPolarion4536DynArray;
  end;
  PPolarionWorkrecordsListDeleteRequest = ^TPolarionWorkrecordsListDeleteRequest;

  // from #/components/schemas/workrecordsListGetResponse
  TPolarionWorkrecordsListGetResponse = packed record
    Data: TDtoPolarion2673DynArray;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion3045;
    Meta: TDtoPolarion223;
  end;
  PPolarionWorkrecordsListGetResponse = ^TPolarionWorkrecordsListGetResponse;

  TDtoPolarion4538 = packed record
    Comment: RawUtf8;
    Date: TDate;
    Id: RawUtf8;
    TimeSpent: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4538 = ^TDtoPolarion4538;

  TDtoPolarion4539 = packed record
    Project: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion4539 = ^TDtoPolarion4539;

  TDtoPolarion4561 = packed record
    Comment: RawUtf8;
    Date: TDate;
    TimeSpent: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4561 = ^TDtoPolarion4561;

  TDtoPolarion4565 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion4565 = ^TDtoPolarion4565;

  TDtoPolarion4559 = packed record
    _Type: TPolarionEnumPolarion56;
    Attributes: TDtoPolarion4561;
    Relationships: TDtoPolarion4565;
  end;
  PDtoPolarion4559 = ^TDtoPolarion4559;
  TDtoPolarion4559DynArray = array of TDtoPolarion4559;

  // from #/components/schemas/workrecordsListPostRequest
  TPolarionWorkrecordsListPostRequest = packed record
    Data: TDtoPolarion4559DynArray;
  end;
  PPolarionWorkrecordsListPostRequest = ^TPolarionWorkrecordsListPostRequest;

  TDtoPolarion4552 = packed record
    Comment: RawUtf8;
    Date: TDate;
    TimeSpent: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4552 = ^TDtoPolarion4552;

  TDtoPolarion4556 = packed record
    User: TDtoPolarion227;
  end;
  PDtoPolarion4556 = ^TDtoPolarion4556;

  // from #/components/schemas/workrecordsListPostResponse
  TPolarionWorkrecordsListPostResponse = packed record
    Data: TDtoPolarion3242DynArray;
  end;
  PPolarionWorkrecordsListPostResponse = ^TPolarionWorkrecordsListPostResponse;

  // from #/components/schemas/workrecordsSingleGetResponse
  TPolarionWorkrecordsSingleGetResponse = packed record
    Data: TDtoPolarion2673;
    // Related entities might be returned, see <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a>.
    Included: variant;
    Links: TDtoPolarion993;
  end;
  PPolarionWorkrecordsSingleGetResponse = ^TPolarionWorkrecordsSingleGetResponse;

  TDtoPolarion4572 = packed record
    Comment: RawUtf8;
    Date: TDate;
    Id: RawUtf8;
    TimeSpent: RawUtf8;
    _Type: RawUtf8;
  end;
  PDtoPolarion4572 = ^TDtoPolarion4572;

  TDtoPolarion4578 = packed record
    Project: TDtoPolarion227;
    User: TDtoPolarion227;
  end;
  PDtoPolarion4578 = ^TDtoPolarion4578;



const
  // define how enums/sets are actually transmitted as JSON array of string
  _TPolarionEnumPolarion1: array[TPolarionEnumPolarion1] of RawUtf8 = (
    '', 'linkedworkitems');
  _TPolarionEnumPolarion2: array[TPolarionEnumPolarion2] of RawUtf8 = (
    '', 'workitems');
  _TPolarionEnumPolarion3: array[TPolarionEnumPolarion3] of RawUtf8 = (
    '', 'collections');
  _TPolarionEnumPolarion4: array[TPolarionEnumPolarion4] of RawUtf8 = (
    '', 'text/html', 'text/plain');
  _TPolarionEnumPolarion5: array[TPolarionEnumPolarion5] of RawUtf8 = (
    '', 'users');
  _TPolarionEnumPolarion6: array[TPolarionEnumPolarion6] of RawUtf8 = (
    '', 'documents');
  _TPolarionEnumPolarion7: array[TPolarionEnumPolarion7] of RawUtf8 = (
    '', 'projects');
  _TPolarionEnumPolarion8: array[TPolarionEnumPolarion8] of RawUtf8 = (
    '', 'pages');
  _TPolarionEnumPolarion9: array[TPolarionEnumPolarion9] of RawUtf8 = (
    '', 'testruns');
  _TPolarionEnumPolarion10: array[TPolarionEnumPolarion10] of RawUtf8 = (
    '', 'customfields');
  _TPolarionEnumPolarion11: array[TPolarionEnumPolarion11] of RawUtf8 = (
    '', 'document_attachments');
  _TPolarionEnumPolarion12: array[TPolarionEnumPolarion12] of RawUtf8 = (
    '', 'document_comments');
  _TPolarionEnumPolarion13: array[TPolarionEnumPolarion13] of RawUtf8 = (
    '', 'document_parts');
  _TPolarionEnumPolarion14: array[TPolarionEnumPolarion14] of RawUtf8 = (
    '', 'enumerations');
  _TPolarionEnumPolarion15: array[TPolarionEnumPolarion15] of RawUtf8 = (
    '', 'externallylinkedworkitems');
  _TPolarionEnumPolarion16: array[TPolarionEnumPolarion16] of RawUtf8 = (
    '', 'featureselections');
  _TPolarionEnumPolarion17: array[TPolarionEnumPolarion17] of RawUtf8 = (
    '', 'excluded', 'implicitly-included', 'included');
  _TPolarionEnumPolarion18: array[TPolarionEnumPolarion18] of RawUtf8 = (
    '', 'boolean', 'currency', 'date', 'date-time', 'float', 'integer',
    'relationship', 'string', 'structure', 'text', 'text/html', 'time');
  _TPolarionEnumPolarion19: array[TPolarionEnumPolarion19] of RawUtf8 = (
    '', 'boolean', 'currency', 'date', 'date-time', 'float', 'integer', 'string',
    'text', 'text/html', 'time');
  _TPolarionEnumPolarion20: array[TPolarionEnumPolarion20] of RawUtf8 = (
    '', 'globalroles');
  _TPolarionEnumPolarion21: array[TPolarionEnumPolarion21] of RawUtf8 = (
    '', 'icons');
  _TPolarionEnumPolarion22: array[TPolarionEnumPolarion22] of RawUtf8 = (
    '', 'jobs');
  _TPolarionEnumPolarion23: array[TPolarionEnumPolarion23] of RawUtf8 = (
    '', 'CANCELLED', 'FAILED', 'OK', 'UNKNOWN');
  _TPolarionEnumPolarion24: array[TPolarionEnumPolarion24] of RawUtf8 = (
    '', 'license_assignments');
  _TPolarionEnumPolarion25: array[TPolarionEnumPolarion25] of RawUtf8 = (
    '', 'EXPIRING', 'INACTIVE', 'LOGGED_IN');
  _TPolarionEnumPolarion26: array[TPolarionEnumPolarion26] of RawUtf8 = (
    '', 'license_slots');
  _TPolarionEnumPolarion27: array[TPolarionEnumPolarion27] of RawUtf8 = (
    '', 'license');
  _TPolarionEnumPolarion28: array[TPolarionEnumPolarion28] of RawUtf8 = (
    '', 'linkedoslcresources');
  _TPolarionEnumPolarion29: array[TPolarionEnumPolarion29] of RawUtf8 = (
    '', 'metadata');
  _TPolarionEnumPolarion30: array[TPolarionEnumPolarion30] of RawUtf8 = (
    '', 'page_attachments');
  _TPolarionEnumPolarion31: array[TPolarionEnumPolarion31] of RawUtf8 = (
    '', 'page_comments');
  _TPolarionEnumPolarion32: array[TPolarionEnumPolarion32] of RawUtf8 = (
    '', 'testrecord_attachments');
  _TPolarionEnumPolarion33: array[TPolarionEnumPolarion33] of RawUtf8 = (
    '', 'testrun_attachments');
  _TPolarionEnumPolarion34: array[TPolarionEnumPolarion34] of RawUtf8 = (
    '', 'teststepresult_attachments');
  _TPolarionEnumPolarion35: array[TPolarionEnumPolarion35] of RawUtf8 = (
    '', 'workitem_attachments');
  _TPolarionEnumPolarion36: array[TPolarionEnumPolarion36] of RawUtf8 = (
    '', 'plans');
  _TPolarionEnumPolarion37: array[TPolarionEnumPolarion37] of RawUtf8 = (
    '', 'customFieldBased', 'timeBased');
  _TPolarionEnumPolarion38: array[TPolarionEnumPolarion38] of RawUtf8 = (
    '', 'text/plain');
  _TPolarionEnumPolarion39: array[TPolarionEnumPolarion39] of RawUtf8 = (
    '', 'projecttemplates');
  _TPolarionEnumPolarion40: array[TPolarionEnumPolarion40] of RawUtf8 = (
    '', 'categories', 'collections', 'customfields', 'document_attachments',
    'document_comments', 'document_parts', 'documents', 'enumerations',
    'externallylinkedworkitems', 'featureselections', 'globalroles', 'icons', 'jobs',
    'license', 'license_assignments', 'license_slots', 'license_types',
    'linkedoslcresources', 'linkedworkitems', 'metadata', 'page_attachments',
    'page_comments', 'pages', 'plans', 'projectgroups', 'projectroles', 'projects',
    'projecttemplates', 'revisions', 'spaces', 'testparameter_definitions',
    'testparameters', 'testrecord_attachments', 'testrecords', 'testrun_attachments',
    'testrun_comments', 'testruns', 'teststep_results', 'teststepresult_attachments',
    'teststeps', 'usergroups', 'users', 'workitem_approvals', 'workitem_attachments',
    'workitem_comments', 'workitems', 'workrecords');
  _TPolarionEnumPolarion41: array[TPolarionEnumPolarion41] of RawUtf8 = (
    '', 'revisions');
  _TPolarionEnumPolarion42: array[TPolarionEnumPolarion42] of RawUtf8 = (
    '', 'ALM', 'PRO', 'QA', 'REQUIREMENTS', 'REVIEWER', 'XAdvanced', 'XAutomotive',
    'XBase', 'XEnterprise', 'XEssentials', 'XExtended', 'XPremium', 'XPro',
    'XReviewer', 'XStandard');
  _TPolarionEnumPolarion43: array[TPolarionEnumPolarion43] of RawUtf8 = (
    '', 'testparameter_definitions');
  _TPolarionEnumPolarion44: array[TPolarionEnumPolarion44] of RawUtf8 = (
    '', 'testparameters');
  _TPolarionEnumPolarion45: array[TPolarionEnumPolarion45] of RawUtf8 = (
    '', 'testrecords');
  _TPolarionEnumPolarion46: array[TPolarionEnumPolarion46] of RawUtf8 = (
    '', 'testrun_comments');
  _TPolarionEnumPolarion47: array[TPolarionEnumPolarion47] of RawUtf8 = (
    '', 'automatedProcess', 'dynamicLiveDoc', 'dynamicQueryResult',
    'manualSelection', 'staticLiveDoc', 'staticQueryResult');
  _TPolarionEnumPolarion48: array[TPolarionEnumPolarion48] of RawUtf8 = (
    '', 'teststep_results');
  _TPolarionEnumPolarion49: array[TPolarionEnumPolarion49] of RawUtf8 = (
    '', 'teststeps');
  _TPolarionEnumPolarion50: array[TPolarionEnumPolarion50] of RawUtf8 = (
    '', 'usergroups');
  _TPolarionEnumPolarion51: array[TPolarionEnumPolarion51] of RawUtf8 = (
    '', 'projectroles');
  _TPolarionEnumPolarion52: array[TPolarionEnumPolarion52] of RawUtf8 = (
    '', 'workitem_approvals');
  _TPolarionEnumPolarion53: array[TPolarionEnumPolarion53] of RawUtf8 = (
    '', 'approved', 'disapproved', 'waiting');
  _TPolarionEnumPolarion54: array[TPolarionEnumPolarion54] of RawUtf8 = (
    '', 'workitem_comments');
  _TPolarionEnumPolarion55: array[TPolarionEnumPolarion55] of RawUtf8 = (
    '', 'categories');
  _TPolarionEnumPolarion56: array[TPolarionEnumPolarion56] of RawUtf8 = (
    '', 'workrecords');


implementation

{ ************ Custom RTTI/JSON initialization }

const
  // exact definition of the DTOs expected JSON serialization
  _TDtoPolarion2 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion5 = 'id:RawUtf8 type:TPolarionEnumPolarion2';
  _TDtoPolarion4 = 'data:TDtoPolarion5';
  _TDtoPolarion3 = 'sourceWorkItem:TDtoPolarion4';
  _TDtoPolarion1 = 'type:TPolarionEnumPolarion1 attributes:TDtoPolarion2 ' +
    'relationships:TDtoPolarion3';
  _TPolarionBacklinkedworkitemsListPostRequest = 'data:array of TDtoPolarion1';
  _TPolarionBranchDocumentRequestBody = 'copyWorkflowStatusAndSignatures:boolean ' +
    'query:RawUtf8 targetDocumentName:RawUtf8 targetProjectId:RawUtf8 targetSpaceId:RawUtf8';
  _TDtoPolarion6 = 'copyWorkflowStatusAndSignatures:boolean initializedFields:TRawUtf8DynArray ' +
    'overwriteWorkItems:boolean query:RawUtf8 sourceDocument:RawUtf8 sourceRevision:RawUtf8 ' +
    'targetDocumentName:RawUtf8 targetDocumentTitle:RawUtf8 targetProjectId:RawUtf8 ' +
    'targetSpaceId:RawUtf8 updateTitleHeading:boolean';
  _TPolarionBranchDocumentsRequestBody = 'documentConfigurations:array of TDtoPolarion6';
  _TDtoPolarion7 = 'type:TPolarionEnumPolarion3 id:RawUtf8';
  _TPolarionCollectionsListDeleteRequest = 'data:array of TDtoPolarion7';
  _TDtoPolarion10 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion9 = 'closedOn:TDateTime created:TDateTime description:TDtoPolarion10 ' +
    'id:RawUtf8 name:RawUtf8 updated:TDateTime';
  _TDtoPolarion16 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion5';
  _TDtoPolarion14 = 'data:TDtoPolarion16';
  _TDtoPolarion19 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion6';
  _TDtoPolarion20 = 'totalCount:integer';
  _TDtoPolarion17 = 'data:array of TDtoPolarion19 meta:TDtoPolarion20';
  _TDtoPolarion28 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion30 = 'totalCount:integer';
  _TDtoPolarion26 = 'data:array of TDtoPolarion28 meta:TDtoPolarion30';
  _TDtoPolarion36 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion7';
  _TDtoPolarion34 = 'data:TDtoPolarion36';
  _TDtoPolarion42 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion40 = 'data:TDtoPolarion42';
  _TDtoPolarion50 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion52 = 'totalCount:integer';
  _TDtoPolarion48 = 'data:array of TDtoPolarion50 meta:TDtoPolarion52';
  _TDtoPolarion60 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion62 = 'totalCount:integer';
  _TDtoPolarion58 = 'data:array of TDtoPolarion60 meta:TDtoPolarion62';
  _TDtoPolarion70 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion72 = 'totalCount:integer';
  _TDtoPolarion68 = 'data:array of TDtoPolarion70 meta:TDtoPolarion72';
  _TDtoPolarion11 = 'author:TDtoPolarion14 documents:TDtoPolarion17 downstreamCollections:TDtoPolarion26 ' +
    'project:TDtoPolarion34 reusedFrom:TDtoPolarion40 richPages:TDtoPolarion48 ' +
    'testRuns:TDtoPolarion58 upstreamCollections:TDtoPolarion68';
  _TDtoPolarion73 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion78 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion76 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion78';
  _TDtoPolarion75 = 'detail:RawUtf8 source:TDtoPolarion76 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion74 = 'errors:array of TDtoPolarion75';
  _TDtoPolarion8 = 'type:TPolarionEnumPolarion3 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion9 relationships:TDtoPolarion11 links:TDtoPolarion73 ' +
    'meta:TDtoPolarion74';
  _TDtoPolarion79 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 portal:RawUtf8 ' +
    'prev:RawUtf8 self:RawUtf8';
  _TDtoPolarion81 = 'totalCount:integer';
  _TPolarionCollectionsListGetResponse = 'data:array of TDtoPolarion8 included:variant ' +
    'links:TDtoPolarion79 meta:TDtoPolarion81';
  _TDtoPolarion13 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion5';
  _TDtoPolarion23 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion25 = 'totalCount:integer';
  _TDtoPolarion33 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion7';
  _TDtoPolarion39 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion45 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion47 = 'totalCount:integer';
  _TDtoPolarion55 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion57 = 'totalCount:integer';
  _TDtoPolarion65 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion67 = 'totalCount:integer';
  _TDtoPolarion117 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion115 = 'description:TDtoPolarion117 id:RawUtf8 name:RawUtf8';
  _TDtoPolarion121 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion6';
  _TDtoPolarion143 = 'data:array of TDtoPolarion121';
  _TDtoPolarion150 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion148 = 'data:array of TDtoPolarion150';
  _TDtoPolarion156 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion154 = 'data:array of TDtoPolarion156';
  _TDtoPolarion159 = 'data:array of TDtoPolarion121';
  _TDtoPolarion140 = 'documents:TDtoPolarion143 richPages:TDtoPolarion148 ' +
    'testRuns:TDtoPolarion154 upstreamCollections:TDtoPolarion159';
  _TDtoPolarion111 = 'type:TPolarionEnumPolarion3 attributes:TDtoPolarion115 ' +
    'relationships:TDtoPolarion140';
  _TPolarionCollectionsListPostRequest = 'data:array of TDtoPolarion111';
  _TDtoPolarion85 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion83 = 'description:TDtoPolarion85 id:RawUtf8 name:RawUtf8';
  _TDtoPolarion92 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion6';
  _TDtoPolarion90 = 'data:array of TDtoPolarion92';
  _TDtoPolarion98 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion96 = 'data:array of TDtoPolarion98';
  _TDtoPolarion104 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion102 = 'data:array of TDtoPolarion104';
  _TDtoPolarion110 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion108 = 'data:array of TDtoPolarion110';
  _TDtoPolarion86 = 'documents:TDtoPolarion90 richPages:TDtoPolarion96 testRuns:TDtoPolarion102 ' +
    'upstreamCollections:TDtoPolarion108';
  _TDtoPolarion89 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion6';
  _TDtoPolarion95 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion101 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion107 = 'id:RawUtf8 revision:RawUtf8 type:TPolarionEnumPolarion3';
  _TDtoPolarion114 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion122 = 'data:array of TDtoPolarion121';
  _TDtoPolarion126 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion129 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion127 = 'data:array of TDtoPolarion129';
  _TDtoPolarion132 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion135 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion133 = 'data:array of TDtoPolarion135';
  _TDtoPolarion138 = 'data:array of TDtoPolarion121';
  _TDtoPolarion147 = 'id:RawUtf8 type:TPolarionEnumPolarion8';
  _TDtoPolarion153 = 'id:RawUtf8 type:TPolarionEnumPolarion9';
  _TDtoPolarion163 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion161 = 'type:TPolarionEnumPolarion3 id:RawUtf8 links:TDtoPolarion163';
  _TPolarionCollectionsListPostResponse = 'data:array of TDtoPolarion161';
  _TDtoPolarion299 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion297 = 'closedOn:TDateTime created:TDateTime description:TDtoPolarion299 ' +
    'id:RawUtf8 name:RawUtf8 updated:TDateTime';
  _TDtoPolarion227 = 'data:TDtoPolarion121';
  _TDtoPolarion223 = 'totalCount:integer';
  _TDtoPolarion334 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion337 = 'author:TDtoPolarion227 documents:TDtoPolarion334 downstreamCollections:TDtoPolarion334 ' +
    'project:TDtoPolarion227 reusedFrom:TDtoPolarion227 richPages:TDtoPolarion334 ' +
    'testRuns:TDtoPolarion334 upstreamCollections:TDtoPolarion334';
  _TDtoPolarion360 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion287 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion381 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion378 = 'detail:RawUtf8 source:TDtoPolarion381 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion372 = 'errors:array of TDtoPolarion378';
  _TDtoPolarion293 = 'type:TPolarionEnumPolarion3 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion297 relationships:TDtoPolarion337 links:TDtoPolarion360 ' +
    'meta:TDtoPolarion372';
  _TDtoPolarion383 = 'self:RawUtf8';
  _TPolarionCollectionsSingleGetResponse = 'data:TDtoPolarion293 included:variant ' +
    'links:TDtoPolarion383';
  _TDtoPolarion167 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion170 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion168 = 'closedOn:TDateTime created:TDateTime description:TDtoPolarion170 ' +
    'id:RawUtf8 name:RawUtf8 updated:TDateTime';
  _TDtoPolarion174 = 'data:TDtoPolarion121';
  _TDtoPolarion179 = 'totalCount:integer';
  _TDtoPolarion183 = 'totalCount:integer';
  _TDtoPolarion180 = 'data:array of TDtoPolarion121 meta:TDtoPolarion183';
  _TDtoPolarion187 = 'totalCount:integer';
  _TDtoPolarion191 = 'totalCount:integer';
  _TDtoPolarion188 = 'data:array of TDtoPolarion121 meta:TDtoPolarion191';
  _TDtoPolarion194 = 'data:TDtoPolarion121';
  _TDtoPolarion198 = 'data:TDtoPolarion121';
  _TDtoPolarion203 = 'totalCount:integer';
  _TDtoPolarion207 = 'totalCount:integer';
  _TDtoPolarion204 = 'data:array of TDtoPolarion121 meta:TDtoPolarion207';
  _TDtoPolarion211 = 'totalCount:integer';
  _TDtoPolarion215 = 'totalCount:integer';
  _TDtoPolarion212 = 'data:array of TDtoPolarion121 meta:TDtoPolarion215';
  _TDtoPolarion219 = 'totalCount:integer';
  _TDtoPolarion220 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion232 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion238 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion248 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion254 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion260 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion224 = 'author:TDtoPolarion227 documents:TDtoPolarion232 downstreamCollections:TDtoPolarion238 ' +
    'project:TDtoPolarion227 reusedFrom:TDtoPolarion227 richPages:TDtoPolarion248 ' +
    'testRuns:TDtoPolarion254 upstreamCollections:TDtoPolarion260';
  _TDtoPolarion264 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion269 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion272 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion270 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion272';
  _TDtoPolarion279 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion277 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion279';
  _TDtoPolarion273 = 'detail:RawUtf8 source:TDtoPolarion277 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion276 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion291 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion288 = 'detail:RawUtf8 source:TDtoPolarion291 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion280 = 'errors:array of TDtoPolarion288';
  _TDtoPolarion284 = 'id:RawUtf8 type:RawUtf8';
  _TDtoPolarion285 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion296 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion306 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion312 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion322 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion328 = 'data:array of TDtoPolarion121 meta:TDtoPolarion223';
  _TDtoPolarion365 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion370 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion367 = 'detail:RawUtf8 source:TDtoPolarion370 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion376 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion387 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion385 = 'description:TDtoPolarion387 name:RawUtf8';
  _TDtoPolarion397 = 'documents:TDtoPolarion227 richPages:TDtoPolarion227 ' +
    'testRuns:TDtoPolarion227 upstreamCollections:TDtoPolarion227';
  _TDtoPolarion384 = 'type:TPolarionEnumPolarion3 id:RawUtf8 attributes:TDtoPolarion385 ' +
    'relationships:TDtoPolarion397';
  _TPolarionCollectionsSinglePatchRequest = 'data:TDtoPolarion384';
  _TDtoPolarion409 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion407 = 'closedOn:TDateTime created:TDateTime description:TDtoPolarion409 ' +
    'name:RawUtf8 updated:TDateTime';
  _TDtoPolarion427 = 'author:TDtoPolarion227 documents:TDtoPolarion227 downstreamCollections:TDtoPolarion227 ' +
    'project:TDtoPolarion227 reusedFrom:TDtoPolarion227 richPages:TDtoPolarion227 ' +
    'testRuns:TDtoPolarion227 upstreamCollections:TDtoPolarion227';
  _TDtoPolarion445 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion406 = 'type:TPolarionEnumPolarion3 id:RawUtf8 attributes:TDtoPolarion407 ' +
    'relationships:TDtoPolarion427 links:TDtoPolarion445';
  _TPolarionCollectionsSinglePostResponse = 'data:TDtoPolarion406';
  _TPolarionCopyDocumentRequestBody = 'linkOriginalItemsWithRole:RawUtf8 ' +
    'removeOutgoingLinks:boolean targetDocumentName:RawUtf8 targetProjectId:RawUtf8 ' +
    'targetSpaceId:RawUtf8';
  _TPolarionCreateProjectRequestBody = 'location:RawUtf8 params:variant projectId:RawUtf8 ' +
    'templateId:RawUtf8 trackerPrefix:RawUtf8';
  _TDtoPolarion449 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion450 = 'kind:RawUtf8';
  _TDtoPolarion448 = 'defaultValue:RawUtf8 dependsOn:RawUtf8 description:RawUtf8 ' +
    'id:RawUtf8 name:RawUtf8 parameters:array of TDtoPolarion449 required:boolean ' +
    'type:TDtoPolarion450';
  _TDtoPolarion447 = 'fields:array of TDtoPolarion448 resourceType:RawUtf8 ' +
    'targetType:RawUtf8';
  _TDtoPolarion446 = 'type:TPolarionEnumPolarion10 attributes:TDtoPolarion447';
  _TPolarionCustomfieldsListPostRequest = 'data:array of TDtoPolarion446';
  _TDtoPolarion456 = 'self:RawUtf8';
  _TDtoPolarion454 = 'type:TPolarionEnumPolarion10 id:RawUtf8 links:TDtoPolarion456';
  _TPolarionCustomfieldsListPostResponse = 'data:array of TDtoPolarion454';
  _TDtoPolarion453 = 'self:RawUtf8';
  _TDtoPolarion477 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion479 = 'kind:RawUtf8';
  _TDtoPolarion475 = 'defaultValue:RawUtf8 dependsOn:RawUtf8 description:RawUtf8 ' +
    'id:RawUtf8 name:RawUtf8 parameters:array of TDtoPolarion477 required:boolean ' +
    'type:TDtoPolarion479';
  _TDtoPolarion469 = 'fields:array of TDtoPolarion475 resourceType:RawUtf8 ' +
    'targetType:RawUtf8';
  _TDtoPolarion481 = 'self:RawUtf8';
  _TDtoPolarion502 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion499 = 'detail:RawUtf8 source:TDtoPolarion502 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion493 = 'errors:array of TDtoPolarion499';
  _TDtoPolarion457 = 'type:TPolarionEnumPolarion10 id:RawUtf8 attributes:TDtoPolarion469 ' +
    'links:TDtoPolarion481 meta:TDtoPolarion493';
  _TDtoPolarion505 = 'self:RawUtf8';
  _TPolarionCustomfieldsSingleGetResponse = 'data:TDtoPolarion457 included:variant ' +
    'links:TDtoPolarion505';
  _TDtoPolarion461 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion463 = 'kind:RawUtf8';
  _TDtoPolarion466 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion468 = 'kind:RawUtf8';
  _TDtoPolarion464 = 'defaultValue:RawUtf8 dependsOn:RawUtf8 description:RawUtf8 ' +
    'id:RawUtf8 name:RawUtf8 parameters:array of TDtoPolarion466 required:boolean ' +
    'type:TDtoPolarion468';
  _TDtoPolarion472 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion474 = 'kind:RawUtf8';
  _TDtoPolarion486 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion491 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion488 = 'detail:RawUtf8 source:TDtoPolarion491 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion497 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion515 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion517 = 'kind:RawUtf8';
  _TDtoPolarion513 = 'defaultValue:RawUtf8 dependsOn:RawUtf8 description:RawUtf8 ' +
    'id:RawUtf8 name:RawUtf8 parameters:array of TDtoPolarion515 required:boolean ' +
    'type:TDtoPolarion517';
  _TDtoPolarion507 = 'fields:array of TDtoPolarion513';
  _TDtoPolarion506 = 'type:TPolarionEnumPolarion10 id:RawUtf8 attributes:TDtoPolarion507';
  _TPolarionCustomfieldsSinglePatchRequest = 'data:TDtoPolarion506';
  _TDtoPolarion510 = 'key:RawUtf8 name:RawUtf8 title:RawUtf8';
  _TDtoPolarion512 = 'kind:RawUtf8';
  _TDtoPolarion550 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion556 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion562 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion578 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion580 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion574 = 'errors:array of TDtoPolarion580';
  _TDtoPolarion548 = 'type:TPolarionEnumPolarion11 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion550 relationships:TDtoPolarion556 links:TDtoPolarion562 ' +
    'meta:TDtoPolarion574';
  _TDtoPolarion583 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionDocumentAttachmentsListGetResponse = 'data:array of TDtoPolarion548 ' +
    'included:variant links:TDtoPolarion583 meta:TDtoPolarion223';
  _TDtoPolarion519 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion520 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion525 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion530 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion535 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion532 = 'detail:RawUtf8 source:TDtoPolarion535 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion546 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion543 = 'detail:RawUtf8 source:TDtoPolarion546 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion537 = 'errors:array of TDtoPolarion543';
  _TDtoPolarion541 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion567 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion572 = 'parameter:RawUtf8 pointer:RawUtf8 resource:TDtoPolarion287';
  _TDtoPolarion569 = 'detail:RawUtf8 source:TDtoPolarion572 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion586 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion585 = 'type:TPolarionEnumPolarion11 attributes:TDtoPolarion586 ' +
    'lid:RawUtf8';
  _TPolarionDocumentAttachmentsListPostRequest = 'data:array of TDtoPolarion585';
  _TDtoPolarion592 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion590 = 'type:TPolarionEnumPolarion11 id:RawUtf8 links:TDtoPolarion592';
  _TPolarionDocumentAttachmentsListPostResponse = 'data:array of TDtoPolarion590';
  _TDtoPolarion589 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion624 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion630 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion636 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion648 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion644 = 'errors:array of TDtoPolarion648';
  _TDtoPolarion622 = 'type:TPolarionEnumPolarion11 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion624 relationships:TDtoPolarion630 links:TDtoPolarion636 ' +
    'meta:TDtoPolarion644';
  _TDtoPolarion652 = 'self:RawUtf8';
  _TPolarionDocumentAttachmentsSingleGetResponse = 'data:TDtoPolarion622 ' +
    'included:variant links:TDtoPolarion652';
  _TDtoPolarion595 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion601 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion607 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion612 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion619 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion615 = 'errors:array of TDtoPolarion619';
  _TDtoPolarion641 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion657 = 'title:RawUtf8';
  _TDtoPolarion655 = 'type:TPolarionEnumPolarion11 id:RawUtf8 attributes:TDtoPolarion657';
  _TPolarionDocumentAttachmentsSinglePatchRequest = 'data:TDtoPolarion655';
  _TDtoPolarion654 = 'title:RawUtf8';
  _TDtoPolarion694 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion692 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion694';
  _TDtoPolarion705 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion716 = 'self:RawUtf8';
  _TDtoPolarion728 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion724 = 'errors:array of TDtoPolarion728';
  _TDtoPolarion688 = 'type:TPolarionEnumPolarion12 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion692 relationships:TDtoPolarion705 links:TDtoPolarion716 ' +
    'meta:TDtoPolarion724';
  _TDtoPolarion732 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionDocumentCommentsListGetResponse = 'data:array of TDtoPolarion688 ' +
    'included:variant links:TDtoPolarion732 meta:TDtoPolarion223';
  _TDtoPolarion661 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion659 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion661';
  _TDtoPolarion662 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion673 = 'self:RawUtf8';
  _TDtoPolarion678 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion685 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion681 = 'errors:array of TDtoPolarion685';
  _TDtoPolarion691 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion721 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion749 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion747 = 'resolved:boolean text:TDtoPolarion749';
  _TDtoPolarion755 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion743 = 'type:TPolarionEnumPolarion12 attributes:TDtoPolarion747 ' +
    'relationships:TDtoPolarion755';
  _TPolarionDocumentCommentsListPostRequest = 'data:array of TDtoPolarion743';
  _TDtoPolarion737 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion735 = 'resolved:boolean text:TDtoPolarion737';
  _TDtoPolarion738 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion746 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion765 = 'self:RawUtf8';
  _TDtoPolarion763 = 'type:TPolarionEnumPolarion12 id:RawUtf8 links:TDtoPolarion765';
  _TPolarionDocumentCommentsListPostResponse = 'data:array of TDtoPolarion763';
  _TDtoPolarion762 = 'self:RawUtf8';
  _TDtoPolarion812 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion810 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion823 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion834 = 'self:RawUtf8';
  _TDtoPolarion799 = 'detail:RawUtf8 source:TDtoPolarion578 status:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion839 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion806 = 'type:TPolarionEnumPolarion12 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion810 relationships:TDtoPolarion823 links:TDtoPolarion834 ' +
    'meta:TDtoPolarion839';
  _TDtoPolarion844 = 'self:RawUtf8';
  _TPolarionDocumentCommentsSingleGetResponse = 'data:TDtoPolarion806 included:variant ' +
    'links:TDtoPolarion844';
  _TDtoPolarion769 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion772 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion770 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion772';
  _TDtoPolarion783 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion794 = 'self:RawUtf8';
  _TDtoPolarion802 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion809 = 'type:TPolarionEnumPolarion4 value:RawUtf8';
  _TDtoPolarion849 = 'resolved:boolean';
  _TDtoPolarion847 = 'type:TPolarionEnumPolarion12 id:RawUtf8 attributes:TDtoPolarion849';
  _TPolarionDocumentCommentsSinglePatchRequest = 'data:TDtoPolarion847';
  _TDtoPolarion846 = 'resolved:boolean';
  _TDtoPolarion871 = 'content:RawUtf8 external:boolean id:RawUtf8 layout:integer ' +
    'level:integer type:RawUtf8';
  _TDtoPolarion879 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion887 = 'self:RawUtf8';
  _TDtoPolarion892 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion869 = 'type:TPolarionEnumPolarion13 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion871 relationships:TDtoPolarion879 links:TDtoPolarion887 ' +
    'meta:TDtoPolarion892';
  _TDtoPolarion897 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionDocumentPartsListGetResponse = 'data:array of TDtoPolarion869 ' +
    'included:variant links:TDtoPolarion897 meta:TDtoPolarion223';
  _TDtoPolarion851 = 'content:RawUtf8 external:boolean id:RawUtf8 layout:integer ' +
    'level:integer type:RawUtf8';
  _TDtoPolarion852 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion860 = 'self:RawUtf8';
  _TDtoPolarion865 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion917 = 'layout:integer level:integer type:RawUtf8';
  _TDtoPolarion925 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion915 = 'type:TPolarionEnumPolarion13 attributes:TDtoPolarion917 ' +
    'relationships:TDtoPolarion925';
  _TPolarionDocumentPartsListPostRequest = 'data:array of TDtoPolarion915';
  _TDtoPolarion900 = 'layout:integer level:integer type:RawUtf8';
  _TDtoPolarion908 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion937 = 'self:RawUtf8';
  _TDtoPolarion935 = 'type:TPolarionEnumPolarion13 id:RawUtf8 links:TDtoPolarion937';
  _TPolarionDocumentPartsListPostResponse = 'data:array of TDtoPolarion935';
  _TDtoPolarion934 = 'self:RawUtf8';
  _TDtoPolarion967 = 'content:RawUtf8 external:boolean id:RawUtf8 layout:integer ' +
    'level:integer type:RawUtf8';
  _TDtoPolarion975 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion983 = 'self:RawUtf8';
  _TDtoPolarion988 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion965 = 'type:TPolarionEnumPolarion13 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion967 relationships:TDtoPolarion975 links:TDtoPolarion983 ' +
    'meta:TDtoPolarion988';
  _TDtoPolarion993 = 'self:RawUtf8';
  _TPolarionDocumentPartsSingleGetResponse = 'data:TDtoPolarion965 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion940 = 'content:RawUtf8 external:boolean id:RawUtf8 layout:integer ' +
    'level:integer type:RawUtf8';
  _TDtoPolarion948 = 'nextPart:TDtoPolarion227 previousPart:TDtoPolarion227 ' +
    'workItem:TDtoPolarion227';
  _TDtoPolarion956 = 'self:RawUtf8';
  _TDtoPolarion961 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion1050 = 'prefix:RawUtf8';
  _TDtoPolarion1056 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1054 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1056 ' +
    'type:RawUtf8';
  _TDtoPolarion1047 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion1050 renderingLayouts:array of TDtoPolarion1054 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime ' +
    'usesOutlineNumbering:boolean';
  _TDtoPolarion1099 = 'related:RawUtf8';
  _TDtoPolarion1096 = 'data:array of TDtoPolarion121 links:TDtoPolarion1099 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1113 = 'related:RawUtf8';
  _TDtoPolarion1110 = 'data:array of TDtoPolarion121 links:TDtoPolarion1113 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1090 = 'attachments:TDtoPolarion1096 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1110 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1128 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion1036 = 'type:TPolarionEnumPolarion6 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1047 relationships:TDtoPolarion1090 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1128';
  _TDtoPolarion1133 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionDocumentsListGetResponse = 'data:array of TDtoPolarion1036 included:variant ' +
    'links:TDtoPolarion1133 meta:TDtoPolarion223';
  _TDtoPolarion997 = 'prefix:RawUtf8';
  _TDtoPolarion999 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion998 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion999 ' +
    'type:RawUtf8';
  _TDtoPolarion995 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion997 renderingLayouts:array of TDtoPolarion998 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime ' +
    'usesOutlineNumbering:boolean';
  _TDtoPolarion1003 = 'related:RawUtf8';
  _TDtoPolarion1001 = 'data:array of TDtoPolarion121 links:TDtoPolarion1003 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1017 = 'related:RawUtf8';
  _TDtoPolarion1014 = 'data:array of TDtoPolarion121 links:TDtoPolarion1017 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1000 = 'attachments:TDtoPolarion1001 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1014 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1012 = 'related:RawUtf8';
  _TDtoPolarion1032 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion1040 = 'prefix:RawUtf8';
  _TDtoPolarion1043 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1046 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1044 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1046 ' +
    'type:RawUtf8';
  _TDtoPolarion1053 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1061 = 'related:RawUtf8';
  _TDtoPolarion1066 = 'related:RawUtf8';
  _TDtoPolarion1063 = 'data:array of TDtoPolarion121 links:TDtoPolarion1066 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1075 = 'related:RawUtf8';
  _TDtoPolarion1080 = 'related:RawUtf8';
  _TDtoPolarion1077 = 'data:array of TDtoPolarion121 links:TDtoPolarion1080 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1094 = 'related:RawUtf8';
  _TDtoPolarion1108 = 'related:RawUtf8';
  _TDtoPolarion1160 = 'prefix:RawUtf8';
  _TDtoPolarion1166 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1164 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1166 ' +
    'type:RawUtf8';
  _TDtoPolarion1157 = 'autoSuspect:boolean homePageContent:TDtoPolarion812 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion1160 renderingLayouts:array of TDtoPolarion1164 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 usesOutlineNumbering:boolean';
  _TDtoPolarion1146 = 'type:TPolarionEnumPolarion6 attributes:TDtoPolarion1157';
  _TPolarionDocumentsListPostRequest = 'data:array of TDtoPolarion1146';
  _TDtoPolarion1139 = 'prefix:RawUtf8';
  _TDtoPolarion1145 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1143 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1145 ' +
    'type:RawUtf8';
  _TDtoPolarion1136 = 'autoSuspect:boolean homePageContent:TDtoPolarion812 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion1139 renderingLayouts:array of TDtoPolarion1143 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 usesOutlineNumbering:boolean';
  _TDtoPolarion1142 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1150 = 'prefix:RawUtf8';
  _TDtoPolarion1153 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1156 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1154 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1156 ' +
    'type:RawUtf8';
  _TDtoPolarion1163 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1169 = 'type:TPolarionEnumPolarion6 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionDocumentsListPostResponse = 'data:array of TDtoPolarion1169';
  _TDtoPolarion1281 = 'prefix:RawUtf8';
  _TDtoPolarion1287 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1285 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1287 ' +
    'type:RawUtf8';
  _TDtoPolarion1278 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion1281 renderingLayouts:array of TDtoPolarion1285 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime ' +
    'usesOutlineNumbering:boolean';
  _TDtoPolarion1292 = 'related:RawUtf8';
  _TDtoPolarion1323 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1335 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1318 = 'attachments:TDtoPolarion1323 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1335 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1352 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion1267 = 'type:TPolarionEnumPolarion6 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1278 relationships:TDtoPolarion1318 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TPolarionDocumentsSingleGetResponse = 'data:TDtoPolarion1267 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1175 = 'prefix:RawUtf8';
  _TDtoPolarion1178 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1181 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1179 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1181 ' +
    'type:RawUtf8';
  _TDtoPolarion1185 = 'prefix:RawUtf8';
  _TDtoPolarion1191 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1189 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1191 ' +
    'type:RawUtf8';
  _TDtoPolarion1182 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'moduleName:RawUtf8 outlineNumbering:TDtoPolarion1185 renderingLayouts:array of TDtoPolarion1189 ' +
    'status:RawUtf8 structureLinkRole:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime ' +
    'usesOutlineNumbering:boolean';
  _TDtoPolarion1188 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1196 = 'related:RawUtf8';
  _TDtoPolarion1201 = 'related:RawUtf8';
  _TDtoPolarion1198 = 'data:array of TDtoPolarion121 links:TDtoPolarion1201 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1210 = 'related:RawUtf8';
  _TDtoPolarion1215 = 'related:RawUtf8';
  _TDtoPolarion1212 = 'data:array of TDtoPolarion121 links:TDtoPolarion1215 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1234 = 'related:RawUtf8';
  _TDtoPolarion1231 = 'data:array of TDtoPolarion121 links:TDtoPolarion1234 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1248 = 'related:RawUtf8';
  _TDtoPolarion1245 = 'data:array of TDtoPolarion121 links:TDtoPolarion1248 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1225 = 'attachments:TDtoPolarion1231 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1245 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1229 = 'related:RawUtf8';
  _TDtoPolarion1243 = 'related:RawUtf8';
  _TDtoPolarion1263 = 'errors:array of TDtoPolarion799';
  _TDtoPolarion1271 = 'prefix:RawUtf8';
  _TDtoPolarion1274 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1277 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1275 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1277 ' +
    'type:RawUtf8';
  _TDtoPolarion1284 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1294 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1306 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion1379 = 'prefix:RawUtf8';
  _TDtoPolarion1364 = 'key:RawUtf8 value:RawUtf8';
  _TDtoPolarion1382 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1376 = 'autoSuspect:boolean homePageContent:TDtoPolarion812 ' +
    'outlineNumbering:TDtoPolarion1379 renderingLayouts:array of TDtoPolarion1382 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 usesOutlineNumbering:boolean';
  _TDtoPolarion1367 = 'type:TPolarionEnumPolarion6 id:RawUtf8 attributes:TDtoPolarion1376';
  _TPolarionDocumentsSinglePatchRequest = 'data:TDtoPolarion1367';
  _TDtoPolarion1361 = 'prefix:RawUtf8';
  _TDtoPolarion1365 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1358 = 'autoSuspect:boolean homePageContent:TDtoPolarion812 ' +
    'outlineNumbering:TDtoPolarion1361 renderingLayouts:array of TDtoPolarion1365 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 usesOutlineNumbering:boolean';
  _TDtoPolarion1371 = 'prefix:RawUtf8';
  _TDtoPolarion1374 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1453 = 'prefix:RawUtf8';
  _TDtoPolarion1456 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1450 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'outlineNumbering:TDtoPolarion1453 renderingLayouts:array of TDtoPolarion1456 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime usesOutlineNumbering:boolean';
  _TDtoPolarion1487 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1497 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1483 = 'attachments:TDtoPolarion1487 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1497 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1441 = 'type:TPolarionEnumPolarion6 id:RawUtf8 attributes:TDtoPolarion1450 ' +
    'relationships:TDtoPolarion1483 links:TDtoPolarion993';
  _TPolarionDocumentsSinglePostResponse = 'data:TDtoPolarion1441';
  _TDtoPolarion1388 = 'prefix:RawUtf8';
  _TDtoPolarion1391 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1385 = 'autoSuspect:boolean branchedWithInitializedFields:TRawUtf8DynArray ' +
    'branchedWithQuery:RawUtf8 created:TDateTime derivedFields:TRawUtf8DynArray ' +
    'derivedFromLinkRole:RawUtf8 homePageContent:TDtoPolarion812 moduleFolder:RawUtf8 ' +
    'outlineNumbering:TDtoPolarion1388 renderingLayouts:array of TDtoPolarion1391 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime usesOutlineNumbering:boolean';
  _TDtoPolarion1394 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1404 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1419 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1429 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1415 = 'attachments:TDtoPolarion1419 author:TDtoPolarion227 ' +
    'branchedFrom:TDtoPolarion227 comments:TDtoPolarion1429 derivedFrom:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 variant:TDtoPolarion227';
  _TDtoPolarion1445 = 'prefix:RawUtf8';
  _TDtoPolarion1448 = 'label:RawUtf8 layouter:RawUtf8 properties:array of TDtoPolarion1364 ' +
    'type:RawUtf8';
  _TDtoPolarion1462 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1472 = 'data:array of TDtoPolarion287 links:TDtoPolarion1292';
  _TDtoPolarion1523 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1521 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1523 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1517 = 'type:TPolarionEnumPolarion14 id:RawUtf8 attributes:TDtoPolarion1521 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion1530 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionEnumerationsListGetResponse = 'data:array of TDtoPolarion1517 ' +
    'included:variant links:TDtoPolarion1530 meta:TDtoPolarion223';
  _TDtoPolarion1511 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1510 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1511 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1520 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1545 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1543 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1545 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1539 = 'type:TPolarionEnumPolarion14 attributes:TDtoPolarion1543';
  _TPolarionEnumerationsListPostRequest = 'data:array of TDtoPolarion1539';
  _TDtoPolarion1535 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1538 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1536 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1538 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1542 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1548 = 'type:TPolarionEnumPolarion14 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionEnumerationsListPostResponse = 'data:array of TDtoPolarion1548';
  _TDtoPolarion1568 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1566 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1568 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1562 = 'type:TPolarionEnumPolarion14 id:RawUtf8 attributes:TDtoPolarion1566 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionEnumerationsSingleGetResponse = 'data:TDtoPolarion1562 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1553 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1556 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1554 = 'enumContext:RawUtf8 enumName:RawUtf8 options:array of TDtoPolarion1556 ' +
    'targetType:RawUtf8';
  _TDtoPolarion1565 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1585 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1583 = 'options:array of TDtoPolarion1585';
  _TDtoPolarion1579 = 'type:TPolarionEnumPolarion14 id:RawUtf8 attributes:TDtoPolarion1583';
  _TPolarionEnumerationsSinglePatchRequest = 'data:TDtoPolarion1579';
  _TDtoPolarion1578 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1576 = 'options:array of TDtoPolarion1578';
  _TDtoPolarion1582 = 'color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 id:RawUtf8 ' +
    'limited:boolean minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean ' +
    'requiresSignatureForTestCaseExecution:boolean templateWorkItem:RawUtf8 ' +
    'terminal:boolean';
  _TDtoPolarion1586 = 'id:RawUtf8 color:RawUtf8 columnWidth:RawUtf8 createDefect:boolean ' +
    'default:boolean description:RawUtf8 hidden:boolean iconURL:RawUtf8 limited:boolean ' +
    'minValue:double name:RawUtf8 oppositeName:RawUtf8 parent:boolean requiresSignatureForTestCaseExecution:boolean ' +
    'templateWorkItem:RawUtf8 terminal:boolean';
  _TDtoPolarion1588 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionEnumOptionsActionResponseBody = 'data:array of TDtoPolarion1586 ' +
    'links:TDtoPolarion1588 meta:TDtoPolarion223';
  _TDtoPolarion1590 = 'status:RawUtf8 title:RawUtf8 detail:RawUtf8 source:TDtoPolarion578';
  _TPolarionErrors = 'errors:array of TDtoPolarion1590';
  _TDtoPolarion1593 = 'param1:RawUtf8 param2:RawUtf8';
  _TPolarionExecuteJobRequestBody = 'jobId:RawUtf8 name:RawUtf8 nodeId:RawUtf8 ' +
    'params:TDtoPolarion1593 scope:RawUtf8';
  _TDtoPolarion1595 = 'type:TPolarionEnumPolarion15 id:RawUtf8';
  _TPolarionExternallylinkedworkitemsListDeleteRequest = 'data:array of TDtoPolarion1595';
  _TDtoPolarion1597 = 'role:RawUtf8 workItemURI:RawUtf8';
  _TDtoPolarion1596 = 'type:TPolarionEnumPolarion15 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1597 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion1604 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionExternallylinkedworkitemsListGetResponse = 'data:array of TDtoPolarion1596 ' +
    'included:variant links:TDtoPolarion1604 meta:TDtoPolarion223';
  _TDtoPolarion1611 = 'role:RawUtf8 workItemURI:RawUtf8';
  _TDtoPolarion1609 = 'type:TPolarionEnumPolarion15 attributes:TDtoPolarion1611';
  _TPolarionExternallylinkedworkitemsListPostRequest = 'data:array of TDtoPolarion1609';
  _TDtoPolarion1608 = 'role:RawUtf8 workItemURI:RawUtf8';
  _TDtoPolarion1614 = 'type:TPolarionEnumPolarion15 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionExternallylinkedworkitemsListPostResponse = 'data:array of TDtoPolarion1614';
  _TDtoPolarion1626 = 'role:RawUtf8 workItemURI:RawUtf8';
  _TDtoPolarion1624 = 'type:TPolarionEnumPolarion15 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1626 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionExternallylinkedworkitemsSingleGetResponse = 'data:TDtoPolarion1624 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion1618 = 'role:RawUtf8 workItemURI:RawUtf8';
  _TDtoPolarion1645 = 'selectionType:TPolarionEnumPolarion17';
  _TDtoPolarion1649 = 'workItem:TDtoPolarion227';
  _TDtoPolarion1643 = 'type:TPolarionEnumPolarion16 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1645 relationships:TDtoPolarion1649 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TDtoPolarion1658 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionFeatureselectionsListGetResponse = 'data:array of TDtoPolarion1643 ' +
    'included:variant links:TDtoPolarion1658 meta:TDtoPolarion223';
  _TDtoPolarion1634 = 'selectionType:TPolarionEnumPolarion17';
  _TDtoPolarion1635 = 'workItem:TDtoPolarion227';
  _TDtoPolarion1676 = 'selectionType:TPolarionEnumPolarion17';
  _TDtoPolarion1680 = 'workItem:TDtoPolarion227';
  _TDtoPolarion1674 = 'type:TPolarionEnumPolarion16 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1676 relationships:TDtoPolarion1680 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TPolarionFeatureselectionsSingleGetResponse = 'data:TDtoPolarion1674 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1662 = 'selectionType:TPolarionEnumPolarion17';
  _TDtoPolarion1666 = 'workItem:TDtoPolarion227';
  _TDtoPolarion1692 = 'enumContext:RawUtf8 enumName:RawUtf8 kind:RawUtf8';
  _TDtoPolarion1691 = 'label:RawUtf8 type:TDtoPolarion1692';
  _TDtoPolarion1714 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1712 = 'kind:TDtoPolarion1714';
  _TDtoPolarion1708 = 'itemType:TDtoPolarion1712 kind:RawUtf8';
  _TDtoPolarion1700 = 'label:RawUtf8 type:TDtoPolarion1708';
  _TDtoPolarion1728 = 'enum:TPolarionEnumPolarion19Set';
  _TDtoPolarion1726 = 'kind:TDtoPolarion1728';
  _TDtoPolarion1722 = 'label:RawUtf8 type:TDtoPolarion1726';
  _TDtoPolarion1733 = 'kind:RawUtf8 structureName:RawUtf8';
  _TDtoPolarion1731 = 'label:RawUtf8 type:TDtoPolarion1733';
  _TDtoPolarion1690 = 'enumField:TDtoPolarion1691 listField:TDtoPolarion1700 ' +
    'primitiveField:TDtoPolarion1722 structField:TDtoPolarion1731';
  _TDtoPolarion1739 = 'kind:RawUtf8 multi:boolean targetResourceTypes:TRawUtf8DynArray';
  _TDtoPolarion1737 = 'label:RawUtf8 type:TDtoPolarion1739';
  _TDtoPolarion1734 = 'relationshipField:TDtoPolarion1737';
  _TDtoPolarion1689 = 'attributes:TDtoPolarion1690 relationships:TDtoPolarion1734';
  _TPolarionFieldsMetadataActionResponseBody = 'data:TDtoPolarion1689 links:TDtoPolarion993';
  _TDtoPolarion1699 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1697 = 'kind:TDtoPolarion1699';
  _TDtoPolarion1694 = 'itemType:TDtoPolarion1697 kind:RawUtf8';
  _TDtoPolarion1696 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1704 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1707 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1705 = 'kind:TDtoPolarion1707';
  _TDtoPolarion1711 = 'enum:TPolarionEnumPolarion18Set';
  _TDtoPolarion1718 = 'enum:TPolarionEnumPolarion19Set';
  _TDtoPolarion1721 = 'enum:TPolarionEnumPolarion19Set';
  _TDtoPolarion1719 = 'kind:TDtoPolarion1721';
  _TDtoPolarion1725 = 'enum:TPolarionEnumPolarion19Set';
  _TDtoPolarion1730 = 'kind:RawUtf8 structureName:RawUtf8';
  _TDtoPolarion1736 = 'kind:RawUtf8 multi:boolean targetResourceTypes:TRawUtf8DynArray';
  _TDtoPolarion1742 = 'users:TDtoPolarion334';
  _TDtoPolarion1741 = 'type:TPolarionEnumPolarion20 id:RawUtf8 relationships:TDtoPolarion1742 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionGlobalrolesSingleGetResponse = 'data:TDtoPolarion1741 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1761 = 'iconUrl:RawUtf8 id:RawUtf8 path:RawUtf8';
  _TDtoPolarion1759 = 'type:TPolarionEnumPolarion21 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1761 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion1768 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionIconsListGetResponse = 'data:array of TDtoPolarion1759 included:variant ' +
    'links:TDtoPolarion1768 meta:TDtoPolarion223';
  _TDtoPolarion1753 = 'iconUrl:RawUtf8 id:RawUtf8 path:RawUtf8';
  _TDtoPolarion1770 = 'type:TPolarionEnumPolarion21';
  _TPolarionIconsListPostRequest = 'data:array of TDtoPolarion1770';
  _TDtoPolarion1773 = 'type:TPolarionEnumPolarion21 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionIconsListPostResponse = 'data:array of TDtoPolarion1773';
  _TDtoPolarion1785 = 'iconUrl:RawUtf8 id:RawUtf8 path:RawUtf8';
  _TDtoPolarion1783 = 'type:TPolarionEnumPolarion21 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion1785 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionIconsSingleGetResponse = 'data:TDtoPolarion1783 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1777 = 'iconUrl:RawUtf8 id:RawUtf8 path:RawUtf8';
  _TPolarionImportTestResultsRequestBody = 'defectTemplateId:RawUtf8 retest:boolean';
  _TDtoPolarion1794 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1793 = 'jobId:RawUtf8 name:RawUtf8 state:RawUtf8 status:TDtoPolarion1794';
  _TDtoPolarion1795 = 'document:TDtoPolarion227 documents:TDtoPolarion334 ' +
    'project:TDtoPolarion227';
  _TDtoPolarion1803 = 'downloads:variant log:RawUtf8 self:RawUtf8';
  _TDtoPolarion1792 = 'type:TPolarionEnumPolarion22 id:RawUtf8 attributes:TDtoPolarion1793 ' +
    'relationships:TDtoPolarion1795 links:TDtoPolarion1803 meta:TDtoPolarion1352';
  _TDtoPolarion1809 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionJobsListGetResponse = 'data:array of TDtoPolarion1792 included:variant ' +
    'links:TDtoPolarion1809 meta:TDtoPolarion223';
  _TDtoPolarion1846 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1844 = 'jobId:RawUtf8 name:RawUtf8 state:RawUtf8 status:TDtoPolarion1846';
  _TDtoPolarion1855 = 'document:TDtoPolarion227 documents:TDtoPolarion334 ' +
    'project:TDtoPolarion227';
  _TDtoPolarion1864 = 'downloads:variant log:RawUtf8 self:RawUtf8';
  _TDtoPolarion1840 = 'type:TPolarionEnumPolarion22 id:RawUtf8 attributes:TDtoPolarion1844 ' +
    'relationships:TDtoPolarion1855 links:TDtoPolarion1864 meta:TDtoPolarion1352';
  _TPolarionJobsSingleGetResponse = 'data:TDtoPolarion1840 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion1814 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1817 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1815 = 'jobId:RawUtf8 name:RawUtf8 state:RawUtf8 status:TDtoPolarion1817';
  _TDtoPolarion1826 = 'document:TDtoPolarion227 documents:TDtoPolarion334 ' +
    'project:TDtoPolarion227';
  _TDtoPolarion1835 = 'downloads:variant log:RawUtf8 self:RawUtf8';
  _TDtoPolarion1843 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1899 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1897 = 'jobId:RawUtf8 name:RawUtf8 state:RawUtf8 status:TDtoPolarion1899';
  _TDtoPolarion1907 = 'document:TDtoPolarion227 documents:TDtoPolarion227 ' +
    'project:TDtoPolarion227';
  _TDtoPolarion1915 = 'downloads:variant log:RawUtf8 self:RawUtf8';
  _TDtoPolarion1893 = 'type:TPolarionEnumPolarion22 id:RawUtf8 attributes:TDtoPolarion1897 ' +
    'relationships:TDtoPolarion1907 links:TDtoPolarion1915';
  _TPolarionJobsSinglePostResponse = 'data:TDtoPolarion1893';
  _TDtoPolarion1873 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1876 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1874 = 'jobId:RawUtf8 name:RawUtf8 state:RawUtf8 status:TDtoPolarion1876';
  _TDtoPolarion1884 = 'document:TDtoPolarion227 documents:TDtoPolarion227 ' +
    'project:TDtoPolarion227';
  _TDtoPolarion1892 = 'downloads:variant log:RawUtf8 self:RawUtf8';
  _TDtoPolarion1896 = 'message:RawUtf8 type:TPolarionEnumPolarion23';
  _TDtoPolarion1933 = 'status:TPolarionEnumPolarion25';
  _TDtoPolarion1942 = 'addOnSlots:TDtoPolarion334 baseSlot:TDtoPolarion227 ' +
    'user:TDtoPolarion227';
  _TDtoPolarion1931 = 'type:TPolarionEnumPolarion24 id:RawUtf8 attributes:TDtoPolarion1933 ' +
    'relationships:TDtoPolarion1942 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion1956 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionLicenseAssignmentsListGetResponse = 'data:array of TDtoPolarion1931 ' +
    'included:variant links:TDtoPolarion1956 meta:TDtoPolarion223';
  _TDtoPolarion1917 = 'status:TPolarionEnumPolarion25';
  _TDtoPolarion1918 = 'addOnSlots:TDtoPolarion334 baseSlot:TDtoPolarion227 ' +
    'user:TDtoPolarion227';
  _TDtoPolarion1959 = 'addOnSlots:TDtoPolarion227 baseSlot:TDtoPolarion227';
  _TDtoPolarion1958 = 'type:TPolarionEnumPolarion24 id:RawUtf8 relationships:TDtoPolarion1959';
  _TPolarionLicenseAssignmentsListPatchRequest = 'data:array of TDtoPolarion1958';
  _TDtoPolarion1990 = 'status:TPolarionEnumPolarion25';
  _TDtoPolarion1999 = 'addOnSlots:TDtoPolarion334 baseSlot:TDtoPolarion227 ' +
    'user:TDtoPolarion227';
  _TDtoPolarion1988 = 'type:TPolarionEnumPolarion24 id:RawUtf8 attributes:TDtoPolarion1990 ' +
    'relationships:TDtoPolarion1999 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionLicenseAssignmentsSingleGetResponse = 'data:TDtoPolarion1988 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion1966 = 'status:TPolarionEnumPolarion25';
  _TDtoPolarion1975 = 'addOnSlots:TDtoPolarion334 baseSlot:TDtoPolarion227 ' +
    'user:TDtoPolarion227';
  _TDtoPolarion2014 = 'type:TPolarionEnumPolarion26 id:RawUtf8';
  _TPolarionLicenseSlotsListDeleteRequest = 'data:array of TDtoPolarion2014';
  _TDtoPolarion2024 = 'configured:integer expirationDate:TDate free:integer ' +
    'group:RawUtf8 model:RawUtf8 peak:integer total:integer';
  _TDtoPolarion2022 = 'type:TPolarionEnumPolarion26 id:RawUtf8 attributes:TDtoPolarion2024 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion2031 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionLicenseSlotsListGetResponse = 'data:array of TDtoPolarion2022 ' +
    'included:variant links:TDtoPolarion2031 meta:TDtoPolarion223';
  _TDtoPolarion2016 = 'configured:integer expirationDate:TDate free:integer ' +
    'group:RawUtf8 model:RawUtf8 peak:integer total:integer';
  _TDtoPolarion2037 = 'group:RawUtf8 total:integer';
  _TDtoPolarion2035 = 'type:TPolarionEnumPolarion26 attributes:TDtoPolarion2037';
  _TPolarionLicenseSlotsListPostRequest = 'data:array of TDtoPolarion2035';
  _TDtoPolarion2034 = 'group:RawUtf8 total:integer';
  _TDtoPolarion2040 = 'type:TPolarionEnumPolarion26 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionLicenseSlotsListPostResponse = 'data:array of TDtoPolarion2040';
  _TDtoPolarion2052 = 'configured:integer expirationDate:TDate free:integer ' +
    'group:RawUtf8 model:RawUtf8 peak:integer total:integer';
  _TDtoPolarion2050 = 'type:TPolarionEnumPolarion26 id:RawUtf8 attributes:TDtoPolarion2052 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionLicenseSlotsSingleGetResponse = 'data:TDtoPolarion2050 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2044 = 'configured:integer expirationDate:TDate free:integer ' +
    'group:RawUtf8 model:RawUtf8 peak:integer total:integer';
  _TDtoPolarion2104 = 'currentCount:integer limit:integer';
  _TDtoPolarion2106 = 'currentCount:integer limit:integer';
  _TDtoPolarion2108 = 'currentCount:integer limit:integer';
  _TDtoPolarion2102 = 'documentsAndPages:TDtoPolarion2104 projects:TDtoPolarion2106 ' +
    'workitems:TDtoPolarion2108';
  _TDtoPolarion2094 = 'limits:TDtoPolarion2102';
  _TDtoPolarion2115 = 'defaultAddOnLicenseSlots:TDtoPolarion334 defaultBaseLicenseSlot:TDtoPolarion227';
  _TDtoPolarion2078 = 'type:TPolarionEnumPolarion27 id:RawUtf8 attributes:TDtoPolarion2094 ' +
    'relationships:TDtoPolarion2115 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionLicenseSingleGetResponse = 'data:TDtoPolarion2078 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2062 = 'currentCount:integer limit:integer';
  _TDtoPolarion2064 = 'currentCount:integer limit:integer';
  _TDtoPolarion2066 = 'currentCount:integer limit:integer';
  _TDtoPolarion2061 = 'documentsAndPages:TDtoPolarion2062 projects:TDtoPolarion2064 ' +
    'workitems:TDtoPolarion2066';
  _TDtoPolarion2060 = 'limits:TDtoPolarion2061';
  _TDtoPolarion2067 = 'defaultAddOnLicenseSlots:TDtoPolarion334 defaultBaseLicenseSlot:TDtoPolarion227';
  _TDtoPolarion2082 = 'currentCount:integer limit:integer';
  _TDtoPolarion2084 = 'currentCount:integer limit:integer';
  _TDtoPolarion2086 = 'currentCount:integer limit:integer';
  _TDtoPolarion2089 = 'currentCount:integer limit:integer';
  _TDtoPolarion2091 = 'currentCount:integer limit:integer';
  _TDtoPolarion2093 = 'currentCount:integer limit:integer';
  _TDtoPolarion2087 = 'documentsAndPages:TDtoPolarion2089 projects:TDtoPolarion2091 ' +
    'workitems:TDtoPolarion2093';
  _TDtoPolarion2097 = 'currentCount:integer limit:integer';
  _TDtoPolarion2099 = 'currentCount:integer limit:integer';
  _TDtoPolarion2101 = 'currentCount:integer limit:integer';
  _TDtoPolarion2144 = 'defaultAddOnLicenseSlots:TDtoPolarion227 defaultBaseLicenseSlot:TDtoPolarion227';
  _TDtoPolarion2138 = 'type:TPolarionEnumPolarion27 id:RawUtf8 relationships:TDtoPolarion2144';
  _TPolarionLicenseSinglePatchRequest = 'data:TDtoPolarion2138';
  _TDtoPolarion2133 = 'defaultAddOnLicenseSlots:TDtoPolarion227 defaultBaseLicenseSlot:TDtoPolarion227';
  _TDtoPolarion2150 = 'type:TPolarionEnumPolarion28 id:RawUtf8';
  _TPolarionLinkedoslcresourcesListDeleteRequest = 'data:array of TDtoPolarion2150';
  _TDtoPolarion2159 = 'label:RawUtf8 role:RawUtf8 uri:RawUtf8';
  _TDtoPolarion2157 = 'type:TPolarionEnumPolarion28 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2159 links:variant meta:TDtoPolarion1352';
  _TPolarionLinkedoslcresourcesListGetResponse = 'data:array of TDtoPolarion2157 ' +
    'included:variant meta:TDtoPolarion223';
  _TDtoPolarion2152 = 'label:RawUtf8 role:RawUtf8 uri:RawUtf8';
  _TDtoPolarion2170 = 'label:RawUtf8 role:RawUtf8 uri:RawUtf8';
  _TDtoPolarion2168 = 'type:TPolarionEnumPolarion28 attributes:TDtoPolarion2170';
  _TPolarionLinkedoslcresourcesListPostRequest = 'data:array of TDtoPolarion2168';
  _TDtoPolarion2167 = 'label:RawUtf8 role:RawUtf8 uri:RawUtf8';
  _TDtoPolarion2172 = 'type:TPolarionEnumPolarion28 id:RawUtf8 links:variant';
  _TPolarionLinkedoslcresourcesListPostResponse = 'data:array of TDtoPolarion2172';
  _TDtoPolarion2174 = 'type:TPolarionEnumPolarion1 id:RawUtf8';
  _TPolarionLinkedworkitemsListDeleteRequest = 'data:array of TDtoPolarion2174';
  _TDtoPolarion2190 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2196 = 'sourceWorkItem:TDtoPolarion227 workItem:TDtoPolarion227';
  _TDtoPolarion2188 = 'type:TPolarionEnumPolarion1 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2190 relationships:TDtoPolarion2196 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TDtoPolarion2207 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionLinkedworkitemsListGetResponse = 'data:array of TDtoPolarion2188 ' +
    'included:variant links:TDtoPolarion2207 meta:TDtoPolarion223';
  _TDtoPolarion2177 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2178 = 'sourceWorkItem:TDtoPolarion227 workItem:TDtoPolarion227';
  _TDtoPolarion2220 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2224 = 'workItem:TDtoPolarion227';
  _TDtoPolarion2218 = 'type:TPolarionEnumPolarion1 attributes:TDtoPolarion2220 ' +
    'relationships:TDtoPolarion2224';
  _TPolarionLinkedworkitemsListPostRequest = 'data:array of TDtoPolarion2218';
  _TDtoPolarion2211 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2215 = 'workItem:TDtoPolarion227';
  _TDtoPolarion2229 = 'type:TPolarionEnumPolarion1 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionLinkedworkitemsListPostResponse = 'data:array of TDtoPolarion2229';
  _TDtoPolarion2251 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2257 = 'sourceWorkItem:TDtoPolarion227 workItem:TDtoPolarion227';
  _TDtoPolarion2249 = 'type:TPolarionEnumPolarion1 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2251 relationships:TDtoPolarion2257 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TPolarionLinkedworkitemsSingleGetResponse = 'data:TDtoPolarion2249 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2233 = 'revision:RawUtf8 role:RawUtf8 suspect:boolean';
  _TDtoPolarion2239 = 'sourceWorkItem:TDtoPolarion227 workItem:TDtoPolarion227';
  _TDtoPolarion2272 = 'revision:RawUtf8 suspect:boolean';
  _TDtoPolarion2270 = 'type:TPolarionEnumPolarion1 id:RawUtf8 attributes:TDtoPolarion2272';
  _TPolarionLinkedworkitemsSinglePatchRequest = 'data:TDtoPolarion2270';
  _TDtoPolarion2269 = 'revision:RawUtf8 suspect:boolean';
  _TPolarionMergeDocumentRequestBody = 'createBaseline:boolean userFilter:RawUtf8';
  _TDtoPolarion2287 = 'bodySizeLimit:integer defaultPageSize:integer maxIncludedSize:integer ' +
    'maxPageSize:integer maxRelationshipSize:integer';
  _TDtoPolarion2285 = 'apiProperties:TDtoPolarion2287 build:RawUtf8 cluster:RawUtf8 ' +
    'logoUrl:RawUtf8 node:RawUtf8 timezone:RawUtf8 version:RawUtf8';
  _TDtoPolarion2281 = 'type:TPolarionEnumPolarion29 id:RawUtf8 attributes:TDtoPolarion2285 ' +
    'links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionMetadataSingleGetResponse = 'data:TDtoPolarion2281 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2275 = 'bodySizeLimit:integer defaultPageSize:integer maxIncludedSize:integer ' +
    'maxPageSize:integer maxRelationshipSize:integer';
  _TDtoPolarion2274 = 'apiProperties:TDtoPolarion2275 build:RawUtf8 cluster:RawUtf8 ' +
    'logoUrl:RawUtf8 node:RawUtf8 timezone:RawUtf8 version:RawUtf8';
  _TDtoPolarion2284 = 'bodySizeLimit:integer defaultPageSize:integer maxIncludedSize:integer ' +
    'maxPageSize:integer maxRelationshipSize:integer';
  _TPolarionMoveDocumentPartRequestBody = 'after:RawUtf8 before:RawUtf8 parent:RawUtf8';
  _TPolarionMoveProjectRequestBody = 'location:RawUtf8';
  _TPolarionMoveWorkItemToDocumentRequestBody = 'nextPart:RawUtf8 previousPart:RawUtf8 ' +
    'targetDocument:RawUtf8';
  _TDtoPolarion2315 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion2321 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2327 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2313 = 'type:TPolarionEnumPolarion30 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2315 relationships:TDtoPolarion2321 links:TDtoPolarion2327 ' +
    'meta:TDtoPolarion1352';
  _TDtoPolarion2333 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionPageAttachmentsListGetResponse = 'data:array of TDtoPolarion2313 ' +
    'included:variant links:TDtoPolarion2333 meta:TDtoPolarion223';
  _TDtoPolarion2296 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion2302 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2308 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2340 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2338 = 'type:TPolarionEnumPolarion30 attributes:TDtoPolarion2340 ' +
    'lid:RawUtf8';
  _TPolarionPageAttachmentsListPostRequest = 'data:array of TDtoPolarion2338';
  _TDtoPolarion2337 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2346 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2344 = 'type:TPolarionEnumPolarion30 id:RawUtf8 links:TDtoPolarion2346';
  _TPolarionPageAttachmentsListPostResponse = 'data:array of TDtoPolarion2344';
  _TDtoPolarion2343 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2368 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion2374 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2380 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2366 = 'type:TPolarionEnumPolarion30 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2368 relationships:TDtoPolarion2374 links:TDtoPolarion2380 ' +
    'meta:TDtoPolarion1352';
  _TPolarionPageAttachmentsSingleGetResponse = 'data:TDtoPolarion2366 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2349 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion2355 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2361 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion2391 = 'title:RawUtf8';
  _TDtoPolarion2389 = 'type:TPolarionEnumPolarion30 id:RawUtf8 attributes:TDtoPolarion2391';
  _TPolarionPageAttachmentsSinglePatchRequest = 'data:TDtoPolarion2389';
  _TDtoPolarion2388 = 'title:RawUtf8';
  _TDtoPolarion2425 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2437 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2422 = 'type:TPolarionEnumPolarion31 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2425 relationships:TDtoPolarion2437 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TDtoPolarion2453 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionPageCommentsListGetResponse = 'data:array of TDtoPolarion2422 ' +
    'included:variant links:TDtoPolarion2453 meta:TDtoPolarion223';
  _TDtoPolarion2395 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2407 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2473 = 'resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2480 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion2470 = 'type:TPolarionEnumPolarion31 attributes:TDtoPolarion2473 ' +
    'relationships:TDtoPolarion2480';
  _TPolarionPageCommentsListPostRequest = 'data:array of TDtoPolarion2470';
  _TDtoPolarion2458 = 'resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2465 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion2487 = 'type:TPolarionEnumPolarion31 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionPageCommentsListPostResponse = 'data:array of TDtoPolarion2487';
  _TDtoPolarion2522 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2534 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2519 = 'type:TPolarionEnumPolarion31 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2522 relationships:TDtoPolarion2534 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TPolarionPageCommentsSingleGetResponse = 'data:TDtoPolarion2519 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2492 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812';
  _TDtoPolarion2504 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion2555 = 'resolved:boolean';
  _TDtoPolarion2553 = 'type:TPolarionEnumPolarion31 id:RawUtf8 attributes:TDtoPolarion2555';
  _TPolarionPageCommentsSinglePatchRequest = 'data:TDtoPolarion2553';
  _TDtoPolarion2552 = 'resolved:boolean';
  _TDtoPolarion2580 = 'created:TDateTime homePageContent:TDtoPolarion812 ' +
    'pageName:RawUtf8 spaceId:RawUtf8 title:RawUtf8 updated:TDateTime';
  _TDtoPolarion2595 = 'attachments:TDtoPolarion334 author:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 watches:TDtoPolarion334';
  _TDtoPolarion2577 = 'type:TPolarionEnumPolarion8 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2580 relationships:TDtoPolarion2595 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TDtoPolarion2614 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionPagesListGetResponse = 'data:array of TDtoPolarion2577 included:variant ' +
    'links:TDtoPolarion2614 meta:TDtoPolarion223';
  _TDtoPolarion2557 = 'created:TDateTime homePageContent:TDtoPolarion812 ' +
    'pageName:RawUtf8 spaceId:RawUtf8 title:RawUtf8 updated:TDateTime';
  _TDtoPolarion2559 = 'attachments:TDtoPolarion334 author:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 watches:TDtoPolarion334';
  _TDtoPolarion2625 = 'homePageContent:TDtoPolarion812 pageName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2630 = 'author:TDtoPolarion227';
  _TDtoPolarion2622 = 'type:TPolarionEnumPolarion8 attributes:TDtoPolarion2625 ' +
    'relationships:TDtoPolarion2630';
  _TPolarionPagesListPostRequest = 'data:array of TDtoPolarion2622';
  _TDtoPolarion2617 = 'homePageContent:TDtoPolarion812 pageName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2619 = 'author:TDtoPolarion227';
  _TDtoPolarion2635 = 'type:TPolarionEnumPolarion8 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionPagesListPostResponse = 'data:array of TDtoPolarion2635';
  _TDtoPolarion2676 = 'created:TDateTime homePageContent:TDtoPolarion812 ' +
    'pageName:RawUtf8 spaceId:RawUtf8 title:RawUtf8 updated:TDateTime';
  _TDtoPolarion2691 = 'attachments:TDtoPolarion334 author:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 watches:TDtoPolarion334';
  _TDtoPolarion2673 = 'type:TPolarionEnumPolarion8 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2676 relationships:TDtoPolarion2691 links:TDtoPolarion993 ' +
    'meta:TDtoPolarion1352';
  _TPolarionPagesSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2640 = 'created:TDateTime homePageContent:TDtoPolarion812 ' +
    'pageName:RawUtf8 spaceId:RawUtf8 title:RawUtf8 updated:TDateTime';
  _TDtoPolarion2655 = 'attachments:TDtoPolarion334 author:TDtoPolarion227 ' +
    'project:TDtoPolarion227 updatedBy:TDtoPolarion227 watches:TDtoPolarion334';
  _TDtoPolarion2719 = 'homePageContent:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion2724 = 'watches:TDtoPolarion227';
  _TDtoPolarion2716 = 'type:TPolarionEnumPolarion8 id:RawUtf8 attributes:TDtoPolarion2719 ' +
    'relationships:TDtoPolarion2724';
  _TPolarionPagesSinglePatchRequest = 'data:TDtoPolarion2716';
  _TDtoPolarion2711 = 'homePageContent:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion2713 = 'watches:TDtoPolarion227';
  _TPolarionPatchDocumentAttachmentsRequestBody = 'content:RawByteString ' +
    'resource:TPolarionDocumentAttachmentsSinglePatchRequest';
  _TPolarionPatchPageAttachmentsRequestBody = 'content:RawByteString resource:TPolarionPageAttachmentsSinglePatchRequest';
  _TDtoPolarion2732 = 'title:RawUtf8';
  _TDtoPolarion2730 = 'type:TPolarionEnumPolarion32 id:RawUtf8 attributes:TDtoPolarion2732';
  _TPolarionTestrecordAttachmentsSinglePatchRequest = 'data:TDtoPolarion2730';
  _TPolarionPatchTestRecordAttachmentsRequestBody = 'content:RawByteString ' +
    'resource:TPolarionTestrecordAttachmentsSinglePatchRequest';
  _TDtoPolarion2729 = 'title:RawUtf8';
  _TDtoPolarion2738 = 'title:RawUtf8';
  _TDtoPolarion2736 = 'type:TPolarionEnumPolarion33 id:RawUtf8 attributes:TDtoPolarion2738';
  _TPolarionTestrunAttachmentsSinglePatchRequest = 'data:TDtoPolarion2736';
  _TPolarionPatchTestRunAttachmentsRequestBody = 'content:RawByteString resource:TPolarionTestrunAttachmentsSinglePatchRequest';
  _TDtoPolarion2735 = 'title:RawUtf8';
  _TDtoPolarion2744 = 'title:RawUtf8';
  _TDtoPolarion2742 = 'type:TPolarionEnumPolarion34 id:RawUtf8 attributes:TDtoPolarion2744';
  _TPolarionTeststepresultAttachmentsSinglePatchRequest = 'data:TDtoPolarion2742';
  _TPolarionPatchTestStepResultAttachmentsRequestBody = 'content:RawByteString ' +
    'resource:TPolarionTeststepresultAttachmentsSinglePatchRequest';
  _TDtoPolarion2741 = 'title:RawUtf8';
  _TDtoPolarion2750 = 'title:RawUtf8';
  _TDtoPolarion2748 = 'type:TPolarionEnumPolarion35 id:RawUtf8 attributes:TDtoPolarion2750';
  _TPolarionWorkitemAttachmentsSinglePatchRequest = 'data:TDtoPolarion2748';
  _TPolarionPatchWorkItemAttachmentsRequestBody = 'content:RawByteString ' +
    'resource:TPolarionWorkitemAttachmentsSinglePatchRequest';
  _TDtoPolarion2747 = 'title:RawUtf8';
  _TDtoPolarion2752 = 'type:TPolarionEnumPolarion36 id:RawUtf8';
  _TPolarionPlansListDeleteRequest = 'data:array of TDtoPolarion2752';
  _TDtoPolarion2779 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 portal:RawUtf8 ' +
    'prev:RawUtf8 self:RawUtf8';
  _TPolarionPlansListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion2779 meta:TDtoPolarion223';
  _TDtoPolarion2754 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 created:TDateTime defaultEstimate:double ' +
    'description:TDtoPolarion812 dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime ' +
    'homePageContent:TDtoPolarion812 id:RawUtf8 isTemplate:boolean name:RawUtf8 ' +
    'previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 sortOrder:integer ' +
    'startDate:TDate startedOn:TDateTime status:RawUtf8 updated:TDateTime useReportFromTemplate:boolean';
  _TDtoPolarion2757 = 'author:TDtoPolarion227 parent:TDtoPolarion227 project:TDtoPolarion227 ' +
    'projectSpan:TDtoPolarion334 template:TDtoPolarion227 workItems:TDtoPolarion334';
  _TDtoPolarion2773 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion2798 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 defaultEstimate:double description:TDtoPolarion812 ' +
    'dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime homePageContent:TDtoPolarion812 ' +
    'id:RawUtf8 isTemplate:boolean name:RawUtf8 previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 ' +
    'sortOrder:integer startDate:TDate startedOn:TDateTime status:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion2810 = 'parent:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'template:TDtoPolarion227 workItems:TDtoPolarion227';
  _TDtoPolarion2794 = 'type:TPolarionEnumPolarion36 attributes:TDtoPolarion2798 ' +
    'relationships:TDtoPolarion2810';
  _TPolarionPlansListPostRequest = 'data:array of TDtoPolarion2794';
  _TDtoPolarion2782 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 defaultEstimate:double description:TDtoPolarion812 ' +
    'dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime homePageContent:TDtoPolarion812 ' +
    'id:RawUtf8 isTemplate:boolean name:RawUtf8 previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 ' +
    'sortOrder:integer startDate:TDate startedOn:TDateTime status:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion2785 = 'parent:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'template:TDtoPolarion227 workItems:TDtoPolarion227';
  _TDtoPolarion2824 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion2822 = 'type:TPolarionEnumPolarion36 id:RawUtf8 links:TDtoPolarion2824';
  _TPolarionPlansListPostResponse = 'data:array of TDtoPolarion2822';
  _TDtoPolarion2821 = 'portal:RawUtf8 self:RawUtf8';
  _TPolarionPlansSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2829 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 created:TDateTime defaultEstimate:double ' +
    'description:TDtoPolarion812 dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime ' +
    'homePageContent:TDtoPolarion812 id:RawUtf8 isTemplate:boolean name:RawUtf8 ' +
    'previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 sortOrder:integer ' +
    'startDate:TDate startedOn:TDateTime status:RawUtf8 updated:TDateTime useReportFromTemplate:boolean';
  _TDtoPolarion2847 = 'author:TDtoPolarion227 parent:TDtoPolarion227 project:TDtoPolarion227 ' +
    'projectSpan:TDtoPolarion334 template:TDtoPolarion227 workItems:TDtoPolarion334';
  _TDtoPolarion2863 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion2884 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 defaultEstimate:double description:TDtoPolarion812 ' +
    'dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime homePageContent:TDtoPolarion812 ' +
    'isTemplate:boolean name:RawUtf8 previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 ' +
    'sortOrder:integer startDate:TDate startedOn:TDateTime status:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion2894 = 'parent:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'workItems:TDtoPolarion227';
  _TDtoPolarion2880 = 'type:TPolarionEnumPolarion36 id:RawUtf8 attributes:TDtoPolarion2884 ' +
    'relationships:TDtoPolarion2894';
  _TPolarionPlansSinglePatchRequest = 'data:TDtoPolarion2880';
  _TDtoPolarion2870 = 'allowedTypes:TRawUtf8DynArray calculationType:TPolarionEnumPolarion37 ' +
    'capacity:double color:RawUtf8 defaultEstimate:double description:TDtoPolarion812 ' +
    'dueDate:TDate estimationField:RawUtf8 finishedOn:TDateTime homePageContent:TDtoPolarion812 ' +
    'isTemplate:boolean name:RawUtf8 previousTimeSpent:RawUtf8 prioritizationField:RawUtf8 ' +
    'sortOrder:integer startDate:TDate startedOn:TDateTime status:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion2873 = 'parent:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'workItems:TDtoPolarion227';
  _TPolarionPostDocumentAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionDocumentAttachmentsListPostRequest';
  _TPolarionPostIconsRequestBody = 'files:TRawByteStringDynArray resource:TPolarionIconsListPostRequest';
  _TPolarionPostImportActionRequestBody = 'file:RawByteString resource:TPolarionImportTestResultsRequestBody';
  _TPolarionPostPageAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionPageAttachmentsListPostRequest';
  _TDtoPolarion2906 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2904 = 'type:TPolarionEnumPolarion32 attributes:TDtoPolarion2906 ' +
    'lid:RawUtf8';
  _TPolarionTestrecordAttachmentsListPostRequest = 'data:array of TDtoPolarion2904';
  _TPolarionPostTestRecordAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionTestrecordAttachmentsListPostRequest';
  _TDtoPolarion2903 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2912 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2910 = 'type:TPolarionEnumPolarion33 attributes:TDtoPolarion2912 ' +
    'lid:RawUtf8';
  _TPolarionTestrunAttachmentsListPostRequest = 'data:array of TDtoPolarion2910';
  _TPolarionPostTestRunAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionTestrunAttachmentsListPostRequest';
  _TDtoPolarion2909 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2918 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2916 = 'type:TPolarionEnumPolarion34 attributes:TDtoPolarion2918 ' +
    'lid:RawUtf8';
  _TPolarionTeststepresultAttachmentsListPostRequest = 'data:array of TDtoPolarion2916';
  _TPolarionPostTestStepResultAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionTeststepresultAttachmentsListPostRequest';
  _TDtoPolarion2915 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2924 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2922 = 'type:TPolarionEnumPolarion35 attributes:TDtoPolarion2924 ' +
    'lid:RawUtf8';
  _TPolarionWorkitemAttachmentsListPostRequest = 'data:array of TDtoPolarion2922';
  _TPolarionPostWorkItemAttachmentsRequestBody = 'files:TRawByteStringDynArray ' +
    'resource:TPolarionWorkitemAttachmentsListPostRequest';
  _TDtoPolarion2921 = 'fileName:RawUtf8 title:RawUtf8';
  _TDtoPolarion2937 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionProjectsListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion2937 meta:TDtoPolarion223';
  _TDtoPolarion2926 = 'active:boolean color:RawUtf8 description:TDtoPolarion812 ' +
    'finish:TDate icon:RawUtf8 id:RawUtf8 lockWorkRecordsDate:TDate name:RawUtf8 ' +
    'start:TDate trackerPrefix:RawUtf8';
  _TDtoPolarion2928 = 'lead:TDtoPolarion227';
  _TPolarionProjectsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion2942 = 'active:boolean color:RawUtf8 description:TDtoPolarion812 ' +
    'finish:TDate icon:RawUtf8 id:RawUtf8 lockWorkRecordsDate:TDate name:RawUtf8 ' +
    'start:TDate trackerPrefix:RawUtf8';
  _TDtoPolarion2947 = 'lead:TDtoPolarion227';
  _TDtoPolarion2968 = 'active:boolean color:RawUtf8 description:TDtoPolarion812 ' +
    'finish:TDate icon:RawUtf8 lockWorkRecordsDate:TDate name:RawUtf8 start:TDate ' +
    'trackerPrefix:RawUtf8';
  _TDtoPolarion2973 = 'lead:TDtoPolarion227';
  _TDtoPolarion2965 = 'type:TPolarionEnumPolarion7 id:RawUtf8 attributes:TDtoPolarion2968 ' +
    'relationships:TDtoPolarion2973';
  _TPolarionProjectsSinglePatchRequest = 'data:TDtoPolarion2965';
  _TDtoPolarion2957 = 'active:boolean color:RawUtf8 description:TDtoPolarion812 ' +
    'finish:TDate icon:RawUtf8 lockWorkRecordsDate:TDate name:RawUtf8 start:TDate ' +
    'trackerPrefix:RawUtf8';
  _TDtoPolarion2962 = 'lead:TDtoPolarion227';
  _TDtoPolarion2985 = 'customIcon:RawUtf8 description:RawUtf8 distributions:TRawUtf8DynArray ' +
    'id:RawUtf8 isDefault:boolean name:RawUtf8 parameters:variant';
  _TDtoPolarion2983 = 'type:TPolarionEnumPolarion39 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion2985 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion2992 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionProjecttemplatesListGetResponse = 'data:array of TDtoPolarion2983 ' +
    'included:variant links:TDtoPolarion2992 meta:TDtoPolarion223';
  _TDtoPolarion2977 = 'customIcon:RawUtf8 description:RawUtf8 distributions:TRawUtf8DynArray ' +
    'id:RawUtf8 isDefault:boolean name:RawUtf8 parameters:variant';
  _TPolarionRelationshipDataBody = 'id:RawUtf8 type:TPolarionEnumPolarion40';
  _TPolarionRelationshipDataListRequest = 'data:array of TPolarionRelationshipDataBody';
  _TPolarionRelationshipDataListResponse = 'data:array of TPolarionRelationshipDataBody';
  _TPolarionRelationshipDataSingleRequest = 'data:TPolarionRelationshipDataBody';
  _TPolarionRelationshipDataSingleResponse = 'data:TPolarionRelationshipDataBody';
  _TDtoPolarion2995 = 'type:TPolarionEnumPolarion40 id:RawUtf8';
  _TPolarionRelationshipsListDeleteRequest = 'data:array of TDtoPolarion2995';
  _TPolarionResourceReference = 'containedResource:boolean';
  _TPolarionResourceQueryContext = 'contextResourceReference:TPolarionResourceReference';
  _TPolarionReuseCollectionRequestBody = 'targetCollectionName:RawUtf8 targetProjectId:RawUtf8';
  _TDtoPolarion3010 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionRevisionsListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion3010 meta:TDtoPolarion223';
  _TDtoPolarion2997 = 'created:TDateTime id:RawUtf8 internalCommit:boolean ' +
    'message:RawUtf8 repositoryName:RawUtf8';
  _TDtoPolarion3001 = 'author:TDtoPolarion227';
  _TPolarionRevisionsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3014 = 'created:TDateTime id:RawUtf8 internalCommit:boolean ' +
    'message:RawUtf8 repositoryName:RawUtf8';
  _TDtoPolarion3018 = 'author:TDtoPolarion227';
  _TPolarionSetLicenseRequestBody = 'concurrent:boolean group:RawUtf8 license:TPolarionEnumPolarion42';
  _TPolarionSparseFields = 'categories:RawUtf8 collections:RawUtf8 customfields:RawUtf8 ' +
    'document_attachments:RawUtf8 document_comments:RawUtf8 document_parts:RawUtf8 ' +
    'documents:RawUtf8 enumerations:RawUtf8 externallylinkedworkitems:RawUtf8 ' +
    'featureselections:RawUtf8 globalroles:RawUtf8 icons:RawUtf8 jobs:RawUtf8 ' +
    'license:RawUtf8 license_assignments:RawUtf8 license_slots:RawUtf8 license_types:RawUtf8 ' +
    'linkedoslcresources:RawUtf8 linkedworkitems:RawUtf8 metadata:RawUtf8 page_attachments:RawUtf8 ' +
    'page_comments:RawUtf8 pages:RawUtf8 plans:RawUtf8 projectroles:RawUtf8 ' +
    'projects:RawUtf8 projecttemplates:RawUtf8 revisions:RawUtf8 testparameter_definitions:RawUtf8 ' +
    'testparameters:RawUtf8 testrecord_attachments:RawUtf8 testrecords:RawUtf8 ' +
    'testrun_attachments:RawUtf8 testrun_comments:RawUtf8 testruns:RawUtf8 teststep_results:RawUtf8 ' +
    'teststepresult_attachments:RawUtf8 teststeps:RawUtf8 usergroups:RawUtf8 ' +
    'users:RawUtf8 workitem_approvals:RawUtf8 workitem_attachments:RawUtf8 workitem_comments:RawUtf8 ' +
    'workitems:RawUtf8 workrecords:RawUtf8';
  _TDtoPolarion3028 = 'type:TPolarionEnumPolarion43 id:RawUtf8';
  _TPolarionTestparameterDefinitionsListDeleteRequest = 'data:array of TDtoPolarion3028';
  _TDtoPolarion3038 = 'name:RawUtf8';
  _TDtoPolarion3036 = 'type:TPolarionEnumPolarion43 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion3038 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TDtoPolarion3045 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 prev:RawUtf8 ' +
    'self:RawUtf8';
  _TPolarionTestparameterDefinitionsListGetResponse = 'data:array of TDtoPolarion3036 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3030 = 'name:RawUtf8';
  _TDtoPolarion3052 = 'name:RawUtf8';
  _TDtoPolarion3050 = 'type:TPolarionEnumPolarion43 attributes:TDtoPolarion3052';
  _TPolarionTestparameterDefinitionsListPostRequest = 'data:array of TDtoPolarion3050';
  _TDtoPolarion3049 = 'name:RawUtf8';
  _TDtoPolarion3055 = 'type:TPolarionEnumPolarion43 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionTestparameterDefinitionsListPostResponse = 'data:array of TDtoPolarion3055';
  _TDtoPolarion3067 = 'name:RawUtf8';
  _TDtoPolarion3065 = 'type:TPolarionEnumPolarion43 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion3067 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionTestparameterDefinitionsSingleGetResponse = 'data:TDtoPolarion3065 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion3059 = 'name:RawUtf8';
  _TDtoPolarion3075 = 'type:TPolarionEnumPolarion44 id:RawUtf8';
  _TPolarionTestparametersListDeleteRequest = 'data:array of TDtoPolarion3075';
  _TPolarionTestparametersListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3077 = 'name:RawUtf8 value:RawUtf8';
  _TDtoPolarion3078 = 'definition:TDtoPolarion227';
  _TDtoPolarion3093 = 'name:RawUtf8 value:RawUtf8';
  _TDtoPolarion3091 = 'type:TPolarionEnumPolarion44 attributes:TDtoPolarion3093';
  _TPolarionTestparametersListPostRequest = 'data:array of TDtoPolarion3091';
  _TDtoPolarion3090 = 'name:RawUtf8 value:RawUtf8';
  _TDtoPolarion3096 = 'type:TPolarionEnumPolarion44 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionTestparametersListPostResponse = 'data:array of TDtoPolarion3096';
  _TPolarionTestparametersSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3100 = 'name:RawUtf8 value:RawUtf8';
  _TDtoPolarion3104 = 'definition:TDtoPolarion227';
  _TDtoPolarion3114 = 'type:TPolarionEnumPolarion32 id:RawUtf8';
  _TPolarionTestrecordAttachmentsListDeleteRequest = 'data:array of TDtoPolarion3114';
  _TPolarionTestrecordAttachmentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3117 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3123 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3129 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion3141 = 'content:RawUtf8 self:RawUtf8';
  _TDtoPolarion3139 = 'type:TPolarionEnumPolarion32 id:RawUtf8 links:TDtoPolarion3141';
  _TPolarionTestrecordAttachmentsListPostResponse = 'data:array of TDtoPolarion3139';
  _TDtoPolarion3138 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTestrecordAttachmentsSingleGetResponse = 'data:TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion3144 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3150 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3156 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTestrecordsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3163 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'iteration:integer result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3165 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227 ' +
    'testCase:TDtoPolarion227';
  _TDtoPolarion3190 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3197 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227';
  _TDtoPolarion3187 = 'type:TPolarionEnumPolarion45 id:RawUtf8 attributes:TDtoPolarion3190 ' +
    'relationships:TDtoPolarion3197';
  _TPolarionTestrecordsListPatchRequest = 'data:array of TDtoPolarion3187';
  _TDtoPolarion3180 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3182 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227';
  _TDtoPolarion3224 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3233 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227 ' +
    'testCase:TDtoPolarion227';
  _TDtoPolarion3221 = 'type:TPolarionEnumPolarion45 attributes:TDtoPolarion3224 ' +
    'relationships:TDtoPolarion3233';
  _TPolarionTestrecordsListPostRequest = 'data:array of TDtoPolarion3221';
  _TDtoPolarion3205 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3214 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227 ' +
    'testCase:TDtoPolarion227';
  _TDtoPolarion3242 = 'type:TPolarionEnumPolarion45 id:RawUtf8 links:TDtoPolarion993';
  _TPolarionTestrecordsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionTestrecordsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3247 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'iteration:integer result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3256 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227 ' +
    'testCase:TDtoPolarion227';
  _TDtoPolarion3287 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3294 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227';
  _TDtoPolarion3284 = 'type:TPolarionEnumPolarion45 id:RawUtf8 attributes:TDtoPolarion3287 ' +
    'relationships:TDtoPolarion3294';
  _TPolarionTestrecordsSinglePatchRequest = 'data:TDtoPolarion3284';
  _TDtoPolarion3272 = 'comment:TDtoPolarion812 duration:double executed:TDateTime ' +
    'result:RawUtf8 testCaseRevision:RawUtf8';
  _TDtoPolarion3279 = 'defect:TDtoPolarion227 executedBy:TDtoPolarion227';
  _TDtoPolarion3300 = 'type:TPolarionEnumPolarion33 id:RawUtf8';
  _TPolarionTestrunAttachmentsListDeleteRequest = 'data:array of TDtoPolarion3300';
  _TPolarionTestrunAttachmentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3303 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3309 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3315 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTestrunAttachmentsListPostResponse = 'data:array of TDtoPolarion3242';
  _TDtoPolarion3324 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTestrunAttachmentsSingleGetResponse = 'data:TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion3327 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3333 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3339 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTestrunCommentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3346 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812 ' +
    'title:RawUtf8';
  _TDtoPolarion3358 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3380 = 'resolved:boolean';
  _TDtoPolarion3378 = 'type:TPolarionEnumPolarion46 id:RawUtf8 attributes:TDtoPolarion3380';
  _TPolarionTestrunCommentsListPatchRequest = 'data:array of TDtoPolarion3378';
  _TDtoPolarion3377 = 'resolved:boolean';
  _TDtoPolarion3397 = 'resolved:boolean text:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion3404 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion3394 = 'type:TPolarionEnumPolarion46 attributes:TDtoPolarion3397 ' +
    'relationships:TDtoPolarion3404';
  _TPolarionTestrunCommentsListPostRequest = 'data:array of TDtoPolarion3394';
  _TDtoPolarion3382 = 'resolved:boolean text:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion3389 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TPolarionTestrunCommentsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionTestrunCommentsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3414 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812 ' +
    'title:RawUtf8';
  _TDtoPolarion3426 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3447 = 'resolved:boolean';
  _TDtoPolarion3445 = 'type:TPolarionEnumPolarion46 id:RawUtf8 attributes:TDtoPolarion3447';
  _TPolarionTestrunCommentsSinglePatchRequest = 'data:TDtoPolarion3445';
  _TDtoPolarion3444 = 'resolved:boolean';
  _TDtoPolarion3449 = 'type:TPolarionEnumPolarion9 id:RawUtf8';
  _TPolarionTestrunsListDeleteRequest = 'data:array of TDtoPolarion3449';
  _TDtoPolarion3474 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 portal:RawUtf8 ' +
    'prev:RawUtf8 self:RawUtf8';
  _TPolarionTestrunsListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion3474 meta:TDtoPolarion223';
  _TDtoPolarion3451 = 'created:TDateTime finishedOn:TDateTime groupId:RawUtf8 ' +
    'homePageContent:TDtoPolarion812 id:RawUtf8 idPrefix:RawUtf8 isTemplate:boolean ' +
    'keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime useReportFromTemplate:boolean';
  _TDtoPolarion3453 = 'author:TDtoPolarion227 document:TDtoPolarion227 project:TDtoPolarion227 ' +
    'projectSpan:TDtoPolarion334 summaryDefect:TDtoPolarion227 template:TDtoPolarion227';
  _TDtoPolarion3468 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion3489 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'idPrefix:RawUtf8 keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3498 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227';
  _TDtoPolarion3486 = 'type:TPolarionEnumPolarion9 id:RawUtf8 attributes:TDtoPolarion3489 ' +
    'relationships:TDtoPolarion3498';
  _TPolarionTestrunsListPatchRequest = 'data:array of TDtoPolarion3486';
  _TDtoPolarion3477 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'idPrefix:RawUtf8 keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3479 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227';
  _TDtoPolarion3520 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'id:RawUtf8 idPrefix:RawUtf8 isTemplate:boolean keepInHistory:boolean query:RawUtf8 ' +
    'selectTestCasesBy:TPolarionEnumPolarion47 status:RawUtf8 title:RawUtf8 ' +
    'type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3531 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227 template:TDtoPolarion227';
  _TDtoPolarion3517 = 'type:TPolarionEnumPolarion9 attributes:TDtoPolarion3520 ' +
    'relationships:TDtoPolarion3531';
  _TPolarionTestrunsListPostRequest = 'data:array of TDtoPolarion3517';
  _TDtoPolarion3506 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'id:RawUtf8 idPrefix:RawUtf8 isTemplate:boolean keepInHistory:boolean query:RawUtf8 ' +
    'selectTestCasesBy:TPolarionEnumPolarion47 status:RawUtf8 title:RawUtf8 ' +
    'type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3508 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227 template:TDtoPolarion227';
  _TPolarionTestrunsListPostResponse = 'data:array of TDtoPolarion3242';
  _TDtoPolarion3542 = 'portal:RawUtf8 self:RawUtf8';
  _TPolarionTestrunsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3546 = 'created:TDateTime finishedOn:TDateTime groupId:RawUtf8 ' +
    'homePageContent:TDtoPolarion812 id:RawUtf8 idPrefix:RawUtf8 isTemplate:boolean ' +
    'keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime useReportFromTemplate:boolean';
  _TDtoPolarion3562 = 'author:TDtoPolarion227 document:TDtoPolarion227 project:TDtoPolarion227 ' +
    'projectSpan:TDtoPolarion334 summaryDefect:TDtoPolarion227 template:TDtoPolarion227';
  _TDtoPolarion3577 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion3605 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'idPrefix:RawUtf8 keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3614 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227';
  _TDtoPolarion3602 = 'type:TPolarionEnumPolarion9 id:RawUtf8 attributes:TDtoPolarion3605 ' +
    'relationships:TDtoPolarion3614';
  _TPolarionTestrunsSinglePatchRequest = 'data:TDtoPolarion3602';
  _TDtoPolarion3586 = 'finishedOn:TDateTime groupId:RawUtf8 homePageContent:TDtoPolarion812 ' +
    'idPrefix:RawUtf8 keepInHistory:boolean query:RawUtf8 selectTestCasesBy:TPolarionEnumPolarion47 ' +
    'status:RawUtf8 title:RawUtf8 type:RawUtf8 useReportFromTemplate:boolean';
  _TDtoPolarion3595 = 'document:TDtoPolarion227 projectSpan:TDtoPolarion227 ' +
    'summaryDefect:TDtoPolarion227';
  _TPolarionTeststepResultsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3622 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3624 = 'testStep:TDtoPolarion227';
  _TDtoPolarion3642 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3639 = 'type:TPolarionEnumPolarion48 id:RawUtf8 attributes:TDtoPolarion3642';
  _TPolarionTeststepResultsListPatchRequest = 'data:array of TDtoPolarion3639';
  _TDtoPolarion3637 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3652 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3649 = 'type:TPolarionEnumPolarion48 attributes:TDtoPolarion3652';
  _TPolarionTeststepResultsListPostRequest = 'data:array of TDtoPolarion3649';
  _TDtoPolarion3647 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TPolarionTeststepResultsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionTeststepResultsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3659 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3664 = 'testStep:TDtoPolarion227';
  _TDtoPolarion3681 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3678 = 'type:TPolarionEnumPolarion48 id:RawUtf8 attributes:TDtoPolarion3681';
  _TPolarionTeststepResultsSinglePatchRequest = 'data:TDtoPolarion3678';
  _TDtoPolarion3676 = 'comment:TDtoPolarion812 result:RawUtf8';
  _TDtoPolarion3684 = 'type:TPolarionEnumPolarion34 id:RawUtf8';
  _TPolarionTeststepresultAttachmentsListDeleteRequest = 'data:array of TDtoPolarion3684';
  _TPolarionTeststepresultAttachmentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3687 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3693 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3699 = 'content:RawUtf8 self:RawUtf8';
  _TPolarionTeststepresultAttachmentsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionTeststepresultAttachmentsSingleGetResponse = 'data:TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion3710 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion3716 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion3728 = 'type:TPolarionEnumPolarion49 id:RawUtf8';
  _TPolarionTeststepsListDeleteRequest = 'data:array of TDtoPolarion3728';
  _TDtoPolarion3740 = 'index:RawUtf8 keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3737 = 'type:TPolarionEnumPolarion49 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion3740 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionTeststepsListGetResponse = 'data:array of TDtoPolarion3737 included:variant ' +
    'links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3730 = 'index:RawUtf8 keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3755 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3752 = 'type:TPolarionEnumPolarion49 id:RawUtf8 attributes:TDtoPolarion3755';
  _TPolarionTeststepsListPatchRequest = 'data:array of TDtoPolarion3752';
  _TDtoPolarion3750 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3765 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3762 = 'type:TPolarionEnumPolarion49 attributes:TDtoPolarion3765';
  _TPolarionTeststepsListPostRequest = 'data:array of TDtoPolarion3762';
  _TDtoPolarion3760 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TPolarionTeststepsListPostResponse = 'data:array of TDtoPolarion3242';
  _TDtoPolarion3782 = 'index:RawUtf8 keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3779 = 'type:TPolarionEnumPolarion49 id:RawUtf8 revision:RawUtf8 ' +
    'attributes:TDtoPolarion3782 links:TDtoPolarion993 meta:TDtoPolarion1352';
  _TPolarionTeststepsSingleGetResponse = 'data:TDtoPolarion3779 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3772 = 'index:RawUtf8 keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3798 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TDtoPolarion3795 = 'type:TPolarionEnumPolarion49 id:RawUtf8 attributes:TDtoPolarion3798';
  _TPolarionTeststepsSinglePatchRequest = 'data:TDtoPolarion3795';
  _TDtoPolarion3793 = 'keys:TRawUtf8DynArray values:array of TDtoPolarion812';
  _TPolarionUpdateAvatarRequestBody = 'content:RawByteString';
  _TPolarionUsergroupsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3801 = 'description:TDtoPolarion812 id:RawUtf8 ldapSearchFilter:RawUtf8 ' +
    'name:RawUtf8 ssoSynchronizationAllowed:boolean';
  _TDtoPolarion3803 = 'globalRoles:TDtoPolarion334 projectRoles:TDtoPolarion334 ' +
    'users:TDtoPolarion334';
  _TPolarionUsersListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3820 = 'avatarUrl:RawUtf8 description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 id:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3822 = 'addOnLicenseSlots:TDtoPolarion334 baseLicenseSlot:TDtoPolarion227 ' +
    'globalRoles:TDtoPolarion334 projectRoles:TDtoPolarion334 userGroups:TDtoPolarion334';
  _TDtoPolarion3857 = 'description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 id:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3866 = 'globalRoles:TDtoPolarion227 projectRoles:TDtoPolarion227 ' +
    'userGroups:TDtoPolarion227';
  _TDtoPolarion3854 = 'type:TPolarionEnumPolarion5 attributes:TDtoPolarion3857 ' +
    'relationships:TDtoPolarion3866';
  _TPolarionUsersListPostRequest = 'data:array of TDtoPolarion3854';
  _TDtoPolarion3845 = 'description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 id:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3847 = 'globalRoles:TDtoPolarion227 projectRoles:TDtoPolarion227 ' +
    'userGroups:TDtoPolarion227';
  _TPolarionUsersListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionUsersSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3878 = 'avatarUrl:RawUtf8 description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 id:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3895 = 'addOnLicenseSlots:TDtoPolarion334 baseLicenseSlot:TDtoPolarion227 ' +
    'globalRoles:TDtoPolarion334 projectRoles:TDtoPolarion334 userGroups:TDtoPolarion334';
  _TDtoPolarion3936 = 'description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3945 = 'globalRoles:TDtoPolarion227 projectRoles:TDtoPolarion227 ' +
    'userGroups:TDtoPolarion227';
  _TDtoPolarion3933 = 'type:TPolarionEnumPolarion5 id:RawUtf8 attributes:TDtoPolarion3936 ' +
    'relationships:TDtoPolarion3945';
  _TPolarionUsersSinglePatchRequest = 'data:TDtoPolarion3933';
  _TDtoPolarion3917 = 'description:TDtoPolarion812 disabledNotifications:boolean ' +
    'email:RawUtf8 initials:RawUtf8 name:RawUtf8';
  _TDtoPolarion3926 = 'globalRoles:TDtoPolarion227 projectRoles:TDtoPolarion227 ' +
    'userGroups:TDtoPolarion227';
  _TDtoPolarion3952 = 'id:RawUtf8 available:boolean clearedFields:TRawUtf8DynArray ' +
    'isAddingSignature:boolean isSignatureRequired:boolean name:RawUtf8 nativeActionId:RawUtf8 ' +
    'requiredFields:TRawUtf8DynArray requiredRoles:TRawUtf8DynArray targetStatus:RawUtf8 ' +
    'unavailableReason:RawUtf8';
  _TPolarionWorkflowActionsActionResponseBody = 'data:array of TDtoPolarion3952 ' +
    'links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3956 = 'type:TPolarionEnumPolarion52 id:RawUtf8';
  _TPolarionWorkitemApprovalsListDeleteRequest = 'data:array of TDtoPolarion3956';
  _TPolarionWorkitemApprovalsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion3959 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion3960 = 'user:TDtoPolarion227';
  _TDtoPolarion3975 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion3973 = 'type:TPolarionEnumPolarion52 id:RawUtf8 attributes:TDtoPolarion3975';
  _TPolarionWorkitemApprovalsListPatchRequest = 'data:array of TDtoPolarion3973';
  _TDtoPolarion3972 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion3987 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion3991 = 'user:TDtoPolarion227';
  _TDtoPolarion3985 = 'type:TPolarionEnumPolarion52 attributes:TDtoPolarion3987 ' +
    'relationships:TDtoPolarion3991';
  _TPolarionWorkitemApprovalsListPostRequest = 'data:array of TDtoPolarion3985';
  _TDtoPolarion3978 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion3982 = 'user:TDtoPolarion227';
  _TPolarionWorkitemApprovalsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionWorkitemApprovalsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion3998 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion4002 = 'user:TDtoPolarion227';
  _TDtoPolarion4016 = 'status:TPolarionEnumPolarion53';
  _TDtoPolarion4014 = 'type:TPolarionEnumPolarion52 id:RawUtf8 attributes:TDtoPolarion4016';
  _TPolarionWorkitemApprovalsSinglePatchRequest = 'data:TDtoPolarion4014';
  _TDtoPolarion4013 = 'status:TPolarionEnumPolarion53';
  _TPolarionWorkitemAttachmentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion4019 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion4025 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TPolarionWorkitemAttachmentsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionWorkitemAttachmentsSingleGetResponse = 'data:TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion993';
  _TDtoPolarion4041 = 'fileName:RawUtf8 id:RawUtf8 length:integer title:RawUtf8 ' +
    'updated:TDateTime';
  _TDtoPolarion4047 = 'author:TDtoPolarion227 project:TDtoPolarion227';
  _TPolarionWorkitemCommentsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion4061 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812 ' +
    'title:RawUtf8';
  _TDtoPolarion4073 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TDtoPolarion4108 = 'resolved:boolean text:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion4115 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TDtoPolarion4105 = 'type:TPolarionEnumPolarion54 attributes:TDtoPolarion4108 ' +
    'relationships:TDtoPolarion4115';
  _TPolarionWorkitemCommentsListPostRequest = 'data:array of TDtoPolarion4105';
  _TDtoPolarion4093 = 'resolved:boolean text:TDtoPolarion812 title:RawUtf8';
  _TDtoPolarion4100 = 'author:TDtoPolarion227 parentComment:TDtoPolarion227';
  _TPolarionWorkitemCommentsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionWorkitemCommentsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion4125 = 'created:TDateTime id:RawUtf8 resolved:boolean text:TDtoPolarion812 ' +
    'title:RawUtf8';
  _TDtoPolarion4137 = 'author:TDtoPolarion227 childComments:TDtoPolarion334 ' +
    'parentComment:TDtoPolarion227 project:TDtoPolarion227';
  _TPolarionWorkitemCommentsSinglePatchRequest = 'data:TDtoPolarion4014';
  _TDtoPolarion4155 = 'resolved:boolean';
  _TDtoPolarion4157 = 'type:TPolarionEnumPolarion2 id:RawUtf8';
  _TPolarionWorkitemsListDeleteRequest = 'data:array of TDtoPolarion4157';
  _TDtoPolarion4236 = 'first:RawUtf8 last:RawUtf8 next:RawUtf8 portal:RawUtf8 ' +
    'prev:RawUtf8 self:RawUtf8';
  _TPolarionWorkitemsListGetResponse = 'data:array of TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion4236 meta:TDtoPolarion223';
  _TDtoPolarion4161 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4159 = 'created:TDateTime description:TDtoPolarion812 dueDate:TDate ' +
    'hyperlinks:array of TDtoPolarion4161 id:RawUtf8 initialEstimate:RawUtf8 ' +
    'outlineNumber:RawUtf8 plannedEnd:TDateTime plannedStart:TDateTime priority:RawUtf8 ' +
    'remainingEstimate:RawUtf8 resolution:RawUtf8 resolvedOn:TDateTime severity:RawUtf8 ' +
    'status:RawUtf8 timeSpent:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime';
  _TDtoPolarion4173 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4189 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4206 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4162 = 'approvals:TDtoPolarion334 assignee:TDtoPolarion334 ' +
    'attachments:TDtoPolarion4173 author:TDtoPolarion227 backlinkedWorkItems:TDtoPolarion334 ' +
    'categories:TDtoPolarion334 comments:TDtoPolarion4189 externallyLinkedWorkItems:TDtoPolarion334 ' +
    'linkedOslcResources:TDtoPolarion334 linkedRevisions:TDtoPolarion334 linkedWorkItems:TDtoPolarion4206 ' +
    'module:TDtoPolarion227 plannedIn:TDtoPolarion334 project:TDtoPolarion227 ' +
    'testSteps:TDtoPolarion334 votes:TDtoPolarion334 watches:TDtoPolarion334 ' +
    'workRecords:TDtoPolarion334';
  _TDtoPolarion4230 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion4262 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4259 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4262 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion4274 = 'assignee:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 votes:TDtoPolarion227 watches:TDtoPolarion227';
  _TDtoPolarion4254 = 'type:TPolarionEnumPolarion2 id:RawUtf8 attributes:TDtoPolarion4259 ' +
    'relationships:TDtoPolarion4274';
  _TPolarionWorkitemsListPatchRequest = 'data:array of TDtoPolarion4254';
  _TDtoPolarion4242 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4239 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4242 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion4243 = 'assignee:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 votes:TDtoPolarion227 watches:TDtoPolarion227';
  _TDtoPolarion4258 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4309 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4306 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4309 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8 type:RawUtf8';
  _TDtoPolarion4321 = 'assignee:TDtoPolarion227 author:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 module:TDtoPolarion227';
  _TDtoPolarion4301 = 'type:TPolarionEnumPolarion2 attributes:TDtoPolarion4306 ' +
    'relationships:TDtoPolarion4321';
  _TPolarionWorkitemsListPostRequest = 'data:array of TDtoPolarion4301';
  _TDtoPolarion4289 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4286 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4289 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8 type:RawUtf8';
  _TDtoPolarion4290 = 'assignee:TDtoPolarion227 author:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 module:TDtoPolarion227';
  _TDtoPolarion4305 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TPolarionWorkitemsListPostResponse = 'data:array of TDtoPolarion3242';
  _TDtoPolarion4334 = 'portal:RawUtf8 self:RawUtf8';
  _TPolarionWorkitemsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion4339 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4343 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4340 = 'created:TDateTime description:TDtoPolarion812 dueDate:TDate ' +
    'hyperlinks:array of TDtoPolarion4343 id:RawUtf8 initialEstimate:RawUtf8 ' +
    'outlineNumber:RawUtf8 plannedEnd:TDateTime plannedStart:TDateTime priority:RawUtf8 ' +
    'remainingEstimate:RawUtf8 resolution:RawUtf8 resolvedOn:TDateTime severity:RawUtf8 ' +
    'status:RawUtf8 timeSpent:RawUtf8 title:RawUtf8 type:RawUtf8 updated:TDateTime';
  _TDtoPolarion4355 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4371 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4388 = 'data:array of TDtoPolarion121 links:TDtoPolarion1292 ' +
    'meta:TDtoPolarion223';
  _TDtoPolarion4411 = 'approvals:TDtoPolarion334 assignee:TDtoPolarion334 ' +
    'attachments:TDtoPolarion4388 author:TDtoPolarion227 backlinkedWorkItems:TDtoPolarion334 ' +
    'categories:TDtoPolarion334 comments:TDtoPolarion4388 externallyLinkedWorkItems:TDtoPolarion334 ' +
    'linkedOslcResources:TDtoPolarion334 linkedRevisions:TDtoPolarion334 linkedWorkItems:TDtoPolarion4388 ' +
    'module:TDtoPolarion227 plannedIn:TDtoPolarion334 project:TDtoPolarion227 ' +
    'testSteps:TDtoPolarion334 votes:TDtoPolarion334 watches:TDtoPolarion334 ' +
    'workRecords:TDtoPolarion334';
  _TDtoPolarion4467 = 'portal:RawUtf8 self:RawUtf8';
  _TDtoPolarion4512 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4509 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4512 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion4524 = 'assignee:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 votes:TDtoPolarion227 watches:TDtoPolarion227';
  _TDtoPolarion4504 = 'type:TPolarionEnumPolarion2 id:RawUtf8 attributes:TDtoPolarion4509 ' +
    'relationships:TDtoPolarion4524';
  _TPolarionWorkitemsSinglePatchRequest = 'data:TDtoPolarion4504';
  _TDtoPolarion4477 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4481 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4478 = 'description:TDtoPolarion812 dueDate:TDate hyperlinks:array of TDtoPolarion4481 ' +
    'initialEstimate:RawUtf8 priority:RawUtf8 remainingEstimate:RawUtf8 resolution:RawUtf8 ' +
    'resolvedOn:TDateTime severity:RawUtf8 status:RawUtf8 timeSpent:RawUtf8 ' +
    'title:RawUtf8';
  _TDtoPolarion4493 = 'assignee:TDtoPolarion227 categories:TDtoPolarion227 ' +
    'linkedRevisions:TDtoPolarion227 votes:TDtoPolarion227 watches:TDtoPolarion227';
  _TDtoPolarion4508 = 'role:RawUtf8 title:RawUtf8 uri:RawUtf8';
  _TDtoPolarion4536 = 'type:TPolarionEnumPolarion56 id:RawUtf8';
  _TPolarionWorkrecordsListDeleteRequest = 'data:array of TDtoPolarion4536';
  _TPolarionWorkrecordsListGetResponse = 'data:array of TDtoPolarion2673 ' +
    'included:variant links:TDtoPolarion3045 meta:TDtoPolarion223';
  _TDtoPolarion4538 = 'comment:RawUtf8 date:TDate id:RawUtf8 timeSpent:RawUtf8 ' +
    'type:RawUtf8';
  _TDtoPolarion4539 = 'project:TDtoPolarion227 user:TDtoPolarion227';
  _TDtoPolarion4561 = 'comment:RawUtf8 date:TDate timeSpent:RawUtf8 type:RawUtf8';
  _TDtoPolarion4565 = 'user:TDtoPolarion227';
  _TDtoPolarion4559 = 'type:TPolarionEnumPolarion56 attributes:TDtoPolarion4561 ' +
    'relationships:TDtoPolarion4565';
  _TPolarionWorkrecordsListPostRequest = 'data:array of TDtoPolarion4559';
  _TDtoPolarion4552 = 'comment:RawUtf8 date:TDate timeSpent:RawUtf8 type:RawUtf8';
  _TDtoPolarion4556 = 'user:TDtoPolarion227';
  _TPolarionWorkrecordsListPostResponse = 'data:array of TDtoPolarion3242';
  _TPolarionWorkrecordsSingleGetResponse = 'data:TDtoPolarion2673 included:variant ' +
    'links:TDtoPolarion993';
  _TDtoPolarion4572 = 'comment:RawUtf8 date:TDate id:RawUtf8 timeSpent:RawUtf8 ' +
    'type:RawUtf8';
  _TDtoPolarion4578 = 'project:TDtoPolarion227 user:TDtoPolarion227';


procedure RegisterRtti;
begin
  TRttiJson.RegisterCustomEnumValues([
    TypeInfo(TPolarionEnumPolarion1), nil, @_TPolarionEnumPolarion1,
    TypeInfo(TPolarionEnumPolarion2), nil, @_TPolarionEnumPolarion2,
    TypeInfo(TPolarionEnumPolarion3), nil, @_TPolarionEnumPolarion3,
    TypeInfo(TPolarionEnumPolarion4), nil, @_TPolarionEnumPolarion4,
    TypeInfo(TPolarionEnumPolarion5), nil, @_TPolarionEnumPolarion5,
    TypeInfo(TPolarionEnumPolarion6), nil, @_TPolarionEnumPolarion6,
    TypeInfo(TPolarionEnumPolarion7), nil, @_TPolarionEnumPolarion7,
    TypeInfo(TPolarionEnumPolarion8), nil, @_TPolarionEnumPolarion8,
    TypeInfo(TPolarionEnumPolarion9), nil, @_TPolarionEnumPolarion9,
    TypeInfo(TPolarionEnumPolarion10), nil, @_TPolarionEnumPolarion10,
    TypeInfo(TPolarionEnumPolarion11), nil, @_TPolarionEnumPolarion11,
    TypeInfo(TPolarionEnumPolarion12), nil, @_TPolarionEnumPolarion12,
    TypeInfo(TPolarionEnumPolarion13), nil, @_TPolarionEnumPolarion13,
    TypeInfo(TPolarionEnumPolarion14), nil, @_TPolarionEnumPolarion14,
    TypeInfo(TPolarionEnumPolarion15), nil, @_TPolarionEnumPolarion15,
    TypeInfo(TPolarionEnumPolarion16), nil, @_TPolarionEnumPolarion16,
    TypeInfo(TPolarionEnumPolarion17), nil, @_TPolarionEnumPolarion17,
    TypeInfo(TPolarionEnumPolarion18), TypeInfo(TPolarionEnumPolarion18Set), @_TPolarionEnumPolarion18,
    TypeInfo(TPolarionEnumPolarion19), TypeInfo(TPolarionEnumPolarion19Set), @_TPolarionEnumPolarion19,
    TypeInfo(TPolarionEnumPolarion20), nil, @_TPolarionEnumPolarion20,
    TypeInfo(TPolarionEnumPolarion21), nil, @_TPolarionEnumPolarion21,
    TypeInfo(TPolarionEnumPolarion22), nil, @_TPolarionEnumPolarion22,
    TypeInfo(TPolarionEnumPolarion23), nil, @_TPolarionEnumPolarion23,
    TypeInfo(TPolarionEnumPolarion24), nil, @_TPolarionEnumPolarion24,
    TypeInfo(TPolarionEnumPolarion25), nil, @_TPolarionEnumPolarion25,
    TypeInfo(TPolarionEnumPolarion26), nil, @_TPolarionEnumPolarion26,
    TypeInfo(TPolarionEnumPolarion27), nil, @_TPolarionEnumPolarion27,
    TypeInfo(TPolarionEnumPolarion28), nil, @_TPolarionEnumPolarion28,
    TypeInfo(TPolarionEnumPolarion29), nil, @_TPolarionEnumPolarion29,
    TypeInfo(TPolarionEnumPolarion30), nil, @_TPolarionEnumPolarion30,
    TypeInfo(TPolarionEnumPolarion31), nil, @_TPolarionEnumPolarion31,
    TypeInfo(TPolarionEnumPolarion32), nil, @_TPolarionEnumPolarion32,
    TypeInfo(TPolarionEnumPolarion33), nil, @_TPolarionEnumPolarion33,
    TypeInfo(TPolarionEnumPolarion34), nil, @_TPolarionEnumPolarion34,
    TypeInfo(TPolarionEnumPolarion35), nil, @_TPolarionEnumPolarion35,
    TypeInfo(TPolarionEnumPolarion36), nil, @_TPolarionEnumPolarion36,
    TypeInfo(TPolarionEnumPolarion37), nil, @_TPolarionEnumPolarion37,
    TypeInfo(TPolarionEnumPolarion38), nil, @_TPolarionEnumPolarion38,
    TypeInfo(TPolarionEnumPolarion39), nil, @_TPolarionEnumPolarion39,
    TypeInfo(TPolarionEnumPolarion40), nil, @_TPolarionEnumPolarion40,
    TypeInfo(TPolarionEnumPolarion41), nil, @_TPolarionEnumPolarion41,
    TypeInfo(TPolarionEnumPolarion42), nil, @_TPolarionEnumPolarion42,
    TypeInfo(TPolarionEnumPolarion43), nil, @_TPolarionEnumPolarion43,
    TypeInfo(TPolarionEnumPolarion44), nil, @_TPolarionEnumPolarion44,
    TypeInfo(TPolarionEnumPolarion45), nil, @_TPolarionEnumPolarion45,
    TypeInfo(TPolarionEnumPolarion46), nil, @_TPolarionEnumPolarion46,
    TypeInfo(TPolarionEnumPolarion47), nil, @_TPolarionEnumPolarion47,
    TypeInfo(TPolarionEnumPolarion48), nil, @_TPolarionEnumPolarion48,
    TypeInfo(TPolarionEnumPolarion49), nil, @_TPolarionEnumPolarion49,
    TypeInfo(TPolarionEnumPolarion50), nil, @_TPolarionEnumPolarion50,
    TypeInfo(TPolarionEnumPolarion51), nil, @_TPolarionEnumPolarion51,
    TypeInfo(TPolarionEnumPolarion52), nil, @_TPolarionEnumPolarion52,
    TypeInfo(TPolarionEnumPolarion53), nil, @_TPolarionEnumPolarion53,
    TypeInfo(TPolarionEnumPolarion54), nil, @_TPolarionEnumPolarion54,
    TypeInfo(TPolarionEnumPolarion55), nil, @_TPolarionEnumPolarion55,
    TypeInfo(TPolarionEnumPolarion56), nil, @_TPolarionEnumPolarion56]);
  Rtti.RegisterFromText([
    TypeInfo(TDtoPolarion2), _TDtoPolarion2,
    TypeInfo(TDtoPolarion5), _TDtoPolarion5,
    TypeInfo(TDtoPolarion4), _TDtoPolarion4,
    TypeInfo(TDtoPolarion3), _TDtoPolarion3,
    TypeInfo(TDtoPolarion1), _TDtoPolarion1,
    TypeInfo(TPolarionBacklinkedworkitemsListPostRequest), _TPolarionBacklinkedworkitemsListPostRequest,
    TypeInfo(TPolarionBranchDocumentRequestBody), _TPolarionBranchDocumentRequestBody,
    TypeInfo(TDtoPolarion6), _TDtoPolarion6,
    TypeInfo(TPolarionBranchDocumentsRequestBody), _TPolarionBranchDocumentsRequestBody,
    TypeInfo(TDtoPolarion7), _TDtoPolarion7,
    TypeInfo(TPolarionCollectionsListDeleteRequest), _TPolarionCollectionsListDeleteRequest,
    TypeInfo(TDtoPolarion10), _TDtoPolarion10,
    TypeInfo(TDtoPolarion9), _TDtoPolarion9,
    TypeInfo(TDtoPolarion16), _TDtoPolarion16,
    TypeInfo(TDtoPolarion14), _TDtoPolarion14,
    TypeInfo(TDtoPolarion19), _TDtoPolarion19,
    TypeInfo(TDtoPolarion20), _TDtoPolarion20,
    TypeInfo(TDtoPolarion17), _TDtoPolarion17,
    TypeInfo(TDtoPolarion28), _TDtoPolarion28,
    TypeInfo(TDtoPolarion30), _TDtoPolarion30,
    TypeInfo(TDtoPolarion26), _TDtoPolarion26,
    TypeInfo(TDtoPolarion36), _TDtoPolarion36,
    TypeInfo(TDtoPolarion34), _TDtoPolarion34,
    TypeInfo(TDtoPolarion42), _TDtoPolarion42,
    TypeInfo(TDtoPolarion40), _TDtoPolarion40,
    TypeInfo(TDtoPolarion50), _TDtoPolarion50,
    TypeInfo(TDtoPolarion52), _TDtoPolarion52,
    TypeInfo(TDtoPolarion48), _TDtoPolarion48,
    TypeInfo(TDtoPolarion60), _TDtoPolarion60,
    TypeInfo(TDtoPolarion62), _TDtoPolarion62,
    TypeInfo(TDtoPolarion58), _TDtoPolarion58,
    TypeInfo(TDtoPolarion70), _TDtoPolarion70,
    TypeInfo(TDtoPolarion72), _TDtoPolarion72,
    TypeInfo(TDtoPolarion68), _TDtoPolarion68,
    TypeInfo(TDtoPolarion11), _TDtoPolarion11,
    TypeInfo(TDtoPolarion73), _TDtoPolarion73,
    TypeInfo(TDtoPolarion78), _TDtoPolarion78,
    TypeInfo(TDtoPolarion76), _TDtoPolarion76,
    TypeInfo(TDtoPolarion75), _TDtoPolarion75,
    TypeInfo(TDtoPolarion74), _TDtoPolarion74,
    TypeInfo(TDtoPolarion8), _TDtoPolarion8,
    TypeInfo(TDtoPolarion79), _TDtoPolarion79,
    TypeInfo(TDtoPolarion81), _TDtoPolarion81,
    TypeInfo(TPolarionCollectionsListGetResponse), _TPolarionCollectionsListGetResponse,
    TypeInfo(TDtoPolarion13), _TDtoPolarion13,
    TypeInfo(TDtoPolarion23), _TDtoPolarion23,
    TypeInfo(TDtoPolarion25), _TDtoPolarion25,
    TypeInfo(TDtoPolarion33), _TDtoPolarion33,
    TypeInfo(TDtoPolarion39), _TDtoPolarion39,
    TypeInfo(TDtoPolarion45), _TDtoPolarion45,
    TypeInfo(TDtoPolarion47), _TDtoPolarion47,
    TypeInfo(TDtoPolarion55), _TDtoPolarion55,
    TypeInfo(TDtoPolarion57), _TDtoPolarion57,
    TypeInfo(TDtoPolarion65), _TDtoPolarion65,
    TypeInfo(TDtoPolarion67), _TDtoPolarion67,
    TypeInfo(TDtoPolarion117), _TDtoPolarion117,
    TypeInfo(TDtoPolarion115), _TDtoPolarion115,
    TypeInfo(TDtoPolarion121), _TDtoPolarion121,
    TypeInfo(TDtoPolarion143), _TDtoPolarion143,
    TypeInfo(TDtoPolarion150), _TDtoPolarion150,
    TypeInfo(TDtoPolarion148), _TDtoPolarion148,
    TypeInfo(TDtoPolarion156), _TDtoPolarion156,
    TypeInfo(TDtoPolarion154), _TDtoPolarion154,
    TypeInfo(TDtoPolarion159), _TDtoPolarion159,
    TypeInfo(TDtoPolarion140), _TDtoPolarion140,
    TypeInfo(TDtoPolarion111), _TDtoPolarion111,
    TypeInfo(TPolarionCollectionsListPostRequest), _TPolarionCollectionsListPostRequest,
    TypeInfo(TDtoPolarion85), _TDtoPolarion85,
    TypeInfo(TDtoPolarion83), _TDtoPolarion83,
    TypeInfo(TDtoPolarion92), _TDtoPolarion92,
    TypeInfo(TDtoPolarion90), _TDtoPolarion90,
    TypeInfo(TDtoPolarion98), _TDtoPolarion98,
    TypeInfo(TDtoPolarion96), _TDtoPolarion96,
    TypeInfo(TDtoPolarion104), _TDtoPolarion104,
    TypeInfo(TDtoPolarion102), _TDtoPolarion102,
    TypeInfo(TDtoPolarion110), _TDtoPolarion110,
    TypeInfo(TDtoPolarion108), _TDtoPolarion108,
    TypeInfo(TDtoPolarion86), _TDtoPolarion86,
    TypeInfo(TDtoPolarion89), _TDtoPolarion89,
    TypeInfo(TDtoPolarion95), _TDtoPolarion95,
    TypeInfo(TDtoPolarion101), _TDtoPolarion101,
    TypeInfo(TDtoPolarion107), _TDtoPolarion107,
    TypeInfo(TDtoPolarion114), _TDtoPolarion114,
    TypeInfo(TDtoPolarion122), _TDtoPolarion122,
    TypeInfo(TDtoPolarion126), _TDtoPolarion126,
    TypeInfo(TDtoPolarion129), _TDtoPolarion129,
    TypeInfo(TDtoPolarion127), _TDtoPolarion127,
    TypeInfo(TDtoPolarion132), _TDtoPolarion132,
    TypeInfo(TDtoPolarion135), _TDtoPolarion135,
    TypeInfo(TDtoPolarion133), _TDtoPolarion133,
    TypeInfo(TDtoPolarion138), _TDtoPolarion138,
    TypeInfo(TDtoPolarion147), _TDtoPolarion147,
    TypeInfo(TDtoPolarion153), _TDtoPolarion153,
    TypeInfo(TDtoPolarion163), _TDtoPolarion163,
    TypeInfo(TDtoPolarion161), _TDtoPolarion161,
    TypeInfo(TPolarionCollectionsListPostResponse), _TPolarionCollectionsListPostResponse,
    TypeInfo(TDtoPolarion299), _TDtoPolarion299,
    TypeInfo(TDtoPolarion297), _TDtoPolarion297,
    TypeInfo(TDtoPolarion227), _TDtoPolarion227,
    TypeInfo(TDtoPolarion223), _TDtoPolarion223,
    TypeInfo(TDtoPolarion334), _TDtoPolarion334,
    TypeInfo(TDtoPolarion337), _TDtoPolarion337,
    TypeInfo(TDtoPolarion360), _TDtoPolarion360,
    TypeInfo(TDtoPolarion287), _TDtoPolarion287,
    TypeInfo(TDtoPolarion381), _TDtoPolarion381,
    TypeInfo(TDtoPolarion378), _TDtoPolarion378,
    TypeInfo(TDtoPolarion372), _TDtoPolarion372,
    TypeInfo(TDtoPolarion293), _TDtoPolarion293,
    TypeInfo(TDtoPolarion383), _TDtoPolarion383,
    TypeInfo(TPolarionCollectionsSingleGetResponse), _TPolarionCollectionsSingleGetResponse,
    TypeInfo(TDtoPolarion167), _TDtoPolarion167,
    TypeInfo(TDtoPolarion170), _TDtoPolarion170,
    TypeInfo(TDtoPolarion168), _TDtoPolarion168,
    TypeInfo(TDtoPolarion174), _TDtoPolarion174,
    TypeInfo(TDtoPolarion179), _TDtoPolarion179,
    TypeInfo(TDtoPolarion183), _TDtoPolarion183,
    TypeInfo(TDtoPolarion180), _TDtoPolarion180,
    TypeInfo(TDtoPolarion187), _TDtoPolarion187,
    TypeInfo(TDtoPolarion191), _TDtoPolarion191,
    TypeInfo(TDtoPolarion188), _TDtoPolarion188,
    TypeInfo(TDtoPolarion194), _TDtoPolarion194,
    TypeInfo(TDtoPolarion198), _TDtoPolarion198,
    TypeInfo(TDtoPolarion203), _TDtoPolarion203,
    TypeInfo(TDtoPolarion207), _TDtoPolarion207,
    TypeInfo(TDtoPolarion204), _TDtoPolarion204,
    TypeInfo(TDtoPolarion211), _TDtoPolarion211,
    TypeInfo(TDtoPolarion215), _TDtoPolarion215,
    TypeInfo(TDtoPolarion212), _TDtoPolarion212,
    TypeInfo(TDtoPolarion219), _TDtoPolarion219,
    TypeInfo(TDtoPolarion220), _TDtoPolarion220,
    TypeInfo(TDtoPolarion232), _TDtoPolarion232,
    TypeInfo(TDtoPolarion238), _TDtoPolarion238,
    TypeInfo(TDtoPolarion248), _TDtoPolarion248,
    TypeInfo(TDtoPolarion254), _TDtoPolarion254,
    TypeInfo(TDtoPolarion260), _TDtoPolarion260,
    TypeInfo(TDtoPolarion224), _TDtoPolarion224,
    TypeInfo(TDtoPolarion264), _TDtoPolarion264,
    TypeInfo(TDtoPolarion269), _TDtoPolarion269,
    TypeInfo(TDtoPolarion272), _TDtoPolarion272,
    TypeInfo(TDtoPolarion270), _TDtoPolarion270,
    TypeInfo(TDtoPolarion279), _TDtoPolarion279,
    TypeInfo(TDtoPolarion277), _TDtoPolarion277,
    TypeInfo(TDtoPolarion273), _TDtoPolarion273,
    TypeInfo(TDtoPolarion276), _TDtoPolarion276,
    TypeInfo(TDtoPolarion291), _TDtoPolarion291,
    TypeInfo(TDtoPolarion288), _TDtoPolarion288,
    TypeInfo(TDtoPolarion280), _TDtoPolarion280,
    TypeInfo(TDtoPolarion284), _TDtoPolarion284,
    TypeInfo(TDtoPolarion285), _TDtoPolarion285,
    TypeInfo(TDtoPolarion296), _TDtoPolarion296,
    TypeInfo(TDtoPolarion306), _TDtoPolarion306,
    TypeInfo(TDtoPolarion312), _TDtoPolarion312,
    TypeInfo(TDtoPolarion322), _TDtoPolarion322,
    TypeInfo(TDtoPolarion328), _TDtoPolarion328,
    TypeInfo(TDtoPolarion365), _TDtoPolarion365,
    TypeInfo(TDtoPolarion370), _TDtoPolarion370,
    TypeInfo(TDtoPolarion367), _TDtoPolarion367,
    TypeInfo(TDtoPolarion376), _TDtoPolarion376,
    TypeInfo(TDtoPolarion387), _TDtoPolarion387,
    TypeInfo(TDtoPolarion385), _TDtoPolarion385,
    TypeInfo(TDtoPolarion397), _TDtoPolarion397,
    TypeInfo(TDtoPolarion384), _TDtoPolarion384,
    TypeInfo(TPolarionCollectionsSinglePatchRequest), _TPolarionCollectionsSinglePatchRequest,
    TypeInfo(TDtoPolarion409), _TDtoPolarion409,
    TypeInfo(TDtoPolarion407), _TDtoPolarion407,
    TypeInfo(TDtoPolarion427), _TDtoPolarion427,
    TypeInfo(TDtoPolarion445), _TDtoPolarion445,
    TypeInfo(TDtoPolarion406), _TDtoPolarion406,
    TypeInfo(TPolarionCollectionsSinglePostResponse), _TPolarionCollectionsSinglePostResponse,
    TypeInfo(TPolarionCopyDocumentRequestBody), _TPolarionCopyDocumentRequestBody,
    TypeInfo(TPolarionCreateProjectRequestBody), _TPolarionCreateProjectRequestBody,
    TypeInfo(TDtoPolarion449), _TDtoPolarion449,
    TypeInfo(TDtoPolarion450), _TDtoPolarion450,
    TypeInfo(TDtoPolarion448), _TDtoPolarion448,
    TypeInfo(TDtoPolarion447), _TDtoPolarion447,
    TypeInfo(TDtoPolarion446), _TDtoPolarion446,
    TypeInfo(TPolarionCustomfieldsListPostRequest), _TPolarionCustomfieldsListPostRequest,
    TypeInfo(TDtoPolarion456), _TDtoPolarion456,
    TypeInfo(TDtoPolarion454), _TDtoPolarion454,
    TypeInfo(TPolarionCustomfieldsListPostResponse), _TPolarionCustomfieldsListPostResponse,
    TypeInfo(TDtoPolarion453), _TDtoPolarion453,
    TypeInfo(TDtoPolarion477), _TDtoPolarion477,
    TypeInfo(TDtoPolarion479), _TDtoPolarion479,
    TypeInfo(TDtoPolarion475), _TDtoPolarion475,
    TypeInfo(TDtoPolarion469), _TDtoPolarion469,
    TypeInfo(TDtoPolarion481), _TDtoPolarion481,
    TypeInfo(TDtoPolarion502), _TDtoPolarion502,
    TypeInfo(TDtoPolarion499), _TDtoPolarion499,
    TypeInfo(TDtoPolarion493), _TDtoPolarion493,
    TypeInfo(TDtoPolarion457), _TDtoPolarion457,
    TypeInfo(TDtoPolarion505), _TDtoPolarion505,
    TypeInfo(TPolarionCustomfieldsSingleGetResponse), _TPolarionCustomfieldsSingleGetResponse,
    TypeInfo(TDtoPolarion461), _TDtoPolarion461,
    TypeInfo(TDtoPolarion463), _TDtoPolarion463,
    TypeInfo(TDtoPolarion466), _TDtoPolarion466,
    TypeInfo(TDtoPolarion468), _TDtoPolarion468,
    TypeInfo(TDtoPolarion464), _TDtoPolarion464,
    TypeInfo(TDtoPolarion472), _TDtoPolarion472,
    TypeInfo(TDtoPolarion474), _TDtoPolarion474,
    TypeInfo(TDtoPolarion486), _TDtoPolarion486,
    TypeInfo(TDtoPolarion491), _TDtoPolarion491,
    TypeInfo(TDtoPolarion488), _TDtoPolarion488,
    TypeInfo(TDtoPolarion497), _TDtoPolarion497,
    TypeInfo(TDtoPolarion515), _TDtoPolarion515,
    TypeInfo(TDtoPolarion517), _TDtoPolarion517,
    TypeInfo(TDtoPolarion513), _TDtoPolarion513,
    TypeInfo(TDtoPolarion507), _TDtoPolarion507,
    TypeInfo(TDtoPolarion506), _TDtoPolarion506,
    TypeInfo(TPolarionCustomfieldsSinglePatchRequest), _TPolarionCustomfieldsSinglePatchRequest,
    TypeInfo(TDtoPolarion510), _TDtoPolarion510,
    TypeInfo(TDtoPolarion512), _TDtoPolarion512,
    TypeInfo(TDtoPolarion550), _TDtoPolarion550,
    TypeInfo(TDtoPolarion556), _TDtoPolarion556,
    TypeInfo(TDtoPolarion562), _TDtoPolarion562,
    TypeInfo(TDtoPolarion578), _TDtoPolarion578,
    TypeInfo(TDtoPolarion580), _TDtoPolarion580,
    TypeInfo(TDtoPolarion574), _TDtoPolarion574,
    TypeInfo(TDtoPolarion548), _TDtoPolarion548,
    TypeInfo(TDtoPolarion583), _TDtoPolarion583,
    TypeInfo(TPolarionDocumentAttachmentsListGetResponse), _TPolarionDocumentAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion519), _TDtoPolarion519,
    TypeInfo(TDtoPolarion520), _TDtoPolarion520,
    TypeInfo(TDtoPolarion525), _TDtoPolarion525,
    TypeInfo(TDtoPolarion530), _TDtoPolarion530,
    TypeInfo(TDtoPolarion535), _TDtoPolarion535,
    TypeInfo(TDtoPolarion532), _TDtoPolarion532,
    TypeInfo(TDtoPolarion546), _TDtoPolarion546,
    TypeInfo(TDtoPolarion543), _TDtoPolarion543,
    TypeInfo(TDtoPolarion537), _TDtoPolarion537,
    TypeInfo(TDtoPolarion541), _TDtoPolarion541,
    TypeInfo(TDtoPolarion567), _TDtoPolarion567,
    TypeInfo(TDtoPolarion572), _TDtoPolarion572,
    TypeInfo(TDtoPolarion569), _TDtoPolarion569,
    TypeInfo(TDtoPolarion586), _TDtoPolarion586,
    TypeInfo(TDtoPolarion585), _TDtoPolarion585,
    TypeInfo(TPolarionDocumentAttachmentsListPostRequest), _TPolarionDocumentAttachmentsListPostRequest,
    TypeInfo(TDtoPolarion592), _TDtoPolarion592,
    TypeInfo(TDtoPolarion590), _TDtoPolarion590,
    TypeInfo(TPolarionDocumentAttachmentsListPostResponse), _TPolarionDocumentAttachmentsListPostResponse,
    TypeInfo(TDtoPolarion589), _TDtoPolarion589,
    TypeInfo(TDtoPolarion624), _TDtoPolarion624,
    TypeInfo(TDtoPolarion630), _TDtoPolarion630,
    TypeInfo(TDtoPolarion636), _TDtoPolarion636,
    TypeInfo(TDtoPolarion648), _TDtoPolarion648,
    TypeInfo(TDtoPolarion644), _TDtoPolarion644,
    TypeInfo(TDtoPolarion622), _TDtoPolarion622,
    TypeInfo(TDtoPolarion652), _TDtoPolarion652,
    TypeInfo(TPolarionDocumentAttachmentsSingleGetResponse), _TPolarionDocumentAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion595), _TDtoPolarion595,
    TypeInfo(TDtoPolarion601), _TDtoPolarion601,
    TypeInfo(TDtoPolarion607), _TDtoPolarion607,
    TypeInfo(TDtoPolarion612), _TDtoPolarion612,
    TypeInfo(TDtoPolarion619), _TDtoPolarion619,
    TypeInfo(TDtoPolarion615), _TDtoPolarion615,
    TypeInfo(TDtoPolarion641), _TDtoPolarion641,
    TypeInfo(TDtoPolarion657), _TDtoPolarion657,
    TypeInfo(TDtoPolarion655), _TDtoPolarion655,
    TypeInfo(TPolarionDocumentAttachmentsSinglePatchRequest), _TPolarionDocumentAttachmentsSinglePatchRequest,
    TypeInfo(TDtoPolarion654), _TDtoPolarion654,
    TypeInfo(TDtoPolarion694), _TDtoPolarion694,
    TypeInfo(TDtoPolarion692), _TDtoPolarion692,
    TypeInfo(TDtoPolarion705), _TDtoPolarion705,
    TypeInfo(TDtoPolarion716), _TDtoPolarion716,
    TypeInfo(TDtoPolarion728), _TDtoPolarion728,
    TypeInfo(TDtoPolarion724), _TDtoPolarion724,
    TypeInfo(TDtoPolarion688), _TDtoPolarion688,
    TypeInfo(TDtoPolarion732), _TDtoPolarion732,
    TypeInfo(TPolarionDocumentCommentsListGetResponse), _TPolarionDocumentCommentsListGetResponse,
    TypeInfo(TDtoPolarion661), _TDtoPolarion661,
    TypeInfo(TDtoPolarion659), _TDtoPolarion659,
    TypeInfo(TDtoPolarion662), _TDtoPolarion662,
    TypeInfo(TDtoPolarion673), _TDtoPolarion673,
    TypeInfo(TDtoPolarion678), _TDtoPolarion678,
    TypeInfo(TDtoPolarion685), _TDtoPolarion685,
    TypeInfo(TDtoPolarion681), _TDtoPolarion681,
    TypeInfo(TDtoPolarion691), _TDtoPolarion691,
    TypeInfo(TDtoPolarion721), _TDtoPolarion721,
    TypeInfo(TDtoPolarion749), _TDtoPolarion749,
    TypeInfo(TDtoPolarion747), _TDtoPolarion747,
    TypeInfo(TDtoPolarion755), _TDtoPolarion755,
    TypeInfo(TDtoPolarion743), _TDtoPolarion743,
    TypeInfo(TPolarionDocumentCommentsListPostRequest), _TPolarionDocumentCommentsListPostRequest,
    TypeInfo(TDtoPolarion737), _TDtoPolarion737,
    TypeInfo(TDtoPolarion735), _TDtoPolarion735,
    TypeInfo(TDtoPolarion738), _TDtoPolarion738,
    TypeInfo(TDtoPolarion746), _TDtoPolarion746,
    TypeInfo(TDtoPolarion765), _TDtoPolarion765,
    TypeInfo(TDtoPolarion763), _TDtoPolarion763,
    TypeInfo(TPolarionDocumentCommentsListPostResponse), _TPolarionDocumentCommentsListPostResponse,
    TypeInfo(TDtoPolarion762), _TDtoPolarion762,
    TypeInfo(TDtoPolarion812), _TDtoPolarion812,
    TypeInfo(TDtoPolarion810), _TDtoPolarion810,
    TypeInfo(TDtoPolarion823), _TDtoPolarion823,
    TypeInfo(TDtoPolarion834), _TDtoPolarion834,
    TypeInfo(TDtoPolarion799), _TDtoPolarion799,
    TypeInfo(TDtoPolarion839), _TDtoPolarion839,
    TypeInfo(TDtoPolarion806), _TDtoPolarion806,
    TypeInfo(TDtoPolarion844), _TDtoPolarion844,
    TypeInfo(TPolarionDocumentCommentsSingleGetResponse), _TPolarionDocumentCommentsSingleGetResponse,
    TypeInfo(TDtoPolarion769), _TDtoPolarion769,
    TypeInfo(TDtoPolarion772), _TDtoPolarion772,
    TypeInfo(TDtoPolarion770), _TDtoPolarion770,
    TypeInfo(TDtoPolarion783), _TDtoPolarion783,
    TypeInfo(TDtoPolarion794), _TDtoPolarion794,
    TypeInfo(TDtoPolarion802), _TDtoPolarion802,
    TypeInfo(TDtoPolarion809), _TDtoPolarion809,
    TypeInfo(TDtoPolarion849), _TDtoPolarion849,
    TypeInfo(TDtoPolarion847), _TDtoPolarion847,
    TypeInfo(TPolarionDocumentCommentsSinglePatchRequest), _TPolarionDocumentCommentsSinglePatchRequest,
    TypeInfo(TDtoPolarion846), _TDtoPolarion846,
    TypeInfo(TDtoPolarion871), _TDtoPolarion871,
    TypeInfo(TDtoPolarion879), _TDtoPolarion879,
    TypeInfo(TDtoPolarion887), _TDtoPolarion887,
    TypeInfo(TDtoPolarion892), _TDtoPolarion892,
    TypeInfo(TDtoPolarion869), _TDtoPolarion869,
    TypeInfo(TDtoPolarion897), _TDtoPolarion897,
    TypeInfo(TPolarionDocumentPartsListGetResponse), _TPolarionDocumentPartsListGetResponse,
    TypeInfo(TDtoPolarion851), _TDtoPolarion851,
    TypeInfo(TDtoPolarion852), _TDtoPolarion852,
    TypeInfo(TDtoPolarion860), _TDtoPolarion860,
    TypeInfo(TDtoPolarion865), _TDtoPolarion865,
    TypeInfo(TDtoPolarion917), _TDtoPolarion917,
    TypeInfo(TDtoPolarion925), _TDtoPolarion925,
    TypeInfo(TDtoPolarion915), _TDtoPolarion915,
    TypeInfo(TPolarionDocumentPartsListPostRequest), _TPolarionDocumentPartsListPostRequest,
    TypeInfo(TDtoPolarion900), _TDtoPolarion900,
    TypeInfo(TDtoPolarion908), _TDtoPolarion908,
    TypeInfo(TDtoPolarion937), _TDtoPolarion937,
    TypeInfo(TDtoPolarion935), _TDtoPolarion935,
    TypeInfo(TPolarionDocumentPartsListPostResponse), _TPolarionDocumentPartsListPostResponse,
    TypeInfo(TDtoPolarion934), _TDtoPolarion934,
    TypeInfo(TDtoPolarion967), _TDtoPolarion967,
    TypeInfo(TDtoPolarion975), _TDtoPolarion975,
    TypeInfo(TDtoPolarion983), _TDtoPolarion983,
    TypeInfo(TDtoPolarion988), _TDtoPolarion988,
    TypeInfo(TDtoPolarion965), _TDtoPolarion965,
    TypeInfo(TDtoPolarion993), _TDtoPolarion993,
    TypeInfo(TPolarionDocumentPartsSingleGetResponse), _TPolarionDocumentPartsSingleGetResponse,
    TypeInfo(TDtoPolarion940), _TDtoPolarion940,
    TypeInfo(TDtoPolarion948), _TDtoPolarion948,
    TypeInfo(TDtoPolarion956), _TDtoPolarion956,
    TypeInfo(TDtoPolarion961), _TDtoPolarion961,
    TypeInfo(TDtoPolarion1050), _TDtoPolarion1050,
    TypeInfo(TDtoPolarion1056), _TDtoPolarion1056,
    TypeInfo(TDtoPolarion1054), _TDtoPolarion1054,
    TypeInfo(TDtoPolarion1047), _TDtoPolarion1047,
    TypeInfo(TDtoPolarion1099), _TDtoPolarion1099,
    TypeInfo(TDtoPolarion1096), _TDtoPolarion1096,
    TypeInfo(TDtoPolarion1113), _TDtoPolarion1113,
    TypeInfo(TDtoPolarion1110), _TDtoPolarion1110,
    TypeInfo(TDtoPolarion1090), _TDtoPolarion1090,
    TypeInfo(TDtoPolarion1128), _TDtoPolarion1128,
    TypeInfo(TDtoPolarion1036), _TDtoPolarion1036,
    TypeInfo(TDtoPolarion1133), _TDtoPolarion1133,
    TypeInfo(TPolarionDocumentsListGetResponse), _TPolarionDocumentsListGetResponse,
    TypeInfo(TDtoPolarion997), _TDtoPolarion997,
    TypeInfo(TDtoPolarion999), _TDtoPolarion999,
    TypeInfo(TDtoPolarion998), _TDtoPolarion998,
    TypeInfo(TDtoPolarion995), _TDtoPolarion995,
    TypeInfo(TDtoPolarion1003), _TDtoPolarion1003,
    TypeInfo(TDtoPolarion1001), _TDtoPolarion1001,
    TypeInfo(TDtoPolarion1017), _TDtoPolarion1017,
    TypeInfo(TDtoPolarion1014), _TDtoPolarion1014,
    TypeInfo(TDtoPolarion1000), _TDtoPolarion1000,
    TypeInfo(TDtoPolarion1012), _TDtoPolarion1012,
    TypeInfo(TDtoPolarion1032), _TDtoPolarion1032,
    TypeInfo(TDtoPolarion1040), _TDtoPolarion1040,
    TypeInfo(TDtoPolarion1043), _TDtoPolarion1043,
    TypeInfo(TDtoPolarion1046), _TDtoPolarion1046,
    TypeInfo(TDtoPolarion1044), _TDtoPolarion1044,
    TypeInfo(TDtoPolarion1053), _TDtoPolarion1053,
    TypeInfo(TDtoPolarion1061), _TDtoPolarion1061,
    TypeInfo(TDtoPolarion1066), _TDtoPolarion1066,
    TypeInfo(TDtoPolarion1063), _TDtoPolarion1063,
    TypeInfo(TDtoPolarion1075), _TDtoPolarion1075,
    TypeInfo(TDtoPolarion1080), _TDtoPolarion1080,
    TypeInfo(TDtoPolarion1077), _TDtoPolarion1077,
    TypeInfo(TDtoPolarion1094), _TDtoPolarion1094,
    TypeInfo(TDtoPolarion1108), _TDtoPolarion1108,
    TypeInfo(TDtoPolarion1160), _TDtoPolarion1160,
    TypeInfo(TDtoPolarion1166), _TDtoPolarion1166,
    TypeInfo(TDtoPolarion1164), _TDtoPolarion1164,
    TypeInfo(TDtoPolarion1157), _TDtoPolarion1157,
    TypeInfo(TDtoPolarion1146), _TDtoPolarion1146,
    TypeInfo(TPolarionDocumentsListPostRequest), _TPolarionDocumentsListPostRequest,
    TypeInfo(TDtoPolarion1139), _TDtoPolarion1139,
    TypeInfo(TDtoPolarion1145), _TDtoPolarion1145,
    TypeInfo(TDtoPolarion1143), _TDtoPolarion1143,
    TypeInfo(TDtoPolarion1136), _TDtoPolarion1136,
    TypeInfo(TDtoPolarion1142), _TDtoPolarion1142,
    TypeInfo(TDtoPolarion1150), _TDtoPolarion1150,
    TypeInfo(TDtoPolarion1153), _TDtoPolarion1153,
    TypeInfo(TDtoPolarion1156), _TDtoPolarion1156,
    TypeInfo(TDtoPolarion1154), _TDtoPolarion1154,
    TypeInfo(TDtoPolarion1163), _TDtoPolarion1163,
    TypeInfo(TDtoPolarion1169), _TDtoPolarion1169,
    TypeInfo(TPolarionDocumentsListPostResponse), _TPolarionDocumentsListPostResponse,
    TypeInfo(TDtoPolarion1281), _TDtoPolarion1281,
    TypeInfo(TDtoPolarion1287), _TDtoPolarion1287,
    TypeInfo(TDtoPolarion1285), _TDtoPolarion1285,
    TypeInfo(TDtoPolarion1278), _TDtoPolarion1278,
    TypeInfo(TDtoPolarion1292), _TDtoPolarion1292,
    TypeInfo(TDtoPolarion1323), _TDtoPolarion1323,
    TypeInfo(TDtoPolarion1335), _TDtoPolarion1335,
    TypeInfo(TDtoPolarion1318), _TDtoPolarion1318,
    TypeInfo(TDtoPolarion1352), _TDtoPolarion1352,
    TypeInfo(TDtoPolarion1267), _TDtoPolarion1267,
    TypeInfo(TPolarionDocumentsSingleGetResponse), _TPolarionDocumentsSingleGetResponse,
    TypeInfo(TDtoPolarion1175), _TDtoPolarion1175,
    TypeInfo(TDtoPolarion1178), _TDtoPolarion1178,
    TypeInfo(TDtoPolarion1181), _TDtoPolarion1181,
    TypeInfo(TDtoPolarion1179), _TDtoPolarion1179,
    TypeInfo(TDtoPolarion1185), _TDtoPolarion1185,
    TypeInfo(TDtoPolarion1191), _TDtoPolarion1191,
    TypeInfo(TDtoPolarion1189), _TDtoPolarion1189,
    TypeInfo(TDtoPolarion1182), _TDtoPolarion1182,
    TypeInfo(TDtoPolarion1188), _TDtoPolarion1188,
    TypeInfo(TDtoPolarion1196), _TDtoPolarion1196,
    TypeInfo(TDtoPolarion1201), _TDtoPolarion1201,
    TypeInfo(TDtoPolarion1198), _TDtoPolarion1198,
    TypeInfo(TDtoPolarion1210), _TDtoPolarion1210,
    TypeInfo(TDtoPolarion1215), _TDtoPolarion1215,
    TypeInfo(TDtoPolarion1212), _TDtoPolarion1212,
    TypeInfo(TDtoPolarion1234), _TDtoPolarion1234,
    TypeInfo(TDtoPolarion1231), _TDtoPolarion1231,
    TypeInfo(TDtoPolarion1248), _TDtoPolarion1248,
    TypeInfo(TDtoPolarion1245), _TDtoPolarion1245,
    TypeInfo(TDtoPolarion1225), _TDtoPolarion1225,
    TypeInfo(TDtoPolarion1229), _TDtoPolarion1229,
    TypeInfo(TDtoPolarion1243), _TDtoPolarion1243,
    TypeInfo(TDtoPolarion1263), _TDtoPolarion1263,
    TypeInfo(TDtoPolarion1271), _TDtoPolarion1271,
    TypeInfo(TDtoPolarion1274), _TDtoPolarion1274,
    TypeInfo(TDtoPolarion1277), _TDtoPolarion1277,
    TypeInfo(TDtoPolarion1275), _TDtoPolarion1275,
    TypeInfo(TDtoPolarion1284), _TDtoPolarion1284,
    TypeInfo(TDtoPolarion1294), _TDtoPolarion1294,
    TypeInfo(TDtoPolarion1306), _TDtoPolarion1306,
    TypeInfo(TDtoPolarion1379), _TDtoPolarion1379,
    TypeInfo(TDtoPolarion1364), _TDtoPolarion1364,
    TypeInfo(TDtoPolarion1382), _TDtoPolarion1382,
    TypeInfo(TDtoPolarion1376), _TDtoPolarion1376,
    TypeInfo(TDtoPolarion1367), _TDtoPolarion1367,
    TypeInfo(TPolarionDocumentsSinglePatchRequest), _TPolarionDocumentsSinglePatchRequest,
    TypeInfo(TDtoPolarion1361), _TDtoPolarion1361,
    TypeInfo(TDtoPolarion1365), _TDtoPolarion1365,
    TypeInfo(TDtoPolarion1358), _TDtoPolarion1358,
    TypeInfo(TDtoPolarion1371), _TDtoPolarion1371,
    TypeInfo(TDtoPolarion1374), _TDtoPolarion1374,
    TypeInfo(TDtoPolarion1453), _TDtoPolarion1453,
    TypeInfo(TDtoPolarion1456), _TDtoPolarion1456,
    TypeInfo(TDtoPolarion1450), _TDtoPolarion1450,
    TypeInfo(TDtoPolarion1487), _TDtoPolarion1487,
    TypeInfo(TDtoPolarion1497), _TDtoPolarion1497,
    TypeInfo(TDtoPolarion1483), _TDtoPolarion1483,
    TypeInfo(TDtoPolarion1441), _TDtoPolarion1441,
    TypeInfo(TPolarionDocumentsSinglePostResponse), _TPolarionDocumentsSinglePostResponse,
    TypeInfo(TDtoPolarion1388), _TDtoPolarion1388,
    TypeInfo(TDtoPolarion1391), _TDtoPolarion1391,
    TypeInfo(TDtoPolarion1385), _TDtoPolarion1385,
    TypeInfo(TDtoPolarion1394), _TDtoPolarion1394,
    TypeInfo(TDtoPolarion1404), _TDtoPolarion1404,
    TypeInfo(TDtoPolarion1419), _TDtoPolarion1419,
    TypeInfo(TDtoPolarion1429), _TDtoPolarion1429,
    TypeInfo(TDtoPolarion1415), _TDtoPolarion1415,
    TypeInfo(TDtoPolarion1445), _TDtoPolarion1445,
    TypeInfo(TDtoPolarion1448), _TDtoPolarion1448,
    TypeInfo(TDtoPolarion1462), _TDtoPolarion1462,
    TypeInfo(TDtoPolarion1472), _TDtoPolarion1472,
    TypeInfo(TDtoPolarion1523), _TDtoPolarion1523,
    TypeInfo(TDtoPolarion1521), _TDtoPolarion1521,
    TypeInfo(TDtoPolarion1517), _TDtoPolarion1517,
    TypeInfo(TDtoPolarion1530), _TDtoPolarion1530,
    TypeInfo(TPolarionEnumerationsListGetResponse), _TPolarionEnumerationsListGetResponse,
    TypeInfo(TDtoPolarion1511), _TDtoPolarion1511,
    TypeInfo(TDtoPolarion1510), _TDtoPolarion1510,
    TypeInfo(TDtoPolarion1520), _TDtoPolarion1520,
    TypeInfo(TDtoPolarion1545), _TDtoPolarion1545,
    TypeInfo(TDtoPolarion1543), _TDtoPolarion1543,
    TypeInfo(TDtoPolarion1539), _TDtoPolarion1539,
    TypeInfo(TPolarionEnumerationsListPostRequest), _TPolarionEnumerationsListPostRequest,
    TypeInfo(TDtoPolarion1535), _TDtoPolarion1535,
    TypeInfo(TDtoPolarion1538), _TDtoPolarion1538,
    TypeInfo(TDtoPolarion1536), _TDtoPolarion1536,
    TypeInfo(TDtoPolarion1542), _TDtoPolarion1542,
    TypeInfo(TDtoPolarion1548), _TDtoPolarion1548,
    TypeInfo(TPolarionEnumerationsListPostResponse), _TPolarionEnumerationsListPostResponse,
    TypeInfo(TDtoPolarion1568), _TDtoPolarion1568,
    TypeInfo(TDtoPolarion1566), _TDtoPolarion1566,
    TypeInfo(TDtoPolarion1562), _TDtoPolarion1562,
    TypeInfo(TPolarionEnumerationsSingleGetResponse), _TPolarionEnumerationsSingleGetResponse,
    TypeInfo(TDtoPolarion1553), _TDtoPolarion1553,
    TypeInfo(TDtoPolarion1556), _TDtoPolarion1556,
    TypeInfo(TDtoPolarion1554), _TDtoPolarion1554,
    TypeInfo(TDtoPolarion1565), _TDtoPolarion1565,
    TypeInfo(TDtoPolarion1585), _TDtoPolarion1585,
    TypeInfo(TDtoPolarion1583), _TDtoPolarion1583,
    TypeInfo(TDtoPolarion1579), _TDtoPolarion1579,
    TypeInfo(TPolarionEnumerationsSinglePatchRequest), _TPolarionEnumerationsSinglePatchRequest,
    TypeInfo(TDtoPolarion1578), _TDtoPolarion1578,
    TypeInfo(TDtoPolarion1576), _TDtoPolarion1576,
    TypeInfo(TDtoPolarion1582), _TDtoPolarion1582,
    TypeInfo(TDtoPolarion1586), _TDtoPolarion1586,
    TypeInfo(TDtoPolarion1588), _TDtoPolarion1588,
    TypeInfo(TPolarionEnumOptionsActionResponseBody), _TPolarionEnumOptionsActionResponseBody,
    TypeInfo(TDtoPolarion1590), _TDtoPolarion1590,
    TypeInfo(TPolarionErrors), _TPolarionErrors,
    TypeInfo(TDtoPolarion1593), _TDtoPolarion1593,
    TypeInfo(TPolarionExecuteJobRequestBody), _TPolarionExecuteJobRequestBody,
    TypeInfo(TDtoPolarion1595), _TDtoPolarion1595,
    TypeInfo(TPolarionExternallylinkedworkitemsListDeleteRequest), _TPolarionExternallylinkedworkitemsListDeleteRequest,
    TypeInfo(TDtoPolarion1597), _TDtoPolarion1597,
    TypeInfo(TDtoPolarion1596), _TDtoPolarion1596,
    TypeInfo(TDtoPolarion1604), _TDtoPolarion1604,
    TypeInfo(TPolarionExternallylinkedworkitemsListGetResponse), _TPolarionExternallylinkedworkitemsListGetResponse,
    TypeInfo(TDtoPolarion1611), _TDtoPolarion1611,
    TypeInfo(TDtoPolarion1609), _TDtoPolarion1609,
    TypeInfo(TPolarionExternallylinkedworkitemsListPostRequest), _TPolarionExternallylinkedworkitemsListPostRequest,
    TypeInfo(TDtoPolarion1608), _TDtoPolarion1608,
    TypeInfo(TDtoPolarion1614), _TDtoPolarion1614,
    TypeInfo(TPolarionExternallylinkedworkitemsListPostResponse), _TPolarionExternallylinkedworkitemsListPostResponse,
    TypeInfo(TDtoPolarion1626), _TDtoPolarion1626,
    TypeInfo(TDtoPolarion1624), _TDtoPolarion1624,
    TypeInfo(TPolarionExternallylinkedworkitemsSingleGetResponse), _TPolarionExternallylinkedworkitemsSingleGetResponse,
    TypeInfo(TDtoPolarion1618), _TDtoPolarion1618,
    TypeInfo(TDtoPolarion1645), _TDtoPolarion1645,
    TypeInfo(TDtoPolarion1649), _TDtoPolarion1649,
    TypeInfo(TDtoPolarion1643), _TDtoPolarion1643,
    TypeInfo(TDtoPolarion1658), _TDtoPolarion1658,
    TypeInfo(TPolarionFeatureselectionsListGetResponse), _TPolarionFeatureselectionsListGetResponse,
    TypeInfo(TDtoPolarion1634), _TDtoPolarion1634,
    TypeInfo(TDtoPolarion1635), _TDtoPolarion1635,
    TypeInfo(TDtoPolarion1676), _TDtoPolarion1676,
    TypeInfo(TDtoPolarion1680), _TDtoPolarion1680,
    TypeInfo(TDtoPolarion1674), _TDtoPolarion1674,
    TypeInfo(TPolarionFeatureselectionsSingleGetResponse), _TPolarionFeatureselectionsSingleGetResponse,
    TypeInfo(TDtoPolarion1662), _TDtoPolarion1662,
    TypeInfo(TDtoPolarion1666), _TDtoPolarion1666,
    TypeInfo(TDtoPolarion1692), _TDtoPolarion1692,
    TypeInfo(TDtoPolarion1691), _TDtoPolarion1691,
    TypeInfo(TDtoPolarion1714), _TDtoPolarion1714,
    TypeInfo(TDtoPolarion1712), _TDtoPolarion1712,
    TypeInfo(TDtoPolarion1708), _TDtoPolarion1708,
    TypeInfo(TDtoPolarion1700), _TDtoPolarion1700,
    TypeInfo(TDtoPolarion1728), _TDtoPolarion1728,
    TypeInfo(TDtoPolarion1726), _TDtoPolarion1726,
    TypeInfo(TDtoPolarion1722), _TDtoPolarion1722,
    TypeInfo(TDtoPolarion1733), _TDtoPolarion1733,
    TypeInfo(TDtoPolarion1731), _TDtoPolarion1731,
    TypeInfo(TDtoPolarion1690), _TDtoPolarion1690,
    TypeInfo(TDtoPolarion1739), _TDtoPolarion1739,
    TypeInfo(TDtoPolarion1737), _TDtoPolarion1737,
    TypeInfo(TDtoPolarion1734), _TDtoPolarion1734,
    TypeInfo(TDtoPolarion1689), _TDtoPolarion1689,
    TypeInfo(TPolarionFieldsMetadataActionResponseBody), _TPolarionFieldsMetadataActionResponseBody,
    TypeInfo(TDtoPolarion1699), _TDtoPolarion1699,
    TypeInfo(TDtoPolarion1697), _TDtoPolarion1697,
    TypeInfo(TDtoPolarion1694), _TDtoPolarion1694,
    TypeInfo(TDtoPolarion1696), _TDtoPolarion1696,
    TypeInfo(TDtoPolarion1704), _TDtoPolarion1704,
    TypeInfo(TDtoPolarion1707), _TDtoPolarion1707,
    TypeInfo(TDtoPolarion1705), _TDtoPolarion1705,
    TypeInfo(TDtoPolarion1711), _TDtoPolarion1711,
    TypeInfo(TDtoPolarion1718), _TDtoPolarion1718,
    TypeInfo(TDtoPolarion1721), _TDtoPolarion1721,
    TypeInfo(TDtoPolarion1719), _TDtoPolarion1719,
    TypeInfo(TDtoPolarion1725), _TDtoPolarion1725,
    TypeInfo(TDtoPolarion1730), _TDtoPolarion1730,
    TypeInfo(TDtoPolarion1736), _TDtoPolarion1736,
    TypeInfo(TDtoPolarion1742), _TDtoPolarion1742,
    TypeInfo(TDtoPolarion1741), _TDtoPolarion1741,
    TypeInfo(TPolarionGlobalrolesSingleGetResponse), _TPolarionGlobalrolesSingleGetResponse,
    TypeInfo(TDtoPolarion1761), _TDtoPolarion1761,
    TypeInfo(TDtoPolarion1759), _TDtoPolarion1759,
    TypeInfo(TDtoPolarion1768), _TDtoPolarion1768,
    TypeInfo(TPolarionIconsListGetResponse), _TPolarionIconsListGetResponse,
    TypeInfo(TDtoPolarion1753), _TDtoPolarion1753,
    TypeInfo(TDtoPolarion1770), _TDtoPolarion1770,
    TypeInfo(TPolarionIconsListPostRequest), _TPolarionIconsListPostRequest,
    TypeInfo(TDtoPolarion1773), _TDtoPolarion1773,
    TypeInfo(TPolarionIconsListPostResponse), _TPolarionIconsListPostResponse,
    TypeInfo(TDtoPolarion1785), _TDtoPolarion1785,
    TypeInfo(TDtoPolarion1783), _TDtoPolarion1783,
    TypeInfo(TPolarionIconsSingleGetResponse), _TPolarionIconsSingleGetResponse,
    TypeInfo(TDtoPolarion1777), _TDtoPolarion1777,
    TypeInfo(TPolarionImportTestResultsRequestBody), _TPolarionImportTestResultsRequestBody,
    TypeInfo(TDtoPolarion1794), _TDtoPolarion1794,
    TypeInfo(TDtoPolarion1793), _TDtoPolarion1793,
    TypeInfo(TDtoPolarion1795), _TDtoPolarion1795,
    TypeInfo(TDtoPolarion1803), _TDtoPolarion1803,
    TypeInfo(TDtoPolarion1792), _TDtoPolarion1792,
    TypeInfo(TDtoPolarion1809), _TDtoPolarion1809,
    TypeInfo(TPolarionJobsListGetResponse), _TPolarionJobsListGetResponse,
    TypeInfo(TDtoPolarion1846), _TDtoPolarion1846,
    TypeInfo(TDtoPolarion1844), _TDtoPolarion1844,
    TypeInfo(TDtoPolarion1855), _TDtoPolarion1855,
    TypeInfo(TDtoPolarion1864), _TDtoPolarion1864,
    TypeInfo(TDtoPolarion1840), _TDtoPolarion1840,
    TypeInfo(TPolarionJobsSingleGetResponse), _TPolarionJobsSingleGetResponse,
    TypeInfo(TDtoPolarion1814), _TDtoPolarion1814,
    TypeInfo(TDtoPolarion1817), _TDtoPolarion1817,
    TypeInfo(TDtoPolarion1815), _TDtoPolarion1815,
    TypeInfo(TDtoPolarion1826), _TDtoPolarion1826,
    TypeInfo(TDtoPolarion1835), _TDtoPolarion1835,
    TypeInfo(TDtoPolarion1843), _TDtoPolarion1843,
    TypeInfo(TDtoPolarion1899), _TDtoPolarion1899,
    TypeInfo(TDtoPolarion1897), _TDtoPolarion1897,
    TypeInfo(TDtoPolarion1907), _TDtoPolarion1907,
    TypeInfo(TDtoPolarion1915), _TDtoPolarion1915,
    TypeInfo(TDtoPolarion1893), _TDtoPolarion1893,
    TypeInfo(TPolarionJobsSinglePostResponse), _TPolarionJobsSinglePostResponse,
    TypeInfo(TDtoPolarion1873), _TDtoPolarion1873,
    TypeInfo(TDtoPolarion1876), _TDtoPolarion1876,
    TypeInfo(TDtoPolarion1874), _TDtoPolarion1874,
    TypeInfo(TDtoPolarion1884), _TDtoPolarion1884,
    TypeInfo(TDtoPolarion1892), _TDtoPolarion1892,
    TypeInfo(TDtoPolarion1896), _TDtoPolarion1896,
    TypeInfo(TDtoPolarion1933), _TDtoPolarion1933,
    TypeInfo(TDtoPolarion1942), _TDtoPolarion1942,
    TypeInfo(TDtoPolarion1931), _TDtoPolarion1931,
    TypeInfo(TDtoPolarion1956), _TDtoPolarion1956,
    TypeInfo(TPolarionLicenseAssignmentsListGetResponse), _TPolarionLicenseAssignmentsListGetResponse,
    TypeInfo(TDtoPolarion1917), _TDtoPolarion1917,
    TypeInfo(TDtoPolarion1918), _TDtoPolarion1918,
    TypeInfo(TDtoPolarion1959), _TDtoPolarion1959,
    TypeInfo(TDtoPolarion1958), _TDtoPolarion1958,
    TypeInfo(TPolarionLicenseAssignmentsListPatchRequest), _TPolarionLicenseAssignmentsListPatchRequest,
    TypeInfo(TDtoPolarion1990), _TDtoPolarion1990,
    TypeInfo(TDtoPolarion1999), _TDtoPolarion1999,
    TypeInfo(TDtoPolarion1988), _TDtoPolarion1988,
    TypeInfo(TPolarionLicenseAssignmentsSingleGetResponse), _TPolarionLicenseAssignmentsSingleGetResponse,
    TypeInfo(TDtoPolarion1966), _TDtoPolarion1966,
    TypeInfo(TDtoPolarion1975), _TDtoPolarion1975,
    TypeInfo(TDtoPolarion2014), _TDtoPolarion2014,
    TypeInfo(TPolarionLicenseSlotsListDeleteRequest), _TPolarionLicenseSlotsListDeleteRequest,
    TypeInfo(TDtoPolarion2024), _TDtoPolarion2024,
    TypeInfo(TDtoPolarion2022), _TDtoPolarion2022,
    TypeInfo(TDtoPolarion2031), _TDtoPolarion2031,
    TypeInfo(TPolarionLicenseSlotsListGetResponse), _TPolarionLicenseSlotsListGetResponse,
    TypeInfo(TDtoPolarion2016), _TDtoPolarion2016,
    TypeInfo(TDtoPolarion2037), _TDtoPolarion2037,
    TypeInfo(TDtoPolarion2035), _TDtoPolarion2035,
    TypeInfo(TPolarionLicenseSlotsListPostRequest), _TPolarionLicenseSlotsListPostRequest,
    TypeInfo(TDtoPolarion2034), _TDtoPolarion2034,
    TypeInfo(TDtoPolarion2040), _TDtoPolarion2040,
    TypeInfo(TPolarionLicenseSlotsListPostResponse), _TPolarionLicenseSlotsListPostResponse,
    TypeInfo(TDtoPolarion2052), _TDtoPolarion2052,
    TypeInfo(TDtoPolarion2050), _TDtoPolarion2050,
    TypeInfo(TPolarionLicenseSlotsSingleGetResponse), _TPolarionLicenseSlotsSingleGetResponse,
    TypeInfo(TDtoPolarion2044), _TDtoPolarion2044,
    TypeInfo(TDtoPolarion2104), _TDtoPolarion2104,
    TypeInfo(TDtoPolarion2106), _TDtoPolarion2106,
    TypeInfo(TDtoPolarion2108), _TDtoPolarion2108,
    TypeInfo(TDtoPolarion2102), _TDtoPolarion2102,
    TypeInfo(TDtoPolarion2094), _TDtoPolarion2094,
    TypeInfo(TDtoPolarion2115), _TDtoPolarion2115,
    TypeInfo(TDtoPolarion2078), _TDtoPolarion2078,
    TypeInfo(TPolarionLicenseSingleGetResponse), _TPolarionLicenseSingleGetResponse,
    TypeInfo(TDtoPolarion2062), _TDtoPolarion2062,
    TypeInfo(TDtoPolarion2064), _TDtoPolarion2064,
    TypeInfo(TDtoPolarion2066), _TDtoPolarion2066,
    TypeInfo(TDtoPolarion2061), _TDtoPolarion2061,
    TypeInfo(TDtoPolarion2060), _TDtoPolarion2060,
    TypeInfo(TDtoPolarion2067), _TDtoPolarion2067,
    TypeInfo(TDtoPolarion2082), _TDtoPolarion2082,
    TypeInfo(TDtoPolarion2084), _TDtoPolarion2084,
    TypeInfo(TDtoPolarion2086), _TDtoPolarion2086,
    TypeInfo(TDtoPolarion2089), _TDtoPolarion2089,
    TypeInfo(TDtoPolarion2091), _TDtoPolarion2091,
    TypeInfo(TDtoPolarion2093), _TDtoPolarion2093,
    TypeInfo(TDtoPolarion2087), _TDtoPolarion2087,
    TypeInfo(TDtoPolarion2097), _TDtoPolarion2097,
    TypeInfo(TDtoPolarion2099), _TDtoPolarion2099,
    TypeInfo(TDtoPolarion2101), _TDtoPolarion2101,
    TypeInfo(TDtoPolarion2144), _TDtoPolarion2144,
    TypeInfo(TDtoPolarion2138), _TDtoPolarion2138,
    TypeInfo(TPolarionLicenseSinglePatchRequest), _TPolarionLicenseSinglePatchRequest,
    TypeInfo(TDtoPolarion2133), _TDtoPolarion2133,
    TypeInfo(TDtoPolarion2150), _TDtoPolarion2150,
    TypeInfo(TPolarionLinkedoslcresourcesListDeleteRequest), _TPolarionLinkedoslcresourcesListDeleteRequest,
    TypeInfo(TDtoPolarion2159), _TDtoPolarion2159,
    TypeInfo(TDtoPolarion2157), _TDtoPolarion2157,
    TypeInfo(TPolarionLinkedoslcresourcesListGetResponse), _TPolarionLinkedoslcresourcesListGetResponse,
    TypeInfo(TDtoPolarion2152), _TDtoPolarion2152,
    TypeInfo(TDtoPolarion2170), _TDtoPolarion2170,
    TypeInfo(TDtoPolarion2168), _TDtoPolarion2168,
    TypeInfo(TPolarionLinkedoslcresourcesListPostRequest), _TPolarionLinkedoslcresourcesListPostRequest,
    TypeInfo(TDtoPolarion2167), _TDtoPolarion2167,
    TypeInfo(TDtoPolarion2172), _TDtoPolarion2172,
    TypeInfo(TPolarionLinkedoslcresourcesListPostResponse), _TPolarionLinkedoslcresourcesListPostResponse,
    TypeInfo(TDtoPolarion2174), _TDtoPolarion2174,
    TypeInfo(TPolarionLinkedworkitemsListDeleteRequest), _TPolarionLinkedworkitemsListDeleteRequest,
    TypeInfo(TDtoPolarion2190), _TDtoPolarion2190,
    TypeInfo(TDtoPolarion2196), _TDtoPolarion2196,
    TypeInfo(TDtoPolarion2188), _TDtoPolarion2188,
    TypeInfo(TDtoPolarion2207), _TDtoPolarion2207,
    TypeInfo(TPolarionLinkedworkitemsListGetResponse), _TPolarionLinkedworkitemsListGetResponse,
    TypeInfo(TDtoPolarion2177), _TDtoPolarion2177,
    TypeInfo(TDtoPolarion2178), _TDtoPolarion2178,
    TypeInfo(TDtoPolarion2220), _TDtoPolarion2220,
    TypeInfo(TDtoPolarion2224), _TDtoPolarion2224,
    TypeInfo(TDtoPolarion2218), _TDtoPolarion2218,
    TypeInfo(TPolarionLinkedworkitemsListPostRequest), _TPolarionLinkedworkitemsListPostRequest,
    TypeInfo(TDtoPolarion2211), _TDtoPolarion2211,
    TypeInfo(TDtoPolarion2215), _TDtoPolarion2215,
    TypeInfo(TDtoPolarion2229), _TDtoPolarion2229,
    TypeInfo(TPolarionLinkedworkitemsListPostResponse), _TPolarionLinkedworkitemsListPostResponse,
    TypeInfo(TDtoPolarion2251), _TDtoPolarion2251,
    TypeInfo(TDtoPolarion2257), _TDtoPolarion2257,
    TypeInfo(TDtoPolarion2249), _TDtoPolarion2249,
    TypeInfo(TPolarionLinkedworkitemsSingleGetResponse), _TPolarionLinkedworkitemsSingleGetResponse,
    TypeInfo(TDtoPolarion2233), _TDtoPolarion2233,
    TypeInfo(TDtoPolarion2239), _TDtoPolarion2239,
    TypeInfo(TDtoPolarion2272), _TDtoPolarion2272,
    TypeInfo(TDtoPolarion2270), _TDtoPolarion2270,
    TypeInfo(TPolarionLinkedworkitemsSinglePatchRequest), _TPolarionLinkedworkitemsSinglePatchRequest,
    TypeInfo(TDtoPolarion2269), _TDtoPolarion2269,
    TypeInfo(TPolarionMergeDocumentRequestBody), _TPolarionMergeDocumentRequestBody,
    TypeInfo(TDtoPolarion2287), _TDtoPolarion2287,
    TypeInfo(TDtoPolarion2285), _TDtoPolarion2285,
    TypeInfo(TDtoPolarion2281), _TDtoPolarion2281,
    TypeInfo(TPolarionMetadataSingleGetResponse), _TPolarionMetadataSingleGetResponse,
    TypeInfo(TDtoPolarion2275), _TDtoPolarion2275,
    TypeInfo(TDtoPolarion2274), _TDtoPolarion2274,
    TypeInfo(TDtoPolarion2284), _TDtoPolarion2284,
    TypeInfo(TPolarionMoveDocumentPartRequestBody), _TPolarionMoveDocumentPartRequestBody,
    TypeInfo(TPolarionMoveProjectRequestBody), _TPolarionMoveProjectRequestBody,
    TypeInfo(TPolarionMoveWorkItemToDocumentRequestBody), _TPolarionMoveWorkItemToDocumentRequestBody,
    TypeInfo(TDtoPolarion2315), _TDtoPolarion2315,
    TypeInfo(TDtoPolarion2321), _TDtoPolarion2321,
    TypeInfo(TDtoPolarion2327), _TDtoPolarion2327,
    TypeInfo(TDtoPolarion2313), _TDtoPolarion2313,
    TypeInfo(TDtoPolarion2333), _TDtoPolarion2333,
    TypeInfo(TPolarionPageAttachmentsListGetResponse), _TPolarionPageAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion2296), _TDtoPolarion2296,
    TypeInfo(TDtoPolarion2302), _TDtoPolarion2302,
    TypeInfo(TDtoPolarion2308), _TDtoPolarion2308,
    TypeInfo(TDtoPolarion2340), _TDtoPolarion2340,
    TypeInfo(TDtoPolarion2338), _TDtoPolarion2338,
    TypeInfo(TPolarionPageAttachmentsListPostRequest), _TPolarionPageAttachmentsListPostRequest,
    TypeInfo(TDtoPolarion2337), _TDtoPolarion2337,
    TypeInfo(TDtoPolarion2346), _TDtoPolarion2346,
    TypeInfo(TDtoPolarion2344), _TDtoPolarion2344,
    TypeInfo(TPolarionPageAttachmentsListPostResponse), _TPolarionPageAttachmentsListPostResponse,
    TypeInfo(TDtoPolarion2343), _TDtoPolarion2343,
    TypeInfo(TDtoPolarion2368), _TDtoPolarion2368,
    TypeInfo(TDtoPolarion2374), _TDtoPolarion2374,
    TypeInfo(TDtoPolarion2380), _TDtoPolarion2380,
    TypeInfo(TDtoPolarion2366), _TDtoPolarion2366,
    TypeInfo(TPolarionPageAttachmentsSingleGetResponse), _TPolarionPageAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion2349), _TDtoPolarion2349,
    TypeInfo(TDtoPolarion2355), _TDtoPolarion2355,
    TypeInfo(TDtoPolarion2361), _TDtoPolarion2361,
    TypeInfo(TDtoPolarion2391), _TDtoPolarion2391,
    TypeInfo(TDtoPolarion2389), _TDtoPolarion2389,
    TypeInfo(TPolarionPageAttachmentsSinglePatchRequest), _TPolarionPageAttachmentsSinglePatchRequest,
    TypeInfo(TDtoPolarion2388), _TDtoPolarion2388,
    TypeInfo(TDtoPolarion2425), _TDtoPolarion2425,
    TypeInfo(TDtoPolarion2437), _TDtoPolarion2437,
    TypeInfo(TDtoPolarion2422), _TDtoPolarion2422,
    TypeInfo(TDtoPolarion2453), _TDtoPolarion2453,
    TypeInfo(TPolarionPageCommentsListGetResponse), _TPolarionPageCommentsListGetResponse,
    TypeInfo(TDtoPolarion2395), _TDtoPolarion2395,
    TypeInfo(TDtoPolarion2407), _TDtoPolarion2407,
    TypeInfo(TDtoPolarion2473), _TDtoPolarion2473,
    TypeInfo(TDtoPolarion2480), _TDtoPolarion2480,
    TypeInfo(TDtoPolarion2470), _TDtoPolarion2470,
    TypeInfo(TPolarionPageCommentsListPostRequest), _TPolarionPageCommentsListPostRequest,
    TypeInfo(TDtoPolarion2458), _TDtoPolarion2458,
    TypeInfo(TDtoPolarion2465), _TDtoPolarion2465,
    TypeInfo(TDtoPolarion2487), _TDtoPolarion2487,
    TypeInfo(TPolarionPageCommentsListPostResponse), _TPolarionPageCommentsListPostResponse,
    TypeInfo(TDtoPolarion2522), _TDtoPolarion2522,
    TypeInfo(TDtoPolarion2534), _TDtoPolarion2534,
    TypeInfo(TDtoPolarion2519), _TDtoPolarion2519,
    TypeInfo(TPolarionPageCommentsSingleGetResponse), _TPolarionPageCommentsSingleGetResponse,
    TypeInfo(TDtoPolarion2492), _TDtoPolarion2492,
    TypeInfo(TDtoPolarion2504), _TDtoPolarion2504,
    TypeInfo(TDtoPolarion2555), _TDtoPolarion2555,
    TypeInfo(TDtoPolarion2553), _TDtoPolarion2553,
    TypeInfo(TPolarionPageCommentsSinglePatchRequest), _TPolarionPageCommentsSinglePatchRequest,
    TypeInfo(TDtoPolarion2552), _TDtoPolarion2552,
    TypeInfo(TDtoPolarion2580), _TDtoPolarion2580,
    TypeInfo(TDtoPolarion2595), _TDtoPolarion2595,
    TypeInfo(TDtoPolarion2577), _TDtoPolarion2577,
    TypeInfo(TDtoPolarion2614), _TDtoPolarion2614,
    TypeInfo(TPolarionPagesListGetResponse), _TPolarionPagesListGetResponse,
    TypeInfo(TDtoPolarion2557), _TDtoPolarion2557,
    TypeInfo(TDtoPolarion2559), _TDtoPolarion2559,
    TypeInfo(TDtoPolarion2625), _TDtoPolarion2625,
    TypeInfo(TDtoPolarion2630), _TDtoPolarion2630,
    TypeInfo(TDtoPolarion2622), _TDtoPolarion2622,
    TypeInfo(TPolarionPagesListPostRequest), _TPolarionPagesListPostRequest,
    TypeInfo(TDtoPolarion2617), _TDtoPolarion2617,
    TypeInfo(TDtoPolarion2619), _TDtoPolarion2619,
    TypeInfo(TDtoPolarion2635), _TDtoPolarion2635,
    TypeInfo(TPolarionPagesListPostResponse), _TPolarionPagesListPostResponse,
    TypeInfo(TDtoPolarion2676), _TDtoPolarion2676,
    TypeInfo(TDtoPolarion2691), _TDtoPolarion2691,
    TypeInfo(TDtoPolarion2673), _TDtoPolarion2673,
    TypeInfo(TPolarionPagesSingleGetResponse), _TPolarionPagesSingleGetResponse,
    TypeInfo(TDtoPolarion2640), _TDtoPolarion2640,
    TypeInfo(TDtoPolarion2655), _TDtoPolarion2655,
    TypeInfo(TDtoPolarion2719), _TDtoPolarion2719,
    TypeInfo(TDtoPolarion2724), _TDtoPolarion2724,
    TypeInfo(TDtoPolarion2716), _TDtoPolarion2716,
    TypeInfo(TPolarionPagesSinglePatchRequest), _TPolarionPagesSinglePatchRequest,
    TypeInfo(TDtoPolarion2711), _TDtoPolarion2711,
    TypeInfo(TDtoPolarion2713), _TDtoPolarion2713,
    TypeInfo(TPolarionPatchDocumentAttachmentsRequestBody), _TPolarionPatchDocumentAttachmentsRequestBody,
    TypeInfo(TPolarionPatchPageAttachmentsRequestBody), _TPolarionPatchPageAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2732), _TDtoPolarion2732,
    TypeInfo(TDtoPolarion2730), _TDtoPolarion2730,
    TypeInfo(TPolarionTestrecordAttachmentsSinglePatchRequest), _TPolarionTestrecordAttachmentsSinglePatchRequest,
    TypeInfo(TPolarionPatchTestRecordAttachmentsRequestBody), _TPolarionPatchTestRecordAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2729), _TDtoPolarion2729,
    TypeInfo(TDtoPolarion2738), _TDtoPolarion2738,
    TypeInfo(TDtoPolarion2736), _TDtoPolarion2736,
    TypeInfo(TPolarionTestrunAttachmentsSinglePatchRequest), _TPolarionTestrunAttachmentsSinglePatchRequest,
    TypeInfo(TPolarionPatchTestRunAttachmentsRequestBody), _TPolarionPatchTestRunAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2735), _TDtoPolarion2735,
    TypeInfo(TDtoPolarion2744), _TDtoPolarion2744,
    TypeInfo(TDtoPolarion2742), _TDtoPolarion2742,
    TypeInfo(TPolarionTeststepresultAttachmentsSinglePatchRequest), _TPolarionTeststepresultAttachmentsSinglePatchRequest,
    TypeInfo(TPolarionPatchTestStepResultAttachmentsRequestBody), _TPolarionPatchTestStepResultAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2741), _TDtoPolarion2741,
    TypeInfo(TDtoPolarion2750), _TDtoPolarion2750,
    TypeInfo(TDtoPolarion2748), _TDtoPolarion2748,
    TypeInfo(TPolarionWorkitemAttachmentsSinglePatchRequest), _TPolarionWorkitemAttachmentsSinglePatchRequest,
    TypeInfo(TPolarionPatchWorkItemAttachmentsRequestBody), _TPolarionPatchWorkItemAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2747), _TDtoPolarion2747,
    TypeInfo(TDtoPolarion2752), _TDtoPolarion2752,
    TypeInfo(TPolarionPlansListDeleteRequest), _TPolarionPlansListDeleteRequest,
    TypeInfo(TDtoPolarion2779), _TDtoPolarion2779,
    TypeInfo(TPolarionPlansListGetResponse), _TPolarionPlansListGetResponse,
    TypeInfo(TDtoPolarion2754), _TDtoPolarion2754,
    TypeInfo(TDtoPolarion2757), _TDtoPolarion2757,
    TypeInfo(TDtoPolarion2773), _TDtoPolarion2773,
    TypeInfo(TDtoPolarion2798), _TDtoPolarion2798,
    TypeInfo(TDtoPolarion2810), _TDtoPolarion2810,
    TypeInfo(TDtoPolarion2794), _TDtoPolarion2794,
    TypeInfo(TPolarionPlansListPostRequest), _TPolarionPlansListPostRequest,
    TypeInfo(TDtoPolarion2782), _TDtoPolarion2782,
    TypeInfo(TDtoPolarion2785), _TDtoPolarion2785,
    TypeInfo(TDtoPolarion2824), _TDtoPolarion2824,
    TypeInfo(TDtoPolarion2822), _TDtoPolarion2822,
    TypeInfo(TPolarionPlansListPostResponse), _TPolarionPlansListPostResponse,
    TypeInfo(TDtoPolarion2821), _TDtoPolarion2821,
    TypeInfo(TPolarionPlansSingleGetResponse), _TPolarionPlansSingleGetResponse,
    TypeInfo(TDtoPolarion2829), _TDtoPolarion2829,
    TypeInfo(TDtoPolarion2847), _TDtoPolarion2847,
    TypeInfo(TDtoPolarion2863), _TDtoPolarion2863,
    TypeInfo(TDtoPolarion2884), _TDtoPolarion2884,
    TypeInfo(TDtoPolarion2894), _TDtoPolarion2894,
    TypeInfo(TDtoPolarion2880), _TDtoPolarion2880,
    TypeInfo(TPolarionPlansSinglePatchRequest), _TPolarionPlansSinglePatchRequest,
    TypeInfo(TDtoPolarion2870), _TDtoPolarion2870,
    TypeInfo(TDtoPolarion2873), _TDtoPolarion2873,
    TypeInfo(TPolarionPostDocumentAttachmentsRequestBody), _TPolarionPostDocumentAttachmentsRequestBody,
    TypeInfo(TPolarionPostIconsRequestBody), _TPolarionPostIconsRequestBody,
    TypeInfo(TPolarionPostImportActionRequestBody), _TPolarionPostImportActionRequestBody,
    TypeInfo(TPolarionPostPageAttachmentsRequestBody), _TPolarionPostPageAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2906), _TDtoPolarion2906,
    TypeInfo(TDtoPolarion2904), _TDtoPolarion2904,
    TypeInfo(TPolarionTestrecordAttachmentsListPostRequest), _TPolarionTestrecordAttachmentsListPostRequest,
    TypeInfo(TPolarionPostTestRecordAttachmentsRequestBody), _TPolarionPostTestRecordAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2903), _TDtoPolarion2903,
    TypeInfo(TDtoPolarion2912), _TDtoPolarion2912,
    TypeInfo(TDtoPolarion2910), _TDtoPolarion2910,
    TypeInfo(TPolarionTestrunAttachmentsListPostRequest), _TPolarionTestrunAttachmentsListPostRequest,
    TypeInfo(TPolarionPostTestRunAttachmentsRequestBody), _TPolarionPostTestRunAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2909), _TDtoPolarion2909,
    TypeInfo(TDtoPolarion2918), _TDtoPolarion2918,
    TypeInfo(TDtoPolarion2916), _TDtoPolarion2916,
    TypeInfo(TPolarionTeststepresultAttachmentsListPostRequest), _TPolarionTeststepresultAttachmentsListPostRequest,
    TypeInfo(TPolarionPostTestStepResultAttachmentsRequestBody), _TPolarionPostTestStepResultAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2915), _TDtoPolarion2915,
    TypeInfo(TDtoPolarion2924), _TDtoPolarion2924,
    TypeInfo(TDtoPolarion2922), _TDtoPolarion2922,
    TypeInfo(TPolarionWorkitemAttachmentsListPostRequest), _TPolarionWorkitemAttachmentsListPostRequest,
    TypeInfo(TPolarionPostWorkItemAttachmentsRequestBody), _TPolarionPostWorkItemAttachmentsRequestBody,
    TypeInfo(TDtoPolarion2921), _TDtoPolarion2921,
    TypeInfo(TDtoPolarion2937), _TDtoPolarion2937,
    TypeInfo(TPolarionProjectsListGetResponse), _TPolarionProjectsListGetResponse,
    TypeInfo(TDtoPolarion2926), _TDtoPolarion2926,
    TypeInfo(TDtoPolarion2928), _TDtoPolarion2928,
    TypeInfo(TPolarionProjectsSingleGetResponse), _TPolarionProjectsSingleGetResponse,
    TypeInfo(TDtoPolarion2942), _TDtoPolarion2942,
    TypeInfo(TDtoPolarion2947), _TDtoPolarion2947,
    TypeInfo(TDtoPolarion2968), _TDtoPolarion2968,
    TypeInfo(TDtoPolarion2973), _TDtoPolarion2973,
    TypeInfo(TDtoPolarion2965), _TDtoPolarion2965,
    TypeInfo(TPolarionProjectsSinglePatchRequest), _TPolarionProjectsSinglePatchRequest,
    TypeInfo(TDtoPolarion2957), _TDtoPolarion2957,
    TypeInfo(TDtoPolarion2962), _TDtoPolarion2962,
    TypeInfo(TDtoPolarion2985), _TDtoPolarion2985,
    TypeInfo(TDtoPolarion2983), _TDtoPolarion2983,
    TypeInfo(TDtoPolarion2992), _TDtoPolarion2992,
    TypeInfo(TPolarionProjecttemplatesListGetResponse), _TPolarionProjecttemplatesListGetResponse,
    TypeInfo(TDtoPolarion2977), _TDtoPolarion2977,
    TypeInfo(TPolarionRelationshipDataBody), _TPolarionRelationshipDataBody,
    TypeInfo(TPolarionRelationshipDataListRequest), _TPolarionRelationshipDataListRequest,
    TypeInfo(TPolarionRelationshipDataListResponse), _TPolarionRelationshipDataListResponse,
    TypeInfo(TPolarionRelationshipDataSingleRequest), _TPolarionRelationshipDataSingleRequest,
    TypeInfo(TPolarionRelationshipDataSingleResponse), _TPolarionRelationshipDataSingleResponse,
    TypeInfo(TDtoPolarion2995), _TDtoPolarion2995,
    TypeInfo(TPolarionRelationshipsListDeleteRequest), _TPolarionRelationshipsListDeleteRequest,
    TypeInfo(TPolarionResourceReference), _TPolarionResourceReference,
    TypeInfo(TPolarionResourceQueryContext), _TPolarionResourceQueryContext,
    TypeInfo(TPolarionReuseCollectionRequestBody), _TPolarionReuseCollectionRequestBody,
    TypeInfo(TDtoPolarion3010), _TDtoPolarion3010,
    TypeInfo(TPolarionRevisionsListGetResponse), _TPolarionRevisionsListGetResponse,
    TypeInfo(TDtoPolarion2997), _TDtoPolarion2997,
    TypeInfo(TDtoPolarion3001), _TDtoPolarion3001,
    TypeInfo(TPolarionRevisionsSingleGetResponse), _TPolarionRevisionsSingleGetResponse,
    TypeInfo(TDtoPolarion3014), _TDtoPolarion3014,
    TypeInfo(TDtoPolarion3018), _TDtoPolarion3018,
    TypeInfo(TPolarionSetLicenseRequestBody), _TPolarionSetLicenseRequestBody,
    TypeInfo(TPolarionSparseFields), _TPolarionSparseFields,
    TypeInfo(TDtoPolarion3028), _TDtoPolarion3028,
    TypeInfo(TPolarionTestparameterDefinitionsListDeleteRequest), _TPolarionTestparameterDefinitionsListDeleteRequest,
    TypeInfo(TDtoPolarion3038), _TDtoPolarion3038,
    TypeInfo(TDtoPolarion3036), _TDtoPolarion3036,
    TypeInfo(TDtoPolarion3045), _TDtoPolarion3045,
    TypeInfo(TPolarionTestparameterDefinitionsListGetResponse), _TPolarionTestparameterDefinitionsListGetResponse,
    TypeInfo(TDtoPolarion3030), _TDtoPolarion3030,
    TypeInfo(TDtoPolarion3052), _TDtoPolarion3052,
    TypeInfo(TDtoPolarion3050), _TDtoPolarion3050,
    TypeInfo(TPolarionTestparameterDefinitionsListPostRequest), _TPolarionTestparameterDefinitionsListPostRequest,
    TypeInfo(TDtoPolarion3049), _TDtoPolarion3049,
    TypeInfo(TDtoPolarion3055), _TDtoPolarion3055,
    TypeInfo(TPolarionTestparameterDefinitionsListPostResponse), _TPolarionTestparameterDefinitionsListPostResponse,
    TypeInfo(TDtoPolarion3067), _TDtoPolarion3067,
    TypeInfo(TDtoPolarion3065), _TDtoPolarion3065,
    TypeInfo(TPolarionTestparameterDefinitionsSingleGetResponse), _TPolarionTestparameterDefinitionsSingleGetResponse,
    TypeInfo(TDtoPolarion3059), _TDtoPolarion3059,
    TypeInfo(TDtoPolarion3075), _TDtoPolarion3075,
    TypeInfo(TPolarionTestparametersListDeleteRequest), _TPolarionTestparametersListDeleteRequest,
    TypeInfo(TPolarionTestparametersListGetResponse), _TPolarionTestparametersListGetResponse,
    TypeInfo(TDtoPolarion3077), _TDtoPolarion3077,
    TypeInfo(TDtoPolarion3078), _TDtoPolarion3078,
    TypeInfo(TDtoPolarion3093), _TDtoPolarion3093,
    TypeInfo(TDtoPolarion3091), _TDtoPolarion3091,
    TypeInfo(TPolarionTestparametersListPostRequest), _TPolarionTestparametersListPostRequest,
    TypeInfo(TDtoPolarion3090), _TDtoPolarion3090,
    TypeInfo(TDtoPolarion3096), _TDtoPolarion3096,
    TypeInfo(TPolarionTestparametersListPostResponse), _TPolarionTestparametersListPostResponse,
    TypeInfo(TPolarionTestparametersSingleGetResponse), _TPolarionTestparametersSingleGetResponse,
    TypeInfo(TDtoPolarion3100), _TDtoPolarion3100,
    TypeInfo(TDtoPolarion3104), _TDtoPolarion3104,
    TypeInfo(TDtoPolarion3114), _TDtoPolarion3114,
    TypeInfo(TPolarionTestrecordAttachmentsListDeleteRequest), _TPolarionTestrecordAttachmentsListDeleteRequest,
    TypeInfo(TPolarionTestrecordAttachmentsListGetResponse), _TPolarionTestrecordAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion3117), _TDtoPolarion3117,
    TypeInfo(TDtoPolarion3123), _TDtoPolarion3123,
    TypeInfo(TDtoPolarion3129), _TDtoPolarion3129,
    TypeInfo(TDtoPolarion3141), _TDtoPolarion3141,
    TypeInfo(TDtoPolarion3139), _TDtoPolarion3139,
    TypeInfo(TPolarionTestrecordAttachmentsListPostResponse), _TPolarionTestrecordAttachmentsListPostResponse,
    TypeInfo(TDtoPolarion3138), _TDtoPolarion3138,
    TypeInfo(TPolarionTestrecordAttachmentsSingleGetResponse), _TPolarionTestrecordAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion3144), _TDtoPolarion3144,
    TypeInfo(TDtoPolarion3150), _TDtoPolarion3150,
    TypeInfo(TDtoPolarion3156), _TDtoPolarion3156,
    TypeInfo(TPolarionTestrecordsListGetResponse), _TPolarionTestrecordsListGetResponse,
    TypeInfo(TDtoPolarion3163), _TDtoPolarion3163,
    TypeInfo(TDtoPolarion3165), _TDtoPolarion3165,
    TypeInfo(TDtoPolarion3190), _TDtoPolarion3190,
    TypeInfo(TDtoPolarion3197), _TDtoPolarion3197,
    TypeInfo(TDtoPolarion3187), _TDtoPolarion3187,
    TypeInfo(TPolarionTestrecordsListPatchRequest), _TPolarionTestrecordsListPatchRequest,
    TypeInfo(TDtoPolarion3180), _TDtoPolarion3180,
    TypeInfo(TDtoPolarion3182), _TDtoPolarion3182,
    TypeInfo(TDtoPolarion3224), _TDtoPolarion3224,
    TypeInfo(TDtoPolarion3233), _TDtoPolarion3233,
    TypeInfo(TDtoPolarion3221), _TDtoPolarion3221,
    TypeInfo(TPolarionTestrecordsListPostRequest), _TPolarionTestrecordsListPostRequest,
    TypeInfo(TDtoPolarion3205), _TDtoPolarion3205,
    TypeInfo(TDtoPolarion3214), _TDtoPolarion3214,
    TypeInfo(TDtoPolarion3242), _TDtoPolarion3242,
    TypeInfo(TPolarionTestrecordsListPostResponse), _TPolarionTestrecordsListPostResponse,
    TypeInfo(TPolarionTestrecordsSingleGetResponse), _TPolarionTestrecordsSingleGetResponse,
    TypeInfo(TDtoPolarion3247), _TDtoPolarion3247,
    TypeInfo(TDtoPolarion3256), _TDtoPolarion3256,
    TypeInfo(TDtoPolarion3287), _TDtoPolarion3287,
    TypeInfo(TDtoPolarion3294), _TDtoPolarion3294,
    TypeInfo(TDtoPolarion3284), _TDtoPolarion3284,
    TypeInfo(TPolarionTestrecordsSinglePatchRequest), _TPolarionTestrecordsSinglePatchRequest,
    TypeInfo(TDtoPolarion3272), _TDtoPolarion3272,
    TypeInfo(TDtoPolarion3279), _TDtoPolarion3279,
    TypeInfo(TDtoPolarion3300), _TDtoPolarion3300,
    TypeInfo(TPolarionTestrunAttachmentsListDeleteRequest), _TPolarionTestrunAttachmentsListDeleteRequest,
    TypeInfo(TPolarionTestrunAttachmentsListGetResponse), _TPolarionTestrunAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion3303), _TDtoPolarion3303,
    TypeInfo(TDtoPolarion3309), _TDtoPolarion3309,
    TypeInfo(TDtoPolarion3315), _TDtoPolarion3315,
    TypeInfo(TPolarionTestrunAttachmentsListPostResponse), _TPolarionTestrunAttachmentsListPostResponse,
    TypeInfo(TDtoPolarion3324), _TDtoPolarion3324,
    TypeInfo(TPolarionTestrunAttachmentsSingleGetResponse), _TPolarionTestrunAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion3327), _TDtoPolarion3327,
    TypeInfo(TDtoPolarion3333), _TDtoPolarion3333,
    TypeInfo(TDtoPolarion3339), _TDtoPolarion3339,
    TypeInfo(TPolarionTestrunCommentsListGetResponse), _TPolarionTestrunCommentsListGetResponse,
    TypeInfo(TDtoPolarion3346), _TDtoPolarion3346,
    TypeInfo(TDtoPolarion3358), _TDtoPolarion3358,
    TypeInfo(TDtoPolarion3380), _TDtoPolarion3380,
    TypeInfo(TDtoPolarion3378), _TDtoPolarion3378,
    TypeInfo(TPolarionTestrunCommentsListPatchRequest), _TPolarionTestrunCommentsListPatchRequest,
    TypeInfo(TDtoPolarion3377), _TDtoPolarion3377,
    TypeInfo(TDtoPolarion3397), _TDtoPolarion3397,
    TypeInfo(TDtoPolarion3404), _TDtoPolarion3404,
    TypeInfo(TDtoPolarion3394), _TDtoPolarion3394,
    TypeInfo(TPolarionTestrunCommentsListPostRequest), _TPolarionTestrunCommentsListPostRequest,
    TypeInfo(TDtoPolarion3382), _TDtoPolarion3382,
    TypeInfo(TDtoPolarion3389), _TDtoPolarion3389,
    TypeInfo(TPolarionTestrunCommentsListPostResponse), _TPolarionTestrunCommentsListPostResponse,
    TypeInfo(TPolarionTestrunCommentsSingleGetResponse), _TPolarionTestrunCommentsSingleGetResponse,
    TypeInfo(TDtoPolarion3414), _TDtoPolarion3414,
    TypeInfo(TDtoPolarion3426), _TDtoPolarion3426,
    TypeInfo(TDtoPolarion3447), _TDtoPolarion3447,
    TypeInfo(TDtoPolarion3445), _TDtoPolarion3445,
    TypeInfo(TPolarionTestrunCommentsSinglePatchRequest), _TPolarionTestrunCommentsSinglePatchRequest,
    TypeInfo(TDtoPolarion3444), _TDtoPolarion3444,
    TypeInfo(TDtoPolarion3449), _TDtoPolarion3449,
    TypeInfo(TPolarionTestrunsListDeleteRequest), _TPolarionTestrunsListDeleteRequest,
    TypeInfo(TDtoPolarion3474), _TDtoPolarion3474,
    TypeInfo(TPolarionTestrunsListGetResponse), _TPolarionTestrunsListGetResponse,
    TypeInfo(TDtoPolarion3451), _TDtoPolarion3451,
    TypeInfo(TDtoPolarion3453), _TDtoPolarion3453,
    TypeInfo(TDtoPolarion3468), _TDtoPolarion3468,
    TypeInfo(TDtoPolarion3489), _TDtoPolarion3489,
    TypeInfo(TDtoPolarion3498), _TDtoPolarion3498,
    TypeInfo(TDtoPolarion3486), _TDtoPolarion3486,
    TypeInfo(TPolarionTestrunsListPatchRequest), _TPolarionTestrunsListPatchRequest,
    TypeInfo(TDtoPolarion3477), _TDtoPolarion3477,
    TypeInfo(TDtoPolarion3479), _TDtoPolarion3479,
    TypeInfo(TDtoPolarion3520), _TDtoPolarion3520,
    TypeInfo(TDtoPolarion3531), _TDtoPolarion3531,
    TypeInfo(TDtoPolarion3517), _TDtoPolarion3517,
    TypeInfo(TPolarionTestrunsListPostRequest), _TPolarionTestrunsListPostRequest,
    TypeInfo(TDtoPolarion3506), _TDtoPolarion3506,
    TypeInfo(TDtoPolarion3508), _TDtoPolarion3508,
    TypeInfo(TPolarionTestrunsListPostResponse), _TPolarionTestrunsListPostResponse,
    TypeInfo(TDtoPolarion3542), _TDtoPolarion3542,
    TypeInfo(TPolarionTestrunsSingleGetResponse), _TPolarionTestrunsSingleGetResponse,
    TypeInfo(TDtoPolarion3546), _TDtoPolarion3546,
    TypeInfo(TDtoPolarion3562), _TDtoPolarion3562,
    TypeInfo(TDtoPolarion3577), _TDtoPolarion3577,
    TypeInfo(TDtoPolarion3605), _TDtoPolarion3605,
    TypeInfo(TDtoPolarion3614), _TDtoPolarion3614,
    TypeInfo(TDtoPolarion3602), _TDtoPolarion3602,
    TypeInfo(TPolarionTestrunsSinglePatchRequest), _TPolarionTestrunsSinglePatchRequest,
    TypeInfo(TDtoPolarion3586), _TDtoPolarion3586,
    TypeInfo(TDtoPolarion3595), _TDtoPolarion3595,
    TypeInfo(TPolarionTeststepResultsListGetResponse), _TPolarionTeststepResultsListGetResponse,
    TypeInfo(TDtoPolarion3622), _TDtoPolarion3622,
    TypeInfo(TDtoPolarion3624), _TDtoPolarion3624,
    TypeInfo(TDtoPolarion3642), _TDtoPolarion3642,
    TypeInfo(TDtoPolarion3639), _TDtoPolarion3639,
    TypeInfo(TPolarionTeststepResultsListPatchRequest), _TPolarionTeststepResultsListPatchRequest,
    TypeInfo(TDtoPolarion3637), _TDtoPolarion3637,
    TypeInfo(TDtoPolarion3652), _TDtoPolarion3652,
    TypeInfo(TDtoPolarion3649), _TDtoPolarion3649,
    TypeInfo(TPolarionTeststepResultsListPostRequest), _TPolarionTeststepResultsListPostRequest,
    TypeInfo(TDtoPolarion3647), _TDtoPolarion3647,
    TypeInfo(TPolarionTeststepResultsListPostResponse), _TPolarionTeststepResultsListPostResponse,
    TypeInfo(TPolarionTeststepResultsSingleGetResponse), _TPolarionTeststepResultsSingleGetResponse,
    TypeInfo(TDtoPolarion3659), _TDtoPolarion3659,
    TypeInfo(TDtoPolarion3664), _TDtoPolarion3664,
    TypeInfo(TDtoPolarion3681), _TDtoPolarion3681,
    TypeInfo(TDtoPolarion3678), _TDtoPolarion3678,
    TypeInfo(TPolarionTeststepResultsSinglePatchRequest), _TPolarionTeststepResultsSinglePatchRequest,
    TypeInfo(TDtoPolarion3676), _TDtoPolarion3676,
    TypeInfo(TDtoPolarion3684), _TDtoPolarion3684,
    TypeInfo(TPolarionTeststepresultAttachmentsListDeleteRequest), _TPolarionTeststepresultAttachmentsListDeleteRequest,
    TypeInfo(TPolarionTeststepresultAttachmentsListGetResponse), _TPolarionTeststepresultAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion3687), _TDtoPolarion3687,
    TypeInfo(TDtoPolarion3693), _TDtoPolarion3693,
    TypeInfo(TDtoPolarion3699), _TDtoPolarion3699,
    TypeInfo(TPolarionTeststepresultAttachmentsListPostResponse), _TPolarionTeststepresultAttachmentsListPostResponse,
    TypeInfo(TPolarionTeststepresultAttachmentsSingleGetResponse), _TPolarionTeststepresultAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion3710), _TDtoPolarion3710,
    TypeInfo(TDtoPolarion3716), _TDtoPolarion3716,
    TypeInfo(TDtoPolarion3728), _TDtoPolarion3728,
    TypeInfo(TPolarionTeststepsListDeleteRequest), _TPolarionTeststepsListDeleteRequest,
    TypeInfo(TDtoPolarion3740), _TDtoPolarion3740,
    TypeInfo(TDtoPolarion3737), _TDtoPolarion3737,
    TypeInfo(TPolarionTeststepsListGetResponse), _TPolarionTeststepsListGetResponse,
    TypeInfo(TDtoPolarion3730), _TDtoPolarion3730,
    TypeInfo(TDtoPolarion3755), _TDtoPolarion3755,
    TypeInfo(TDtoPolarion3752), _TDtoPolarion3752,
    TypeInfo(TPolarionTeststepsListPatchRequest), _TPolarionTeststepsListPatchRequest,
    TypeInfo(TDtoPolarion3750), _TDtoPolarion3750,
    TypeInfo(TDtoPolarion3765), _TDtoPolarion3765,
    TypeInfo(TDtoPolarion3762), _TDtoPolarion3762,
    TypeInfo(TPolarionTeststepsListPostRequest), _TPolarionTeststepsListPostRequest,
    TypeInfo(TDtoPolarion3760), _TDtoPolarion3760,
    TypeInfo(TPolarionTeststepsListPostResponse), _TPolarionTeststepsListPostResponse,
    TypeInfo(TDtoPolarion3782), _TDtoPolarion3782,
    TypeInfo(TDtoPolarion3779), _TDtoPolarion3779,
    TypeInfo(TPolarionTeststepsSingleGetResponse), _TPolarionTeststepsSingleGetResponse,
    TypeInfo(TDtoPolarion3772), _TDtoPolarion3772,
    TypeInfo(TDtoPolarion3798), _TDtoPolarion3798,
    TypeInfo(TDtoPolarion3795), _TDtoPolarion3795,
    TypeInfo(TPolarionTeststepsSinglePatchRequest), _TPolarionTeststepsSinglePatchRequest,
    TypeInfo(TDtoPolarion3793), _TDtoPolarion3793,
    TypeInfo(TPolarionUpdateAvatarRequestBody), _TPolarionUpdateAvatarRequestBody,
    TypeInfo(TPolarionUsergroupsSingleGetResponse), _TPolarionUsergroupsSingleGetResponse,
    TypeInfo(TDtoPolarion3801), _TDtoPolarion3801,
    TypeInfo(TDtoPolarion3803), _TDtoPolarion3803,
    TypeInfo(TPolarionUsersListGetResponse), _TPolarionUsersListGetResponse,
    TypeInfo(TDtoPolarion3820), _TDtoPolarion3820,
    TypeInfo(TDtoPolarion3822), _TDtoPolarion3822,
    TypeInfo(TDtoPolarion3857), _TDtoPolarion3857,
    TypeInfo(TDtoPolarion3866), _TDtoPolarion3866,
    TypeInfo(TDtoPolarion3854), _TDtoPolarion3854,
    TypeInfo(TPolarionUsersListPostRequest), _TPolarionUsersListPostRequest,
    TypeInfo(TDtoPolarion3845), _TDtoPolarion3845,
    TypeInfo(TDtoPolarion3847), _TDtoPolarion3847,
    TypeInfo(TPolarionUsersListPostResponse), _TPolarionUsersListPostResponse,
    TypeInfo(TPolarionUsersSingleGetResponse), _TPolarionUsersSingleGetResponse,
    TypeInfo(TDtoPolarion3878), _TDtoPolarion3878,
    TypeInfo(TDtoPolarion3895), _TDtoPolarion3895,
    TypeInfo(TDtoPolarion3936), _TDtoPolarion3936,
    TypeInfo(TDtoPolarion3945), _TDtoPolarion3945,
    TypeInfo(TDtoPolarion3933), _TDtoPolarion3933,
    TypeInfo(TPolarionUsersSinglePatchRequest), _TPolarionUsersSinglePatchRequest,
    TypeInfo(TDtoPolarion3917), _TDtoPolarion3917,
    TypeInfo(TDtoPolarion3926), _TDtoPolarion3926,
    TypeInfo(TDtoPolarion3952), _TDtoPolarion3952,
    TypeInfo(TPolarionWorkflowActionsActionResponseBody), _TPolarionWorkflowActionsActionResponseBody,
    TypeInfo(TDtoPolarion3956), _TDtoPolarion3956,
    TypeInfo(TPolarionWorkitemApprovalsListDeleteRequest), _TPolarionWorkitemApprovalsListDeleteRequest,
    TypeInfo(TPolarionWorkitemApprovalsListGetResponse), _TPolarionWorkitemApprovalsListGetResponse,
    TypeInfo(TDtoPolarion3959), _TDtoPolarion3959,
    TypeInfo(TDtoPolarion3960), _TDtoPolarion3960,
    TypeInfo(TDtoPolarion3975), _TDtoPolarion3975,
    TypeInfo(TDtoPolarion3973), _TDtoPolarion3973,
    TypeInfo(TPolarionWorkitemApprovalsListPatchRequest), _TPolarionWorkitemApprovalsListPatchRequest,
    TypeInfo(TDtoPolarion3972), _TDtoPolarion3972,
    TypeInfo(TDtoPolarion3987), _TDtoPolarion3987,
    TypeInfo(TDtoPolarion3991), _TDtoPolarion3991,
    TypeInfo(TDtoPolarion3985), _TDtoPolarion3985,
    TypeInfo(TPolarionWorkitemApprovalsListPostRequest), _TPolarionWorkitemApprovalsListPostRequest,
    TypeInfo(TDtoPolarion3978), _TDtoPolarion3978,
    TypeInfo(TDtoPolarion3982), _TDtoPolarion3982,
    TypeInfo(TPolarionWorkitemApprovalsListPostResponse), _TPolarionWorkitemApprovalsListPostResponse,
    TypeInfo(TPolarionWorkitemApprovalsSingleGetResponse), _TPolarionWorkitemApprovalsSingleGetResponse,
    TypeInfo(TDtoPolarion3998), _TDtoPolarion3998,
    TypeInfo(TDtoPolarion4002), _TDtoPolarion4002,
    TypeInfo(TDtoPolarion4016), _TDtoPolarion4016,
    TypeInfo(TDtoPolarion4014), _TDtoPolarion4014,
    TypeInfo(TPolarionWorkitemApprovalsSinglePatchRequest), _TPolarionWorkitemApprovalsSinglePatchRequest,
    TypeInfo(TDtoPolarion4013), _TDtoPolarion4013,
    TypeInfo(TPolarionWorkitemAttachmentsListGetResponse), _TPolarionWorkitemAttachmentsListGetResponse,
    TypeInfo(TDtoPolarion4019), _TDtoPolarion4019,
    TypeInfo(TDtoPolarion4025), _TDtoPolarion4025,
    TypeInfo(TPolarionWorkitemAttachmentsListPostResponse), _TPolarionWorkitemAttachmentsListPostResponse,
    TypeInfo(TPolarionWorkitemAttachmentsSingleGetResponse), _TPolarionWorkitemAttachmentsSingleGetResponse,
    TypeInfo(TDtoPolarion4041), _TDtoPolarion4041,
    TypeInfo(TDtoPolarion4047), _TDtoPolarion4047,
    TypeInfo(TPolarionWorkitemCommentsListGetResponse), _TPolarionWorkitemCommentsListGetResponse,
    TypeInfo(TDtoPolarion4061), _TDtoPolarion4061,
    TypeInfo(TDtoPolarion4073), _TDtoPolarion4073,
    TypeInfo(TDtoPolarion4108), _TDtoPolarion4108,
    TypeInfo(TDtoPolarion4115), _TDtoPolarion4115,
    TypeInfo(TDtoPolarion4105), _TDtoPolarion4105,
    TypeInfo(TPolarionWorkitemCommentsListPostRequest), _TPolarionWorkitemCommentsListPostRequest,
    TypeInfo(TDtoPolarion4093), _TDtoPolarion4093,
    TypeInfo(TDtoPolarion4100), _TDtoPolarion4100,
    TypeInfo(TPolarionWorkitemCommentsListPostResponse), _TPolarionWorkitemCommentsListPostResponse,
    TypeInfo(TPolarionWorkitemCommentsSingleGetResponse), _TPolarionWorkitemCommentsSingleGetResponse,
    TypeInfo(TDtoPolarion4125), _TDtoPolarion4125,
    TypeInfo(TDtoPolarion4137), _TDtoPolarion4137,
    TypeInfo(TPolarionWorkitemCommentsSinglePatchRequest), _TPolarionWorkitemCommentsSinglePatchRequest,
    TypeInfo(TDtoPolarion4155), _TDtoPolarion4155,
    TypeInfo(TDtoPolarion4157), _TDtoPolarion4157,
    TypeInfo(TPolarionWorkitemsListDeleteRequest), _TPolarionWorkitemsListDeleteRequest,
    TypeInfo(TDtoPolarion4236), _TDtoPolarion4236,
    TypeInfo(TPolarionWorkitemsListGetResponse), _TPolarionWorkitemsListGetResponse,
    TypeInfo(TDtoPolarion4161), _TDtoPolarion4161,
    TypeInfo(TDtoPolarion4159), _TDtoPolarion4159,
    TypeInfo(TDtoPolarion4173), _TDtoPolarion4173,
    TypeInfo(TDtoPolarion4189), _TDtoPolarion4189,
    TypeInfo(TDtoPolarion4206), _TDtoPolarion4206,
    TypeInfo(TDtoPolarion4162), _TDtoPolarion4162,
    TypeInfo(TDtoPolarion4230), _TDtoPolarion4230,
    TypeInfo(TDtoPolarion4262), _TDtoPolarion4262,
    TypeInfo(TDtoPolarion4259), _TDtoPolarion4259,
    TypeInfo(TDtoPolarion4274), _TDtoPolarion4274,
    TypeInfo(TDtoPolarion4254), _TDtoPolarion4254,
    TypeInfo(TPolarionWorkitemsListPatchRequest), _TPolarionWorkitemsListPatchRequest,
    TypeInfo(TDtoPolarion4242), _TDtoPolarion4242,
    TypeInfo(TDtoPolarion4239), _TDtoPolarion4239,
    TypeInfo(TDtoPolarion4243), _TDtoPolarion4243,
    TypeInfo(TDtoPolarion4258), _TDtoPolarion4258,
    TypeInfo(TDtoPolarion4309), _TDtoPolarion4309,
    TypeInfo(TDtoPolarion4306), _TDtoPolarion4306,
    TypeInfo(TDtoPolarion4321), _TDtoPolarion4321,
    TypeInfo(TDtoPolarion4301), _TDtoPolarion4301,
    TypeInfo(TPolarionWorkitemsListPostRequest), _TPolarionWorkitemsListPostRequest,
    TypeInfo(TDtoPolarion4289), _TDtoPolarion4289,
    TypeInfo(TDtoPolarion4286), _TDtoPolarion4286,
    TypeInfo(TDtoPolarion4290), _TDtoPolarion4290,
    TypeInfo(TDtoPolarion4305), _TDtoPolarion4305,
    TypeInfo(TPolarionWorkitemsListPostResponse), _TPolarionWorkitemsListPostResponse,
    TypeInfo(TDtoPolarion4334), _TDtoPolarion4334,
    TypeInfo(TPolarionWorkitemsSingleGetResponse), _TPolarionWorkitemsSingleGetResponse,
    TypeInfo(TDtoPolarion4339), _TDtoPolarion4339,
    TypeInfo(TDtoPolarion4343), _TDtoPolarion4343,
    TypeInfo(TDtoPolarion4340), _TDtoPolarion4340,
    TypeInfo(TDtoPolarion4355), _TDtoPolarion4355,
    TypeInfo(TDtoPolarion4371), _TDtoPolarion4371,
    TypeInfo(TDtoPolarion4388), _TDtoPolarion4388,
    TypeInfo(TDtoPolarion4411), _TDtoPolarion4411,
    TypeInfo(TDtoPolarion4467), _TDtoPolarion4467,
    TypeInfo(TDtoPolarion4512), _TDtoPolarion4512,
    TypeInfo(TDtoPolarion4509), _TDtoPolarion4509,
    TypeInfo(TDtoPolarion4524), _TDtoPolarion4524,
    TypeInfo(TDtoPolarion4504), _TDtoPolarion4504,
    TypeInfo(TPolarionWorkitemsSinglePatchRequest), _TPolarionWorkitemsSinglePatchRequest,
    TypeInfo(TDtoPolarion4477), _TDtoPolarion4477,
    TypeInfo(TDtoPolarion4481), _TDtoPolarion4481,
    TypeInfo(TDtoPolarion4478), _TDtoPolarion4478,
    TypeInfo(TDtoPolarion4493), _TDtoPolarion4493,
    TypeInfo(TDtoPolarion4508), _TDtoPolarion4508,
    TypeInfo(TDtoPolarion4536), _TDtoPolarion4536,
    TypeInfo(TPolarionWorkrecordsListDeleteRequest), _TPolarionWorkrecordsListDeleteRequest,
    TypeInfo(TPolarionWorkrecordsListGetResponse), _TPolarionWorkrecordsListGetResponse,
    TypeInfo(TDtoPolarion4538), _TDtoPolarion4538,
    TypeInfo(TDtoPolarion4539), _TDtoPolarion4539,
    TypeInfo(TDtoPolarion4561), _TDtoPolarion4561,
    TypeInfo(TDtoPolarion4565), _TDtoPolarion4565,
    TypeInfo(TDtoPolarion4559), _TDtoPolarion4559,
    TypeInfo(TPolarionWorkrecordsListPostRequest), _TPolarionWorkrecordsListPostRequest,
    TypeInfo(TDtoPolarion4552), _TDtoPolarion4552,
    TypeInfo(TDtoPolarion4556), _TDtoPolarion4556,
    TypeInfo(TPolarionWorkrecordsListPostResponse), _TPolarionWorkrecordsListPostResponse,
    TypeInfo(TPolarionWorkrecordsSingleGetResponse), _TPolarionWorkrecordsSingleGetResponse,
    TypeInfo(TDtoPolarion4572), _TDtoPolarion4572,
    TypeInfo(TDtoPolarion4578), _TDtoPolarion4578]);
end;

initialization
  RegisterRtti;

end.
