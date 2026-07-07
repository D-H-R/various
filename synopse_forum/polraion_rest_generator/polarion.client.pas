// Client unit for Polarion REST API
// - <h5>About</h5>The Polarion REST API lets you interact with Polarion programmatically.
// Use this API to integrate Polarion with your applications. This page documents
// the REST resources, including the HTTP response codes and example requests
// and responses. <br/><br/>For a detailed description of the REST API and how
// to use it, see the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
// target="_blank">REST API User Guide</a> (available on Support Center).
// - version v1
// - OpenAPI definition licensed under Apache 2.0 terms
unit polarion.client;

{$I mormot.defines.inc}

interface

{
  ----------------------------------------------------------------------
  POLARION REST API client as TPolarionClient class

  Generated 7 Jul 2026 by drossdir via mopenapi - DO NOT MODIFY BY HAND!
  ----------------------------------------------------------------------
}

uses
  classes,
  sysutils,
  mormot.core.base,
  mormot.core.unicode,
  mormot.core.text,
  mormot.core.buffers,
  mormot.core.datetime,
  mormot.core.rtti,
  mormot.core.json,
  mormot.core.variants,
  mormot.net.client,
  polarion.dto;

type

{ ************ Custom Exceptions }

  // exception raised on Error responses have the following structure: (4XX-5XX)
  EPolarionErrors = class(EJsonClient)
  protected
    fError: TPolarionErrors;
  public
    constructor CreateResp(const Format: RawUtf8; const Args: array of const;
      const Resp: TJsonResponse); override;
    property Error: TPolarionErrors
      read fError;
  end;


{ ************ Main TPolarionClient Class }

  // Client class for Polarion REST API
  // - <h5>About</h5>The Polarion REST API lets you interact with Polarion programmatically.
  // Use this API to integrate Polarion with your applications. This page documents
  // the REST resources, including the HTTP response codes and example requests
  // and responses. <br/><br/>For a detailed description of the REST API and how
  // to use it, see the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
  // target="_blank">REST API User Guide</a> (available on Support Center).
  TPolarionClient = class
  private
    fClient: IJsonClient;
  public

    // initialize this Client with an associated HTTP/JSON request
    constructor Create(const aClient: IJsonClient);


    // ------------------
    //  METADATA METHODS
    // ------------------

    // getGlobalFieldsMetadata [get] /actions/getFieldsMetadata
    //
    // Summary: Returns fields for the resource type and its target type in the Global
    // context.
    // Description:
    //   Metadata support is limited to the following resource types: **Work Items**, **Documents**, **Test Runs**, and **Plans**.
    //
    // Params:
    // - [query] ResourceType (required): The Resource Type. Accepted values: workitems,
    // documents, testruns and plans.
    // - [query] TargetType: The Type of the object. Use '~' without quotes to represent
    // no target Type.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalFieldsMetadata(const ResourceType: RawUtf8;
      const TargetType: RawUtf8 = ''): TPolarionFieldsMetadataActionResponseBody;

    // getMetadata [get] /metadata
    //
    // Summary: Returns global metadata, including version, build, REST API configuration
    // properties, etc. (Available to all REST API users.)
    //
    // Params:
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetMetadata(const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionMetadataSingleGetResponse;

    // getProjectFieldsMetadata [get] /projects/{projectId}/actions/getFieldsMetadata
    //
    // Summary: Returns fields for the resource type and its target type in the Project
    // context.
    // Description:
    //   Metadata support is limited to the following resource types: **Work Items**, **Documents**, **Test Runs**, and **Plans**.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] ResourceType (required): The Resource Type. Accepted values: workitems,
    // documents, testruns and plans.
    // - [query] TargetType: The Type of the object. Use '~' without quotes to represent
    // no target Type.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectFieldsMetadata(const ProjectId: RawUtf8;
      const ResourceType: RawUtf8;
      const TargetType: RawUtf8 = ''): TPolarionFieldsMetadataActionResponseBody;


    // -------------------
    //  DOCUMENTS METHODS
    // -------------------

    // getAllDocuments [get] /all/documents
    //
    // Summary: Returns a list of Documents from all Projects.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAllDocuments(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentsListGetResponse;

    // branchDocuments [post] /all/documents/actions/branch
    //
    // Summary: Creates Branches of Documents.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function BranchDocuments(
      const Payload: TPolarionBranchDocumentsRequestBody): TPolarionJobsSinglePostResponse;

    // getDocuments [get] /projects/{projectId}/documents
    //
    // Summary: Returns a list of Documents from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocuments(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentsListGetResponse;

    // getAvailableEnumOptionsForDocumentType [get] /projects/{projectId}/documents/fields/{fieldId}/actions/getAvailableOptions
    //
    // Summary: Returns a list of available options for the requested field for the
    // specified Document type.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] _Type: The Type of the object. Use '~' without quotes to represent
    // no target Type.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAvailableEnumOptionsForDocumentType(const ProjectId: RawUtf8;
      const FieldId: RawUtf8; PageSize: integer = 0; PageNumber: integer = 0;
      const _Type: RawUtf8 = ''): TPolarionEnumOptionsActionResponseBody;

    // getSpaceDocuments [get] /projects/{projectId}/spaces/{spaceId}/documents
    //
    // Summary: Returns a list of Documents from a given Project Space.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetSpaceDocuments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = '';
      const Sort: RawUtf8 = ''): TPolarionDocumentsListGetResponse;

    // postDocuments [post] /projects/{projectId}/spaces/{spaceId}/documents
    //
    // Summary: Creates a list of Documents.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostDocuments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const Payload: TPolarionDocumentsListPostRequest): TPolarionDocumentsListPostResponse;

    // getDocument [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}
    //
    // Summary: Returns the specified Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocument(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentsSingleGetResponse;

    // patchDocument [patch] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}
    //
    // Summary: Updates the specified Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] WorkflowAction: The Workflow Action.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchDocument(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8;
      const Payload: TPolarionDocumentsSinglePatchRequest;
      const WorkflowAction: RawUtf8 = '');

    // branchDocument [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/actions/branch
    //
    // Summary: Creates a Branch of the Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] Revision: The revision ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function BranchDocument(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Payload: TPolarionBranchDocumentRequestBody;
      const Revision: RawUtf8 = ''): TPolarionDocumentsSinglePostResponse;

    // copyDocument [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/actions/copy
    //
    // Summary: Creates a copy of the Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] Revision: The revision ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function CopyDocument(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Payload: TPolarionCopyDocumentRequestBody;
      const Revision: RawUtf8 = ''): TPolarionDocumentsSinglePostResponse;

    // mergeDocumentFromMaster [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/actions/mergeFromMaster
    //
    // Summary: Merges Master Work Item changes to the specified Branched Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Branch Document Name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function MergeDocumentFromMaster(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8;
      const Payload: TPolarionMergeDocumentRequestBody): TPolarionJobsSinglePostResponse;

    // mergeDocumentToMaster [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/actions/mergeToMaster
    //
    // Summary: Merges Work Item changes from specified Branched Document to Master.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Branch Document Name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function MergeDocumentToMaster(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8;
      const Payload: TPolarionMergeDocumentRequestBody): TPolarionJobsSinglePostResponse;

    // getAvailableEnumOptionsForDocument [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/fields/{fieldId}/actions/getAvailableOptions
    //
    // Summary: Returns a list of available options for the requested field in the
    // specified Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAvailableEnumOptionsForDocument(const ProjectId: RawUtf8;
      const SpaceId: RawUtf8; const DocumentName: RawUtf8; const FieldId: RawUtf8;
      PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionEnumOptionsActionResponseBody;

    // getCurrentEnumerationOptionsForDocument [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/fields/{fieldId}/actions/getCurrentOptions
    //
    // Summary: Returns a list of selected options for the requested field in the
    // specified Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCurrentEnumerationOptionsForDocument(const ProjectId: RawUtf8;
      const SpaceId: RawUtf8; const DocumentName: RawUtf8; const FieldId: RawUtf8;
      PageSize: integer = 0; PageNumber: integer = 0;
      const Revision: RawUtf8 = ''): TPolarionEnumOptionsActionResponseBody;


    // ---------------
    //  PAGES METHODS
    // ---------------

    // getAllPages [get] /all/pages
    //
    // Summary: Returns a list of Pages from all Projects and Pages on the Repository
    // level.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAllPages(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPagesListGetResponse;

    // getGlobalPages [get] /pages
    //
    // Summary: Returns a list of all Pages on the Repository level.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalPages(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = '';
      const Sort: RawUtf8 = ''): TPolarionPagesListGetResponse;

    // getPages [get] /projects/{projectId}/pages
    //
    // Summary: Returns a list of Pages from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPages(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPagesListGetResponse;

    // getSpacePages [get] /projects/{projectId}/spaces/{spaceId}/pages
    //
    // Summary: Returns a list of Pages from a given Project Space.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetSpacePages(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = '';
      const Sort: RawUtf8 = ''): TPolarionPagesListGetResponse;

    // postPages [post] /projects/{projectId}/spaces/{spaceId}/pages
    //
    // Summary: Creates a list of Pages.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostPages(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const Payload: TPolarionPagesListPostRequest): TPolarionPagesListPostResponse;

    // deletePage [delete] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}
    //
    // Summary: Deletes the specified Page.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePage(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8);

    // getPage [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}
    //
    // Summary: Returns the specified Page.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPage(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPagesSingleGetResponse;

    // patchRichPage [patch] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}
    //
    // Summary: Updates the specified Page.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchRichPage(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const Payload: TPolarionPagesSinglePatchRequest);

    // deletePageRelationships [delete] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/relationships/{relationshipId}
    //
    // Summary: Deletes a list of Page Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePageRelationships(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: TPolarionRelationshipsListDeleteRequest);

    // getPageRelationships [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/relationships/{relationshipId}
    //
    // Summary: Returns a list of Page Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPageRelationships(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const RelationshipId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): variant;

    // patchPageRelationships [patch] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/relationships/{relationshipId}
    //
    // Summary: Updates a list of Page Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchPageRelationships(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);

    // postPageRelationships [post] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/relationships/{relationshipId}
    //
    // Summary: Creates a list of Rich Page Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PostPageRelationships(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);

    // getRepositorySpacePages [get] /spaces/{spaceId}/pages
    //
    // Summary: Returns a list of Pages in a given Space on the Repository level.
    //
    // Params:
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetRepositorySpacePages(const SpaceId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPagesListGetResponse;


    // --------------------
    //  WORK ITEMS METHODS
    // --------------------

    // deleteAllWorkItems [delete] /all/workitems
    //
    // Summary: Deletes a list of Work Items from the Global context.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteAllWorkItems(const Payload: TPolarionWorkitemsListDeleteRequest);

    // getAllWorkItems [get] /all/workitems
    //
    // Summary: Returns a list of Work Items from all Projects.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAllWorkItems(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemsListGetResponse;

    // patchAllWorkItems [patch] /all/workitems
    //
    // Summary: Updates a list of Work Items in the Global context.
    //
    // Params:
    // - [query] WorkflowAction: The Workflow Action.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchAllWorkItems(const Payload: TPolarionWorkitemsListPatchRequest;
      const WorkflowAction: RawUtf8 = '');

    // deleteWorkItems [delete] /projects/{projectId}/workitems
    //
    // Summary: Deletes a list of Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteWorkItems(const ProjectId: RawUtf8;
      const Payload: TPolarionWorkitemsListDeleteRequest);

    // getWorkItems [get] /projects/{projectId}/workitems
    //
    // Summary: Returns a list of Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItems(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemsListGetResponse;

    // patchWorkItems [patch] /projects/{projectId}/workitems
    //
    // Summary: Updates a list of Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] WorkflowAction: The Workflow Action.
    // - [query] ChangeTypeTo: The Type the Workitem to change to.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItems(const ProjectId: RawUtf8;
      const Payload: TPolarionWorkitemsListPatchRequest;
      const WorkflowAction: RawUtf8 = ''; const ChangeTypeTo: RawUtf8 = '');

    // postWorkItems [post] /projects/{projectId}/workitems
    //
    // Summary: Creates a list of Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostWorkItems(const ProjectId: RawUtf8;
      const Payload: TPolarionWorkitemsListPostRequest): TPolarionWorkitemsListPostResponse;

    // getWorkItem [get] /projects/{projectId}/workitems/{workItemId}
    //
    // Summary: Returns the specified Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItem(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemsSingleGetResponse;

    // patchWorkItem [patch] /projects/{projectId}/workitems/{workItemId}
    //
    // Summary: Updates the specified Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] WorkflowAction: The Workflow Action.
    // - [query] ChangeTypeTo: The Type the Workitem to change to.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItem(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkitemsSinglePatchRequest;
      const WorkflowAction: RawUtf8 = ''; const ChangeTypeTo: RawUtf8 = '');

    // getWorkflowActionsForWorkItem [get] /projects/{projectId}/workitems/{workItemId}/actions/getWorkflowActions
    //
    // Summary: Returns a list of Workflow Actions.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkflowActionsForWorkItem(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; PageSize: integer = 0; PageNumber: integer = 0;
      const Revision: RawUtf8 = ''): TPolarionWorkflowActionsActionResponseBody;

    // moveFromDocument [post] /projects/{projectId}/workitems/{workItemId}/actions/moveFromDocument
    //
    // Summary: Moves the specified Work Item from the Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure MoveFromDocument(const ProjectId: RawUtf8; const WorkItemId: RawUtf8);

    // moveToDocument [post] /projects/{projectId}/workitems/{workItemId}/actions/moveToDocument
    //
    // Summary: Moves the specified Work Item to the Document.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure MoveToDocument(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionMoveWorkItemToDocumentRequestBody);

    // getAvailableEnumOptionsForWorkItem [get] /projects/{projectId}/workitems/{workItemId}/fields/{fieldId}/actions/getAvailableOptions
    //
    // Summary: Returns a list of available options for the requested field for the
    // specified Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAvailableEnumOptionsForWorkItem(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const FieldId: RawUtf8; PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionEnumOptionsActionResponseBody;

    // getCurrentEnumOptionsForWorkItem [get] /projects/{projectId}/workitems/{workItemId}/fields/{fieldId}/actions/getCurrentOptions
    //
    // Summary: Returns a list of selected options for the requested field for specific
    // Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCurrentEnumOptionsForWorkItem(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const FieldId: RawUtf8; PageSize: integer = 0;
      PageNumber: integer = 0;
      const Revision: RawUtf8 = ''): TPolarionEnumOptionsActionResponseBody;

    // deleteWorkItemsRelationship [delete] /projects/{projectId}/workitems/{workItemId}/relationships/{relationshipId}
    //
    // Summary: Deletes a list of Work Item Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteWorkItemsRelationship(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: TPolarionRelationshipsListDeleteRequest);

    // getWorkItemsRelationships [get] /projects/{projectId}/workitems/{workItemId}/relationships/{relationshipId}
    //
    // Summary: Returns a list of Work Item Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemsRelationships(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): variant;

    // patchWorkItemRelationships [patch] /projects/{projectId}/workitems/{workItemId}/relationships/{relationshipId}
    //
    // Summary: Updates a list of Work Item Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItemRelationships(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: variant);

    // postWorkItemRelationships [post] /projects/{projectId}/workitems/{workItemId}/relationships/{relationshipId}
    //
    // Summary: Creates a list of Work Item Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PostWorkItemRelationships(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: variant);

    // getWorkItemTestParameterDefinitions [get] /projects/{projectId}/workitems/{workItemId}/testparameterdefinitions
    //
    // Summary: Returns a list of Test Parameter Definitions for the specified Work
    // Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemTestParameterDefinitions(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparameterDefinitionsListGetResponse;

    // getWorkItemTestParameterDefinition [get] /projects/{projectId}/workitems/{workItemId}/testparameterdefinitions/{testParamId}
    //
    // Summary: Returns the specified Test Parameter Definition for the specified
    // Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] TestParamId (required): The Test Parameter.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemTestParameterDefinition(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const TestParamId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparameterDefinitionsSingleGetResponse;

    // getAvailableEnumOptionsForWorkItemType [get] /projects/{projectId}/workitems/fields/{fieldId}/actions/getAvailableOptions
    //
    // Summary: Returns a list of available options for the requested field for the
    // specified Work Item Type.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] FieldId (required): The Field ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] _Type: The Type of the object. Use '~' without quotes to represent
    // no target Type.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetAvailableEnumOptionsForWorkItemType(const ProjectId: RawUtf8;
      const FieldId: RawUtf8; PageSize: integer = 0; PageNumber: integer = 0;
      const _Type: RawUtf8 = ''): TPolarionEnumOptionsActionResponseBody;


    // -----------------------
    //  CUSTOM FIELDS METHODS
    // -----------------------

    // postGlobalCustomFields [post] /customfields
    //
    // Summary: Creates a list of Custom Fields in the Global context.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostGlobalCustomFields(
      const Payload: TPolarionCustomfieldsListPostRequest): TPolarionCustomfieldsListPostResponse;

    // deleteGlobalCustomFields [delete] /customfields/{resourceType}/{targetType}
    //
    // Summary: Deletes the specified Custom Field configuration from the Global context.
    //
    // Params:
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Type of the object. Use '~' without quotes
    // to represent no target Type.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteGlobalCustomFields(const ResourceType: RawUtf8;
      const TargetType: RawUtf8);

    // getGlobalCustomFields [get] /customfields/{resourceType}/{targetType}
    //
    // Summary: Returns the defined Custom Fields for the resource type and target
    // type in the Global context.
    //
    // Params:
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Type of the object. Use '~' without quotes
    // to represent no target Type.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalCustomFields(const ResourceType: RawUtf8;
      const TargetType: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionCustomfieldsSingleGetResponse;

    // patchGlobalCustomFields [patch] /customfields/{resourceType}/{targetType}
    //
    // Summary: Updates the specified Custom Fields in the Global context.
    //
    // Params:
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Custom Field target type. (Use '~' when
    // there is no specific type for the Prototype.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchGlobalCustomFields(const ResourceType: RawUtf8;
      const TargetType: RawUtf8;
      const Payload: TPolarionCustomfieldsSinglePatchRequest);

    // postProjectCustomFields [post] /projects/{projectId}/customfields
    //
    // Summary: Creates a list of Custom Fields in the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostProjectCustomFields(const ProjectId: RawUtf8;
      const Payload: TPolarionCustomfieldsListPostRequest): TPolarionCustomfieldsListPostResponse;

    // deleteProjectCustomFields [delete] /projects/{projectId}/customfields/{resourceType}/{targetType}
    //
    // Summary: Deletes the specified Custom Field configuration from the Project
    // context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Type of the object. Use '~' without quotes
    // to represent no target Type.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteProjectCustomFields(const ProjectId: RawUtf8;
      const ResourceType: RawUtf8; const TargetType: RawUtf8);

    // getProjectCustomFields [get] /projects/{projectId}/customfields/{resourceType}/{targetType}
    //
    // Summary: Returns the defined Custom Fields for the resource type and target
    // type in the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Type of the object. Use '~' without quotes
    // to represent no target Type.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectCustomFields(const ProjectId: RawUtf8;
      const ResourceType: RawUtf8; const TargetType: RawUtf8;
      const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionCustomfieldsSingleGetResponse;

    // patchCustomField [patch] /projects/{projectId}/customfields/{resourceType}/{targetType}
    //
    // Summary: Updates the specified Custom Fields in the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] ResourceType (required): The Resource Type.
    // - [path] TargetType (required): The Custom Field target type. (Use '~' when
    // there is no specific type for the Prototype.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchCustomField(const ProjectId: RawUtf8; const ResourceType: RawUtf8;
      const TargetType: RawUtf8;
      const Payload: TPolarionCustomfieldsSinglePatchRequest);


    // ----------------------
    //  ENUMERATIONS METHODS
    // ----------------------

    // getGlobalEnumerations [get] /enumerations
    //
    // Summary: Returns a list of Enumerations from the Global context.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalEnumerations(const Fields: TPolarionSparseFields;
      PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionEnumerationsListGetResponse;

    // postGlobalEnumeration [post] /enumerations
    //
    // Summary: Creates a list of Enumerations in the Global context.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostGlobalEnumeration(
      const Payload: TPolarionEnumerationsListPostRequest): TPolarionEnumerationsListPostResponse;

    // deleteGlobalEnumeration [delete] /enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Deletes the specified Enumeration from the Global context.
    //
    // Params:
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteGlobalEnumeration(const EnumContext: RawUtf8;
      const EnumName: RawUtf8; const TargetType: RawUtf8);

    // getGlobalEnumeration [get] /enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Returns the specified Enumeration from the Global context.
    //
    // Params:
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalEnumeration(const EnumContext: RawUtf8; const EnumName: RawUtf8;
      const TargetType: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionEnumerationsSingleGetResponse;

    // patchGlobalEnumeration [patch] /enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Updates the specified Enumeration in the Global context.
    //
    // Params:
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchGlobalEnumeration(const EnumContext: RawUtf8; const EnumName: RawUtf8;
      const TargetType: RawUtf8;
      const Payload: TPolarionEnumerationsSinglePatchRequest);

    // getProjectEnumerations [get] /projects/{projectId}/enumerations
    //
    // Summary: Returns a list of Enumerations from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectEnumerations(const ProjectId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionEnumerationsListGetResponse;

    // postProjectEnumeration [post] /projects/{projectId}/enumerations
    //
    // Summary: Creates a list of Enumerations in the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostProjectEnumeration(const ProjectId: RawUtf8;
      const Payload: TPolarionEnumerationsListPostRequest): TPolarionEnumerationsListPostResponse;

    // deleteProjectEnumeration [delete] /projects/{projectId}/enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Deletes the specified Enumeration from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteProjectEnumeration(const ProjectId: RawUtf8;
      const EnumContext: RawUtf8; const EnumName: RawUtf8; const TargetType: RawUtf8);

    // getProjectEnumeration [get] /projects/{projectId}/enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Returns the specified Enumeration from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectEnumeration(const ProjectId: RawUtf8; const EnumContext: RawUtf8;
      const EnumName: RawUtf8; const TargetType: RawUtf8;
      const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionEnumerationsSingleGetResponse;

    // patchProjectEnumeration [patch] /projects/{projectId}/enumerations/{enumContext}/{enumName}/{targetType}
    //
    // Summary: Updates the specified Enumeration in the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] EnumContext (required): The Enumeration context. (Allowed values are
    // '~', 'plans', 'testing' and 'documents'. Use '~' for Work Item or general enumerations.)
    // - [path] EnumName (required): The Enumeration Name.
    // - [path] TargetType (required): The Enumeration target type. (Use '~' when
    // there is no specific type for the enumeration.)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchProjectEnumeration(const ProjectId: RawUtf8;
      const EnumContext: RawUtf8; const EnumName: RawUtf8; const TargetType: RawUtf8;
      const Payload: TPolarionEnumerationsSinglePatchRequest);


    // ---------------
    //  ICONS METHODS
    // ---------------

    // getDefaultIcons [get] /enumerations/defaulticons
    //
    // Summary: Returns a list of Icons from the default context.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDefaultIcons(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionIconsListGetResponse;

    // getDefaultIcon [get] /enumerations/defaulticons/{iconId}
    //
    // Summary: Returns the specified Icon from the default context.
    //
    // Params:
    // - [path] IconId (required): The Icon ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDefaultIcon(const IconId: RawUtf8;
      const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;

    // getGlobalIcons [get] /enumerations/icons
    //
    // Summary: Returns a list of Icons from the Global context.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalIcons(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionIconsListGetResponse;

    // postGlobalIcons [post] /enumerations/icons
    //
    // Summary: Creates a list of Icons in the Global context.
    // Description:
    //   Icons are identified by order
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostGlobalIcons(): TPolarionIconsListPostResponse;

    // getGlobalIcon [get] /enumerations/icons/{iconId}
    //
    // Summary: Returns the specified Icon from the Global context.
    //
    // Params:
    // - [path] IconId (required): The Icon ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetGlobalIcon(const IconId: RawUtf8;
      const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;

    // getProjectIcons [get] /projects/{projectId}/enumerations/icons
    //
    // Summary: Returns a list of Icons from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectIcons(const ProjectId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0): TPolarionIconsListGetResponse;

    // postProjectIcons [post] /projects/{projectId}/enumerations/icons
    //
    // Summary: Creates a list of Icons in the Project context.
    // Description:
    //   Icons are identified by order
    //
    // Params:
    // - [path] ProjectId (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostProjectIcons(const ProjectId: RawUtf8): TPolarionIconsListPostResponse;

    // getProjectIcon [get] /projects/{projectId}/enumerations/icons/{iconId}
    //
    // Summary: Returns the specified Icon from the Project context.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] IconId (required): The Icon ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectIcon(const ProjectId: RawUtf8; const IconId: RawUtf8;
      const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;


    // --------------
    //  JOBS METHODS
    // --------------

    // getJobs [get] /jobs
    //
    // Summary: Returns the list of Jobs.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] ProjectId: The Project ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetJobs(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const ProjectId: RawUtf8 = ''): TPolarionJobsListGetResponse;

    // getJob [get] /jobs/{jobId}
    //
    // Summary: Returns the specified Job.
    //
    // Params:
    // - [path] JobId (required): The Job ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetJob(const JobId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionJobsSingleGetResponse;

    // getJobResultFileContent [get] /jobs/{jobId}/actions/download/{filename}
    //
    // Summary: Downloads the file content for a specified job.
    //
    // Params:
    // - [path] JobId (required): The Job ID.
    // - [path] Filename (required): The Download File Name.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetJobResultFileContent(const JobId: RawUtf8; const Filename: RawUtf8);

    // getJobLogContent [get] /jobs/{jobId}/log/content
    //
    // Summary: Downloads the Log content for a specified job.
    //
    // Params:
    // - [path] JobId (required): The Job ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetJobLogContent(const JobId: RawUtf8);

    // executeJob [post] /jobs/actions/execute
    //
    // Summary: Executes a Job.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function ExecuteJob(
      const Payload: TPolarionExecuteJobRequestBody): TPolarionJobsSinglePostResponse;


    // -----------------
    //  LICENSE METHODS
    // -----------------

    // getLicense [get] /license
    //
    // Summary: Returns information on the available License Limits.
    //
    // Params:
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLicense(const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionLicenseSingleGetResponse;

    // patchLicense [patch] /license
    //
    // Summary: Updates the product License.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchLicense(const Payload: TPolarionLicenseSinglePatchRequest);

    // getLicenseAssignments [get] /license/assignments
    //
    // Summary: Returns a list of License Assignments.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] ActiveOnly: If set to true, only active (with status LOGGED_IN or
    // EXPIRING) license assigments will be returned, otherwise all the license assignments
    // will be returned.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLicenseAssignments(const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      ActiveOnly: boolean = false): TPolarionLicenseAssignmentsListGetResponse;

    // patchLicenseAssignments [patch] /license/assignments
    //
    // Summary: Updates the License Assignments of multiple users.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 200: The request was processed, but some user license assignments could not
    // be changed because they are locked or because of license slot limits. See the
    // errors array in the response for details about each failure.
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchLicenseAssignments(
      const Payload: TPolarionLicenseAssignmentsListPatchRequest);

    // getLicenseAssignmentsForUser [get] /license/assignments/{userId}
    //
    // Summary: Returns the specified License Assignment.
    //
    // Params:
    // - [path] UserId (required)
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLicenseAssignmentsForUser(const UserId: RawUtf8;
      const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionLicenseAssignmentsSingleGetResponse;

    // deleteLicenseSlots [delete] /license/types/{typeId}/slots
    //
    // Summary: Deletes a list of Group license slots.
    //
    // Params:
    // - [path] TypeId (required): License type.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteLicenseSlots(const TypeId: RawUtf8;
      const Payload: TPolarionLicenseSlotsListDeleteRequest);

    // getLicenseSlots [get] /license/types/{typeId}/slots
    //
    // Summary: Returns information on the available License Slots.
    //
    // Params:
    // - [path] TypeId (required)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLicenseSlots(const TypeId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionLicenseSlotsListGetResponse;

    // postLicenseSlots [post] /license/types/{typeId}/slots
    //
    // Summary: Creates a list of group License Slots.
    //
    // Params:
    // - [path] TypeId (required)
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostLicenseSlots(const TypeId: RawUtf8;
      const Payload: TPolarionLicenseSlotsListPostRequest): TPolarionLicenseSlotsListPostResponse;

    // getLicenseSlot [get] /license/types/{typeId}/slots/{model}/{group}
    //
    // Summary: Returns the specified License Slot.
    //
    // Params:
    // - [path] TypeId (required)
    // - [path] Model (required)
    // - [path] Group (required)
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLicenseSlot(const TypeId: RawUtf8; const Model: RawUtf8;
      const Group: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionLicenseSlotsSingleGetResponse;


    // ------------------
    //  PROJECTS METHODS
    // ------------------

    // getProjects [get] /projects
    //
    // Summary: Returns a list of Projects.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjects(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionProjectsListGetResponse;

    // deleteProject [delete] /projects/{projectId}
    //
    // Summary: Deletes the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    //
    // Responses:
    // - 202 (main): Accepted
    // - 401: Unauthorized
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function DeleteProject(const ProjectId: RawUtf8): TPolarionJobsSinglePostResponse;

    // getProject [get] /projects/{projectId}
    //
    // Summary: Returns the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProject(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionProjectsSingleGetResponse;

    // patchProject [patch] /projects/{projectId}
    //
    // Summary: Updates the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchProject(const ProjectId: RawUtf8;
      const Payload: TPolarionProjectsSinglePatchRequest);

    // moveProjectAction [post] /projects/{projectId}/actions/moveProject
    //
    // Summary: Moves project to a different location
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function MoveProjectAction(const ProjectId: RawUtf8;
      const Payload: TPolarionMoveProjectRequestBody): TPolarionJobsSinglePostResponse;

    // unmarkProject [post] /projects/{projectId}/actions/unmarkProject
    //
    // Summary: Unmarks the Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    //
    // Responses:
    // - 202 (main): Accepted
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function UnmarkProject(const ProjectId: RawUtf8): TPolarionJobsSinglePostResponse;

    // deleteProjectTestParameterDefinitions [delete] /projects/{projectId}/testparameterdefinitions
    //
    // Summary: Deletes a list of Test Parameter Definitions for the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteProjectTestParameterDefinitions(const ProjectId: RawUtf8;
      const Payload: TPolarionTestparameterDefinitionsListDeleteRequest);

    // getProjectTestParameterDefinitions [get] /projects/{projectId}/testparameterdefinitions
    //
    // Summary: Returns a list of Test Parameter Definitions for the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectTestParameterDefinitions(const ProjectId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0;
      const Include: RawUtf8 = ''): TPolarionTestparameterDefinitionsListGetResponse;

    // postProjectTestParameterDefinitions [post] /projects/{projectId}/testparameterdefinitions
    //
    // Summary: Creates a list of Test Parameter Definitions for the specified Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostProjectTestParameterDefinitions(const ProjectId: RawUtf8;
      const Payload: TPolarionTestparameterDefinitionsListPostRequest): TPolarionTestparameterDefinitionsListPostResponse;

    // deleteProjectTestParameterDefinition [delete] /projects/{projectId}/testparameterdefinitions/{testParamId}
    //
    // Summary: Deletes the specified Test Parameter Definition for the specified
    // Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestParamId (required): The Test Parameter.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteProjectTestParameterDefinition(const ProjectId: RawUtf8;
      const TestParamId: RawUtf8);

    // getProjectTestParameterDefinition [get] /projects/{projectId}/testparameterdefinitions/{testParamId}
    //
    // Summary: Returns the specified Test Parameter Definition for the specified
    // Project.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestParamId (required): The Test Parameter.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectTestParameterDefinition(const ProjectId: RawUtf8;
      const TestParamId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionTestparameterDefinitionsSingleGetResponse;

    // createProject [post] /projects/actions/createProject
    //
    // Summary: Creates a new Project
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function CreateProject(
      const Payload: TPolarionCreateProjectRequestBody): TPolarionJobsSinglePostResponse;

    // markProject [post] /projects/actions/markProject
    //
    // Summary: Marks the Project.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function MarkProject(
      const Payload: TPolarionCreateProjectRequestBody): TPolarionJobsSinglePostResponse;


    // ---------------------
    //  COLLECTIONS METHODS
    // ---------------------

    // deleteCollections [delete] /projects/{projectId}/collections
    //
    // Summary: Deletes a list of Collections.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteCollections(const ProjectId: RawUtf8;
      const Payload: TPolarionCollectionsListDeleteRequest);

    // getCollections [get] /projects/{projectId}/collections
    //
    // Summary: Returns a list of Collections.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCollections(const ProjectId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionCollectionsListGetResponse;

    // postCollections [post] /projects/{projectId}/collections
    //
    // Summary: Creates a list of Collections.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostCollections(const ProjectId: RawUtf8;
      const Payload: TPolarionCollectionsListPostRequest): TPolarionCollectionsListPostResponse;

    // deleteCollection [delete] /projects/{projectId}/collections/{collectionId}
    //
    // Summary: Deletes the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteCollection(const ProjectId: RawUtf8; const CollectionId: RawUtf8);

    // getCollection [get] /projects/{projectId}/collections/{collectionId}
    //
    // Summary: Returns the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCollection(const ProjectId: RawUtf8; const CollectionId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionCollectionsSingleGetResponse;

    // patchCollections [patch] /projects/{projectId}/collections/{collectionId}
    //
    // Summary: Updates the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchCollections(const ProjectId: RawUtf8; const CollectionId: RawUtf8;
      const Payload: TPolarionCollectionsSinglePatchRequest);

    // closeCollection [post] /projects/{projectId}/collections/{collectionId}/actions/close
    //
    // Summary: Closes the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure CloseCollection(const ProjectId: RawUtf8; const CollectionId: RawUtf8);

    // reopenCollection [post] /projects/{projectId}/collections/{collectionId}/actions/reopen
    //
    // Summary: Reopens the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure ReopenCollection(const ProjectId: RawUtf8; const CollectionId: RawUtf8);

    // reuseCollection [post] /projects/{projectId}/collections/{collectionId}/actions/reuse
    //
    // Summary: Reuses the specified Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [query] Revision: The revision ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function ReuseCollection(const ProjectId: RawUtf8; const CollectionId: RawUtf8;
      const Payload: TPolarionReuseCollectionRequestBody;
      const Revision: RawUtf8 = ''): TPolarionCollectionsSinglePostResponse;

    // deleteCollectionsRelationship [delete] /projects/{projectId}/collections/{collectionId}/relationships/{relationshipId}
    //
    // Summary: Removes the specific Relationship from the Collection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteCollectionsRelationship(const ProjectId: RawUtf8;
      const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: TPolarionRelationshipsListDeleteRequest);

    // getCollectionsRelationship [get] /projects/{projectId}/collections/{collectionId}/relationships/{relationshipId}
    //
    // Summary: Returns a list of Collection Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCollectionsRelationship(const ProjectId: RawUtf8;
      const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): variant;

    // patchCollectionsRelationships [patch] /projects/{projectId}/collections/{collectionId}/relationships/{relationshipId}
    //
    // Summary: Updates a list of Collection Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchCollectionsRelationships(const ProjectId: RawUtf8;
      const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: variant);

    // postCollectionsRelationships [post] /projects/{projectId}/collections/{collectionId}/relationships/{relationshipId}
    //
    // Summary: Creates the specific Relationships for the Collections.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] CollectionId (required): The Collection ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PostCollectionsRelationships(const ProjectId: RawUtf8;
      const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
      const Payload: variant);


    // ---------------
    //  PLANS METHODS
    // ---------------

    // deletePlans [delete] /projects/{projectId}/plans
    //
    // Summary: Deletes a list of Plans.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePlans(const ProjectId: RawUtf8;
      const Payload: TPolarionPlansListDeleteRequest);

    // getPlans [get] /projects/{projectId}/plans
    //
    // Summary: Returns a list of Plans.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    // - [query] Templates: If set to true, only templates will be returned, otherwise
    // only actual instances will be returned.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPlans(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = '';
      Templates: boolean = false): TPolarionPlansListGetResponse;

    // postPlans [post] /projects/{projectId}/plans
    //
    // Summary: Creates a list of Plans.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostPlans(const ProjectId: RawUtf8;
      const Payload: TPolarionPlansListPostRequest): TPolarionPlansListPostResponse;

    // deletePlan [delete] /projects/{projectId}/plans/{planId}
    //
    // Summary: Deletes the specified Plan.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePlan(const ProjectId: RawUtf8; const PlanId: RawUtf8);

    // getPlan [get] /projects/{projectId}/plans/{planId}
    //
    // Summary: Returns the specified Plan.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPlan(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPlansSingleGetResponse;

    // patchPlan [patch] /projects/{projectId}/plans/{planId}
    //
    // Summary: Updates the specified Plan.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchPlan(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const Payload: TPolarionPlansSinglePatchRequest);

    // deletePlanRelationship [delete] /projects/{projectId}/plans/{planId}/relationships/{relationshipId}
    //
    // Summary: Removes the specific Relationship from the Plan.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePlanRelationship(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const RelationshipId: RawUtf8;
      const Payload: TPolarionRelationshipsListDeleteRequest);

    // getPlanRelationship [get] /projects/{projectId}/plans/{planId}/relationships/{relationshipId}
    //
    // Summary: Returns a list of Plan Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPlanRelationship(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const RelationshipId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): variant;

    // patchPlanRelationships [patch] /projects/{projectId}/plans/{planId}/relationships/{relationshipId}
    //
    // Summary: Updates a list of Plan Relationships.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchPlanRelationships(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const RelationshipId: RawUtf8; const Payload: variant);

    // postPlanRelationships [post] /projects/{projectId}/plans/{planId}/relationships/{relationshipId}
    //
    // Summary: Creates the specific Relationships for the Plan.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] PlanId (required): The Plan ID.
    // - [path] RelationshipId (required): The Relationship ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 405: Not Allowed
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PostPlanRelationships(const ProjectId: RawUtf8; const PlanId: RawUtf8;
      const RelationshipId: RawUtf8; const Payload: variant);


    // ------------------------------
    //  DOCUMENT ATTACHMENTS METHODS
    // ------------------------------

    // getDocumentAttachments [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/attachments
    //
    // Summary: Returns a list of Document Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentAttachments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentAttachmentsListGetResponse;

    // postDocumentItemAttachments [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/attachments
    //
    // Summary: Creates a list of Document Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostDocumentItemAttachments(const ProjectId: RawUtf8;
      const SpaceId: RawUtf8;
      const DocumentName: RawUtf8): TPolarionDocumentAttachmentsListPostResponse;

    // getDocumentAttachment [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Document Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentAttachment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const AttachmentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentAttachmentsSingleGetResponse;

    // patchDocumentAttachment [patch] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Document Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchDocumentAttachment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const AttachmentId: RawUtf8);

    // getDocumentAttachmentContent [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Document Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetDocumentAttachmentContent(const ProjectId: RawUtf8;
      const SpaceId: RawUtf8; const DocumentName: RawUtf8;
      const AttachmentId: RawUtf8; const Revision: RawUtf8 = '');


    // ---------------------------
    //  DOCUMENT COMMENTS METHODS
    // ---------------------------

    // getDocumentComments [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/comments
    //
    // Summary: Returns a list of Document Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentComments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentCommentsListGetResponse;

    // postDocumentComments [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/comments
    //
    // Summary: Creates a list of Document Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostDocumentComments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8;
      const Payload: TPolarionDocumentCommentsListPostRequest): TPolarionDocumentCommentsListPostResponse;

    // getDocumentComment [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/comments/{commentId}
    //
    // Summary: Returns the specified Document Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] CommentId (required): The Comment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentComment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const CommentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentCommentsSingleGetResponse;

    // patchDocumentComment [patch] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/comments/{commentId}
    //
    // Summary: Updates the specified Document Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] CommentId (required): The Comment ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchDocumentComment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const CommentId: RawUtf8;
      const Payload: TPolarionDocumentCommentsSinglePatchRequest);


    // ------------------------
    //  DOCUMENT PARTS METHODS
    // ------------------------

    // getDocumentParts [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/parts
    //
    // Summary: Returns a list of Document Parts.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentParts(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentPartsListGetResponse;

    // postDocumentParts [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/parts
    //
    // Summary: Creates a list of Document Parts.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostDocumentParts(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8;
      const Payload: TPolarionDocumentPartsListPostRequest): TPolarionDocumentPartsListPostResponse;

    // getDocumentPart [get] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/parts/{partId}
    //
    // Summary: Returns the specified Document Part.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] PartId (required): The Document Part ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetDocumentPart(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const PartId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionDocumentPartsSingleGetResponse;

    // moveDocumentParts [post] /projects/{projectId}/spaces/{spaceId}/documents/{documentName}/parts/{partId}/actions/move
    //
    // Summary: Moves a Work Item Document Part.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] DocumentName (required): The Document name.
    // - [path] PartId (required): The Document Part ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure MoveDocumentParts(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const DocumentName: RawUtf8; const PartId: RawUtf8;
      const Payload: TPolarionMoveDocumentPartRequestBody);


    // --------------------------
    //  PAGE ATTACHMENTS METHODS
    // --------------------------

    // getPageAttachments [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments
    //
    // Summary: Returns a list of Page Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPageAttachments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPageAttachmentsListGetResponse;

    // postPageAttachments [post] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments
    //
    // Summary: Creates a list of Page Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] SpaceId (required)
    // - [path] PageName (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostPageAttachments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8): TPolarionPageAttachmentsListPostResponse;

    // deletePageAttachment [delete] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments/{attachmentId}
    //
    // Summary: Deletes the specified Page Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeletePageAttachment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const AttachmentId: RawUtf8);

    // getPageAttachment [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Page Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPageAttachment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const AttachmentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPageAttachmentsSingleGetResponse;

    // patchPageAttachment [patch] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Page Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchPageAttachment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const AttachmentId: RawUtf8);

    // getPageAttachmentContent [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Page Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetPageAttachmentContent(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const AttachmentId: RawUtf8;
      const Revision: RawUtf8 = '');


    // -----------------------
    //  PAGE COMMENTS METHODS
    // -----------------------

    // getPageComments [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/comments
    //
    // Summary: Returns a list of Page Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPageComments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPageCommentsListGetResponse;

    // postPageComments [post] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/comments
    //
    // Summary: Creates a list of Page Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostPageComments(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8;
      const Payload: TPolarionPageCommentsListPostRequest): TPolarionPageCommentsListPostResponse;

    // getPageComment [get] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/comments/{commentId}
    //
    // Summary: Returns the specified Page Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] CommentId (required): The Comment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetPageComment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const CommentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionPageCommentsSingleGetResponse;

    // patchPageComment [patch] /projects/{projectId}/spaces/{spaceId}/pages/{pageName}/comments/{commentId}
    //
    // Summary: Updates the specified Page Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] SpaceId (required): The Space ID. (Use '_default' without quotes to
    // address the default Space.)
    // - [path] PageName (required): The Page name.
    // - [path] CommentId (required): The Comment ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchPageComment(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
      const PageName: RawUtf8; const CommentId: RawUtf8;
      const Payload: TPolarionPageCommentsSinglePatchRequest);


    // -------------------
    //  TEST RUNS METHODS
    // -------------------

    // deleteTestRuns [delete] /projects/{projectId}/testruns
    //
    // Summary: Deletes a list of Test Runs.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRuns(const ProjectId: RawUtf8;
      const Payload: TPolarionTestrunsListDeleteRequest);

    // getTestRuns [get] /projects/{projectId}/testruns
    //
    // Summary: Returns a list of Test Runs.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    // - [query] Templates: If set to true, only templates will be returned, otherwise
    // only actual instances will be returned.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRuns(const ProjectId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = '';
      Templates: boolean = false): TPolarionTestrunsListGetResponse;

    // patchTestRuns [patch] /projects/{projectId}/testruns
    //
    // Summary: Updates a list of Test Runs.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRuns(const ProjectId: RawUtf8;
      const Payload: TPolarionTestrunsListPatchRequest);

    // postTestRuns [post] /projects/{projectId}/testruns
    //
    // Summary: Creates a list of Test Runs.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRuns(const ProjectId: RawUtf8;
      const Payload: TPolarionTestrunsListPostRequest): TPolarionTestrunsListPostResponse;

    // deleteTestRun [delete] /projects/{projectId}/testruns/{testRunId}
    //
    // Summary: Deletes the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRun(const ProjectId: RawUtf8; const TestRunId: RawUtf8);

    // getTestRun [get] /projects/{projectId}/testruns/{testRunId}
    //
    // Summary: Returns the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRun(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrunsSingleGetResponse;

    // patchTestRun [patch] /projects/{projectId}/testruns/{testRunId}
    //
    // Summary: Updates the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRun(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Payload: TPolarionTestrunsSinglePatchRequest);

    // getExportExcelTests [get] /projects/{projectId}/testruns/{testRunId}/actions/exportTestsToExcel
    //
    // Summary: Exports tests to Excel.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] Query: The query string.
    // - [query] SortBy: The property to sort the test results.
    // - [query] Template: The export template string.
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetExportExcelTests(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Query: RawUtf8 = ''; const SortBy: RawUtf8 = '';
      const Template: RawUtf8 = ''): TPolarionJobsSinglePostResponse;

    // getWorkflowActionsForTestRun [get] /projects/{projectId}/testruns/{testRunId}/actions/getWorkflowActions
    //
    // Summary: Returns a list of Workflow Actions.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkflowActionsForTestRun(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; PageSize: integer = 0; PageNumber: integer = 0;
      const Revision: RawUtf8 = ''): TPolarionWorkflowActionsActionResponseBody;

    // importExcelTestResults [post] /projects/{projectId}/testruns/{testRunId}/actions/importExcelTestResults
    //
    // Summary: Imports Excel test results.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function ImportExcelTestResults(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8): TPolarionJobsSinglePostResponse;

    // importXUnitTestResults [post] /projects/{projectId}/testruns/{testRunId}/actions/importXUnitTestResults
    //
    // Summary: Imports XUnit test results.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    //
    // Responses:
    // - 202 (main): Accepted
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function ImportXUnitTestResults(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8): TPolarionJobsSinglePostResponse;

    // getTestRunTestParameterDefinitions [get] /projects/{projectId}/testruns/{testRunId}/testparameterdefinitions
    //
    // Summary: Returns a list of Test Parameter Definitions for the specified Test
    // Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunTestParameterDefinitions(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparameterDefinitionsListGetResponse;

    // postTestRunParameterDefinitions [post] /projects/{projectId}/testruns/{testRunId}/testparameterdefinitions
    //
    // Summary: Creates a list of Test Parameter Definitions for the specified Test
    // Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRunParameterDefinitions(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8;
      const Payload: TPolarionTestparameterDefinitionsListPostRequest): TPolarionTestparameterDefinitionsListPostResponse;

    // deleteTestRunTestParameterDefinition [delete] /projects/{projectId}/testruns/{testRunId}/testparameterdefinitions/{testParamId}
    //
    // Summary: Deletes the specified Test Parameter Definition for the specified
    // Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestParamId (required): The Test Parameter.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRunTestParameterDefinition(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestParamId: RawUtf8);

    // getTestRunTestParameterDefinition [get] /projects/{projectId}/testruns/{testRunId}/testparameterdefinitions/{testParamId}
    //
    // Summary: Returns the specified Test Parameter Definition for the specified
    // Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestParamId (required): The Test Parameter.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunTestParameterDefinition(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestParamId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparameterDefinitionsSingleGetResponse;

    // deleteTestRunTestParameters [delete] /projects/{projectId}/testruns/{testRunId}/testparameters
    //
    // Summary: Deletes a list of Test Parameters for the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRunTestParameters(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8;
      const Payload: TPolarionTestparametersListDeleteRequest);

    // getTestRunTestParameters [get] /projects/{projectId}/testruns/{testRunId}/testparameters
    //
    // Summary: Returns a list of Test Parameters for the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunTestParameters(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparametersListGetResponse;

    // postTestRunTestParameters [post] /projects/{projectId}/testruns/{testRunId}/testparameters
    //
    // Summary: Creates a list of Test Parameters for the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRunTestParameters(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8;
      const Payload: TPolarionTestparametersListPostRequest): TPolarionTestparametersListPostResponse;

    // deleteTestRunTestParameter [delete] /projects/{projectId}/testruns/{testRunId}/testparameters/{testParamId}
    //
    // Summary: Deletes the specified Test Parameter for the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestParamId (required): The Test Parameter.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRunTestParameter(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestParamId: RawUtf8);

    // getTestRunTestParameter [get] /projects/{projectId}/testruns/{testRunId}/testparameters/{testParamId}
    //
    // Summary: Returns the specified Test Parameter for the specified Test Run.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestParamId (required): The Test Parameter.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunTestParameter(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestParamId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparametersSingleGetResponse;


    // ------------------------------
    //  TEST RUN ATTACHMENTS METHODS
    // ------------------------------

    // deleteTestRunAttachments [delete] /projects/{projectId}/testruns/{testRunId}/attachments
    //
    // Summary: Deletes a list of Test Run Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRunAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8;
      const Payload: TPolarionTestrunAttachmentsListDeleteRequest);

    // getTestRunAttachments [get] /projects/{projectId}/testruns/{testRunId}/attachments
    //
    // Summary: Returns a list of Test Run Attachments.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] TestRunId (required)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunAttachments(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrunAttachmentsListGetResponse;

    // postTestRunAttachments [post] /projects/{projectId}/testruns/{testRunId}/attachments
    //
    // Summary: Creates a list of Test Run Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] TestRunId (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRunAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8): TPolarionTestrunAttachmentsListPostResponse;

    // deleteTestRunAttachment [delete] /projects/{projectId}/testruns/{testRunId}/attachments/{attachmentId}
    //
    // Summary: Deletes the specified Test Run Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRunAttachment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const AttachmentId: RawUtf8);

    // getTestRunAttachment [get] /projects/{projectId}/testruns/{testRunId}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Test Run Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunAttachment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const AttachmentId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrunAttachmentsSingleGetResponse;

    // patchTestRunAttachment [patch] /projects/{projectId}/testruns/{testRunId}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Test Run Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] TestRunId (required)
    // - [path] AttachmentId (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRunAttachment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const AttachmentId: RawUtf8);

    // getTestRunAttachmentContent [get] /projects/{projectId}/testruns/{testRunId}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Test Run Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetTestRunAttachmentContent(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const AttachmentId: RawUtf8;
      const Revision: RawUtf8 = '');


    // ---------------------------
    //  TEST RUN COMMENTS METHODS
    // ---------------------------

    // getTestRunComments [get] /projects/{projectId}/testruns/{testRunId}/comments
    //
    // Summary: Returns a list of Test Run Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunComments(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrunCommentsListGetResponse;

    // patchTestRunComments [patch] /projects/{projectId}/testruns/{testRunId}/comments
    //
    // Summary: Updates a list of Test Run Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRunComments(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Payload: TPolarionTestrunCommentsListPatchRequest);

    // postTestRunComments [post] /projects/{projectId}/testruns/{testRunId}/comments
    //
    // Summary: Creates a list of Test Run Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRunComments(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Payload: TPolarionTestrunCommentsListPostRequest): TPolarionTestrunCommentsListPostResponse;

    // getTestRunComment [get] /projects/{projectId}/testruns/{testRunId}/comments/{commentId}
    //
    // Summary: Returns the specified Test Run Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] CommentId (required): The Comment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRunComment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const CommentId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrunCommentsSingleGetResponse;

    // patchTestRunComment [patch] /projects/{projectId}/testruns/{testRunId}/comments/{commentId}
    //
    // Summary: Updates the specified Test Run Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] CommentId (required): The Comment ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRunComment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const CommentId: RawUtf8;
      const Payload: TPolarionTestrunCommentsSinglePatchRequest);


    // ----------------------
    //  TEST RECORDS METHODS
    // ----------------------

    // getTestRecords [get] /projects/{projectId}/testruns/{testRunId}/testrecords
    //
    // Summary: Returns a list of Test Records.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    // - [query] TestCaseProjectId: testCaseProjectId
    // - [query] TestCaseId: testCaseId
    // - [query] TestResultId: testResultId
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecords(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''; const TestCaseProjectId: RawUtf8 = '';
      const TestCaseId: RawUtf8 = '';
      const TestResultId: RawUtf8 = ''): TPolarionTestrecordsListGetResponse;

    // patchTestRecords [patch] /projects/{projectId}/testruns/{testRunId}/testrecords
    //
    // Summary: Updates a list of Test Records.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRecords(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Payload: TPolarionTestrecordsListPatchRequest);

    // postTestRecords [post] /projects/{projectId}/testruns/{testRunId}/testrecords
    //
    // Summary: Creates a list of Test Records.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRecords(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const Payload: TPolarionTestrecordsListPostRequest): TPolarionTestrecordsListPostResponse;

    // deleteTestRecord [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}
    //
    // Summary: Deletes the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRecord(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8);

    // getTestRecord [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}
    //
    // Summary: Returns the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecord(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrecordsSingleGetResponse;

    // patchTestRecord [patch] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}
    //
    // Summary: Updates the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRecord(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const Payload: TPolarionTestrecordsSinglePatchRequest);

    // getTestRecordTestParameters [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/testparameters
    //
    // Summary: Returns a list of Test Parameters for the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecordTestParameters(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparametersListGetResponse;

    // postTestRecordTestParameters [post] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/testparameters
    //
    // Summary: Creates a list of Test Parameters for the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRecordTestParameters(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const Payload: TPolarionTestparametersListPostRequest): TPolarionTestparametersListPostResponse;

    // deleteTestRecordTestParameter [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/testparameters/{testParamId}
    //
    // Summary: Deletes the specified Test Parameter for the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestParamId (required): The Test Parameter.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRecordTestParameter(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestParamId: RawUtf8);

    // getTestRecordTestParameter [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/testparameters/{testParamId}
    //
    // Summary: Returns the specified Test Parameter for the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestParamId (required): The Test Parameter.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecordTestParameter(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestParamId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestparametersSingleGetResponse;


    // ---------------------------------
    //  TEST RECORD ATTACHMENTS METHODS
    // ---------------------------------

    // deleteTestRecordAttachments [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments
    //
    // Summary: Deletes a list of Test Record Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRecordAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const Payload: TPolarionTestrecordAttachmentsListDeleteRequest);

    // getTestRecordAttachments [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments
    //
    // Summary: Returns a list of Test Record Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecordAttachments(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrecordAttachmentsListGetResponse;

    // postTestRecordAttachments [post] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments
    //
    // Summary: Creates a list of Test Record Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestRecordAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8;
      const Iteration: RawUtf8): TPolarionTestrecordAttachmentsListPostResponse;

    // deleteTestRecordAttachment [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments/{attachmentId}
    //
    // Summary: Deletes the specified Test Record Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestRecordAttachment(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const AttachmentId: RawUtf8);

    // getTestRecordAttachment [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Test Record Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestRecordAttachment(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const AttachmentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTestrecordAttachmentsSingleGetResponse;

    // patchTestRecordAttachment [patch] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Test Record Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestRecordAttachment(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const AttachmentId: RawUtf8);

    // getTestRecordAttachmentContent [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Test Record Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetTestRecordAttachmentContent(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const AttachmentId: RawUtf8; const Revision: RawUtf8 = '');


    // ---------------------------
    //  TEST STEP RESULTS METHODS
    // ---------------------------

    // getTestStepResults [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults
    //
    // Summary: Returns a list of Test Step Results.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestStepResults(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepResultsListGetResponse;

    // patchTestStepResults [patch] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults
    //
    // Summary: Updates a list of Test Step Results.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestStepResults(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8;
      const Payload: TPolarionTeststepResultsListPatchRequest);

    // postTestStepResults [post] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults
    //
    // Summary: Creates a list of Test Step Results.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestStepResults(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8;
      const Payload: TPolarionTeststepResultsListPostRequest): TPolarionTeststepResultsListPostResponse;

    // getTestStepResult [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}
    //
    // Summary: Returns the specified Test Step Result.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestStepResult(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepResultsSingleGetResponse;

    // patchTestStepResult [patch] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}
    //
    // Summary: Updates the specified Test Step Result.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestStepResult(const ProjectId: RawUtf8; const TestRunId: RawUtf8;
      const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
      const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
      const Payload: TPolarionTeststepResultsSinglePatchRequest);


    // --------------------------------------
    //  TEST STEP RESULT ATTACHMENTS METHODS
    // --------------------------------------

    // deleteTestStepResultAttachments [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments
    //
    // Summary: Deletes a list of Test Step Result Attachments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestStepResultAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8;
      const Payload: TPolarionTeststepresultAttachmentsListDeleteRequest);

    // getTestStepResultAttachments [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments
    //
    // Summary: Returns a list of Attachments for the specified Test Step Result.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestStepResultAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepresultAttachmentsListGetResponse;

    // postTestStepResultAttachments [post] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments
    //
    // Summary: Creates a list of Test Step Result Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestStepResultAttachments(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8): TPolarionTeststepresultAttachmentsListPostResponse;

    // deleteTestStepResultAttachment [delete] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments/{attachmentId}
    //
    // Summary: Deletes the specified Test Step Result Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestStepResultAttachment(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8; const AttachmentId: RawUtf8);

    // getTestStepResultAttachment [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Test Step Result Attachment for the specified
    // Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestStepResultAttachment(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8; const AttachmentId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepresultAttachmentsSingleGetResponse;

    // patchTestStepResultAttachment [patch] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Test Step Result Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestStepResultAttachment(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8; const AttachmentId: RawUtf8);

    // getTestStepResultAttachmentContent [get] /projects/{projectId}/testruns/{testRunId}/testrecords/{testCaseProjectId}/{testCaseId}/{iteration}/teststepresults/{testStepIndex}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Test Step Result Attachment
    // for the specified Test Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] TestRunId (required): The Test Run ID.
    // - [path] TestCaseProjectId (required): The Testcase Project ID.
    // - [path] TestCaseId (required): The Testcase ID.
    // - [path] Iteration (required): The Iteration Number.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetTestStepResultAttachmentContent(const ProjectId: RawUtf8;
      const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
      const TestCaseId: RawUtf8; const Iteration: RawUtf8;
      const TestStepIndex: RawUtf8; const AttachmentId: RawUtf8;
      const Revision: RawUtf8 = '');


    // -----------------------------
    //  WORK ITEM APPROVALS METHODS
    // -----------------------------

    // deleteApprovals [delete] /projects/{projectId}/workitems/{workItemId}/approvals
    //
    // Summary: Deletes a list of Work Item Approvals.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteApprovals(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkitemApprovalsListDeleteRequest);

    // getWorkItemApprovals [get] /projects/{projectId}/workitems/{workItemId}/approvals
    //
    // Summary: Returns a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemApprovals(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemApprovalsListGetResponse;

    // patchWorkItemApprovals [patch] /projects/{projectId}/workitems/{workItemId}/approvals
    //
    // Summary: Updates a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItemApprovals(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkitemApprovalsListPatchRequest);

    // postWorkItemApprovals [post] /projects/{projectId}/workitems/{workItemId}/approvals
    //
    // Summary: Creates a list of WorkItem Approvals.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostWorkItemApprovals(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkitemApprovalsListPostRequest): TPolarionWorkitemApprovalsListPostResponse;

    // deleteApproval [delete] /projects/{projectId}/workitems/{workItemId}/approvals/{userId}
    //
    // Summary: Deletes the specified Work Item Approval.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] UserId (required): The User ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteApproval(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const UserId: RawUtf8);

    // getWorkItemApproval [get] /projects/{projectId}/workitems/{workItemId}/approvals/{userId}
    //
    // Summary: Returns the specified instance.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] UserId (required): The User ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemApproval(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const UserId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemApprovalsSingleGetResponse;

    // patchWorkItemApproval [patch] /projects/{projectId}/workitems/{workItemId}/approvals/{userId}
    //
    // Summary: Updates the specified instance.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] UserId (required): The User ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItemApproval(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const UserId: RawUtf8;
      const Payload: TPolarionWorkitemApprovalsSinglePatchRequest);


    // -------------------------------
    //  WORK ITEM ATTACHMENTS METHODS
    // -------------------------------

    // getWorkItemAttachments [get] /projects/{projectId}/workitems/{workItemId}/attachments
    //
    // Summary: Returns a list of  Work Item Attachments.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] WorkItemId (required)
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemAttachments(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemAttachmentsListGetResponse;

    // postWorkItemAttachments [post] /projects/{projectId}/workitems/{workItemId}/attachments
    //
    // Summary: Creates a list of Work Item Attachments.
    // Description:
    //   Files are identified by order or optionally by the 'lid' attribute. See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] WorkItemId (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostWorkItemAttachments(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8): TPolarionWorkitemAttachmentsListPostResponse;

    // deleteWorkItemAttachment [delete] /projects/{projectId}/workitems/{workItemId}/attachments/{attachmentId}
    //
    // Summary: Deletes the specified Work Item Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] AttachmentId (required): The Attachment ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteWorkItemAttachment(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const AttachmentId: RawUtf8);

    // getWorkItemAttachment [get] /projects/{projectId}/workitems/{workItemId}/attachments/{attachmentId}
    //
    // Summary: Returns the specified Work Item Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkItemAttachment(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const AttachmentId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemAttachmentsSingleGetResponse;

    // patchWorkItemAttachment [patch] /projects/{projectId}/workitems/{workItemId}/attachments/{attachmentId}
    //
    // Summary: Updates the specified Work Item Attachment.
    // Description:
    //   See more in the <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871" target="_blank">REST API User Guide</a>.
    //
    // Params:
    // - [path] ProjectId (required)
    // - [path] WorkItemId (required)
    // - [path] AttachmentId (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchWorkItemAttachment(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const AttachmentId: RawUtf8);

    // getWorkItemAttachmentContent [get] /projects/{projectId}/workitems/{workItemId}/attachments/{attachmentId}/content
    //
    // Summary: Downloads the file content for a specified Work Item Attachment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] AttachmentId (required): The Attachment ID.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetWorkItemAttachmentContent(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const AttachmentId: RawUtf8;
      const Revision: RawUtf8 = '');


    // ---------------------------
    //  LINKED WORK ITEMS METHODS
    // ---------------------------

    // getBacklinkedWorkItems [get] /projects/{projectId}/workitems/{workItemId}/backlinkedworkitems
    //
    // Summary: Returns a list of Backlinked Work Items.
    // Description:
    //   Returns the incoming links from other Work Items (also known as backlinks). Does not pertain to External links.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetBacklinkedWorkItems(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionLinkedworkitemsListGetResponse;

    // postBacklinkedWorkItems [post] /projects/{projectId}/workitems/{workItemId}/backlinkedworkitems
    //
    // Summary: Creates a list of Backlinked Work Items.
    // Description:
    //   Creates incoming links from other Work Items (backlinks). Does not pertain to External links.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostBacklinkedWorkItems(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionBacklinkedworkitemsListPostRequest): TPolarionLinkedworkitemsListPostResponse;

    // deleteLinkedWorkItems [delete] /projects/{projectId}/workitems/{workItemId}/linkedworkitems
    //
    // Summary: Deletes a list of Linked Work Items.
    // Description:
    //   Deletes the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteLinkedWorkItems(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionLinkedworkitemsListDeleteRequest);

    // getLinkedWorkItems [get] /projects/{projectId}/workitems/{workItemId}/linkedworkitems
    //
    // Summary: Returns a list of Linked Work Items.
    // Description:
    //   Returns the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLinkedWorkItems(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionLinkedworkitemsListGetResponse;

    // postLinkedWorkItems [post] /projects/{projectId}/workitems/{workItemId}/linkedworkitems
    //
    // Summary: Creates a list of Linked Work Items.
    // Description:
    //   Creates the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostLinkedWorkItems(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionLinkedworkitemsListPostRequest): TPolarionLinkedworkitemsListPostResponse;

    // deleteLinkedWorkItem [delete] /projects/{projectId}/workitems/{workItemId}/linkedworkitems/{roleId}/{targetProjectId}/{linkedWorkItemId}
    //
    // Summary: Deletes the specified Linked Work Item.
    // Description:
    //   Deletes the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RoleId (required): The Role ID.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] LinkedWorkItemId (required): The Linked Work Item ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteLinkedWorkItem(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
      const LinkedWorkItemId: RawUtf8);

    // getLinkedWorkItem [get] /projects/{projectId}/workitems/{workItemId}/linkedworkitems/{roleId}/{targetProjectId}/{linkedWorkItemId}
    //
    // Summary: Returns the specified Linked Work Item.
    // Description:
    //   Returns the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RoleId (required): The Role ID.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] LinkedWorkItemId (required): The Linked Work Item ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetLinkedWorkItem(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
      const LinkedWorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionLinkedworkitemsSingleGetResponse;

    // patchLinkedWorkItem [patch] /projects/{projectId}/workitems/{workItemId}/linkedworkitems/{roleId}/{targetProjectId}/{linkedWorkItemId}
    //
    // Summary: Updates the specified Linked Work Item.
    // Description:
    //   Updates the direct outgoing links to other Work Items. (The same as the corresponding Java API method.)  Does not pertain to external links or backlinks.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RoleId (required): The Role ID.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] LinkedWorkItemId (required): The Linked Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchLinkedWorkItem(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
      const LinkedWorkItemId: RawUtf8;
      const Payload: TPolarionLinkedworkitemsSinglePatchRequest);


    // ----------------------------
    //  WORK ITEM COMMENTS METHODS
    // ----------------------------

    // getComments [get] /projects/{projectId}/workitems/{workItemId}/comments
    //
    // Summary: Returns a list of Work Item Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetComments(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemCommentsListGetResponse;

    // postComments [post] /projects/{projectId}/workitems/{workItemId}/comments
    //
    // Summary: Creates a list of Work Item Comments.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostComments(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkitemCommentsListPostRequest): TPolarionWorkitemCommentsListPostResponse;

    // getComment [get] /projects/{projectId}/workitems/{workItemId}/comments/{commentId}
    //
    // Summary: Returns the specified Work Item Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] CommentId (required): The Comment ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetComment(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const CommentId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkitemCommentsSingleGetResponse;

    // patchComment [patch] /projects/{projectId}/workitems/{workItemId}/comments/{commentId}
    //
    // Summary: Updates the specified Work Item Comment.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] CommentId (required): The Comment ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchComment(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const CommentId: RawUtf8;
      const Payload: TPolarionWorkitemCommentsSinglePatchRequest);


    // --------------------------------------
    //  EXTERNALLY LINKED WORK ITEMS METHODS
    // --------------------------------------

    // deleteExternallyLinkedWorkItems [delete] /projects/{projectId}/workitems/{workItemId}/externallylinkedworkitems
    //
    // Summary: Deletes a list of Externally Linked Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteExternallyLinkedWorkItems(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8;
      const Payload: TPolarionExternallylinkedworkitemsListDeleteRequest);

    // getExternallyLinkedWorkItems [get] /projects/{projectId}/workitems/{workItemId}/externallylinkedworkitems
    //
    // Summary: Returns a list of Externally Linked Work Items.
    // Description:
    //   Returns the external links to other Work Items. (The same as the corresponding Java API method.)
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetExternallyLinkedWorkItems(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionExternallylinkedworkitemsListGetResponse;

    // postExternallyLinkedWorkItems [post] /projects/{projectId}/workitems/{workItemId}/externallylinkedworkitems
    //
    // Summary: Creates a list of Externally Linked Work Items.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostExternallyLinkedWorkItems(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8;
      const Payload: TPolarionExternallylinkedworkitemsListPostRequest): TPolarionExternallylinkedworkitemsListPostResponse;

    // deleteExternallyLinkedWorkItem [delete] /projects/{projectId}/workitems/{workItemId}/externallylinkedworkitems/{roleId}/{hostname}/{targetProjectId}/{linkedWorkItemId}
    //
    // Summary: Deletes the specified Externally Linked Work Item.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RoleId (required): The Role ID.
    // - [path] Hostname (required): The Target Hostname.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] LinkedWorkItemId (required): The Linked Work Item ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteExternallyLinkedWorkItem(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RoleId: RawUtf8; const Hostname: RawUtf8;
      const TargetProjectId: RawUtf8; const LinkedWorkItemId: RawUtf8);

    // getExternallyLinkedWorkItem [get] /projects/{projectId}/workitems/{workItemId}/externallylinkedworkitems/{roleId}/{hostname}/{targetProjectId}/{linkedWorkItemId}
    //
    // Summary: Returns the specified Externally Linked Work Item.
    // Description:
    //   Returns the external links to other Work Items. (The same as the corresponding Java API method.)
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] RoleId (required): The Role ID.
    // - [path] Hostname (required): The Target Hostname.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] LinkedWorkItemId (required): The Linked Work Item ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetExternallyLinkedWorkItem(const ProjectId: RawUtf8;
      const WorkItemId: RawUtf8; const RoleId: RawUtf8; const Hostname: RawUtf8;
      const TargetProjectId: RawUtf8; const LinkedWorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionExternallylinkedworkitemsSingleGetResponse;


    // ----------------------------
    //  FEATURE SELECTIONS METHODS
    // ----------------------------

    // getFeatureSelections [get] /projects/{projectId}/workitems/{workItemId}/featureselections
    //
    // Summary: Returns a list of Feature Selections.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetFeatureSelections(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionFeatureselectionsListGetResponse;

    // getFeatureSelection [get] /projects/{projectId}/workitems/{workItemId}/featureselections/{selectionTypeId}/{targetProjectId}/{targetWorkItemId}
    //
    // Summary: Returns the specified Feature Selection.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] SelectionTypeId (required): The Selection Type ID.
    // - [path] TargetProjectId (required): The Target Project ID.
    // - [path] TargetWorkItemId (required): The Target Work Item ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetFeatureSelection(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const SelectionTypeId: RawUtf8; const TargetProjectId: RawUtf8;
      const TargetWorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionFeatureselectionsSingleGetResponse;


    // -------------------------------
    //  LINKED OSLC RESOURCES METHODS
    // -------------------------------

    // deleteOslcResources [delete] /projects/{projectId}/workitems/{workItemId}/linkedoslcresources
    //
    // Summary: Deletes a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteOslcResources(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionLinkedoslcresourcesListDeleteRequest);

    // getOslcResources [get] /projects/{projectId}/workitems/{workItemId}/linkedoslcresources
    //
    // Summary: Returns a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetOslcResources(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionLinkedoslcresourcesListGetResponse;

    // postOslcResources [post] /projects/{projectId}/workitems/{workItemId}/linkedoslcresources
    //
    // Summary: Creates a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostOslcResources(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionLinkedoslcresourcesListPostRequest): TPolarionLinkedoslcresourcesListPostResponse;


    // --------------------
    //  TEST STEPS METHODS
    // --------------------

    // deleteTestSteps [delete] /projects/{projectId}/workitems/{workItemId}/teststeps
    //
    // Summary: Deletes a list of Test Steps.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestSteps(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionTeststepsListDeleteRequest);

    // getTestSteps [get] /projects/{projectId}/workitems/{workItemId}/teststeps
    //
    // Summary: Returns a list of Test Steps.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestSteps(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepsListGetResponse;

    // patchTestSteps [patch] /projects/{projectId}/workitems/{workItemId}/teststeps
    //
    // Summary: Updates a list of Test Steps.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestSteps(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionTeststepsListPatchRequest);

    // postTestSteps [post] /projects/{projectId}/workitems/{workItemId}/teststeps
    //
    // Summary: Creates a list of Test Steps.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostTestSteps(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionTeststepsListPostRequest): TPolarionTeststepsListPostResponse;

    // deleteTestStep [delete] /projects/{projectId}/workitems/{workItemId}/teststeps/{testStepIndex}
    //
    // Summary: Deletes the specified Test Step.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] TestStepIndex (required): The Test Step index.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteTestStep(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const TestStepIndex: RawUtf8);

    // getTestStep [get] /projects/{projectId}/workitems/{workItemId}/teststeps/{testStepIndex}
    //
    // Summary: Returns the specified Test Step.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetTestStep(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const TestStepIndex: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionTeststepsSingleGetResponse;

    // patchTestStep [patch] /projects/{projectId}/workitems/{workItemId}/teststeps/{testStepIndex}
    //
    // Summary: Updates the specified Test Step.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] TestStepIndex (required): The Test Step index.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchTestStep(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const TestStepIndex: RawUtf8;
      const Payload: TPolarionTeststepsSinglePatchRequest);


    // --------------------------------
    //  WORK ITEM WORK RECORDS METHODS
    // --------------------------------

    // deleteWorkRecords [delete] /projects/{projectId}/workitems/{workItemId}/workrecords
    //
    // Summary: Deletes a list of Work Records.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteWorkRecords(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkrecordsListDeleteRequest);

    // getWorkRecords [get] /projects/{projectId}/workitems/{workItemId}/workrecords
    //
    // Summary: Returns a list of instances.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkRecords(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkrecordsListGetResponse;

    // postWorkRecords [post] /projects/{projectId}/workitems/{workItemId}/workrecords
    //
    // Summary: Creates a list of Work Records.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostWorkRecords(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const Payload: TPolarionWorkrecordsListPostRequest): TPolarionWorkrecordsListPostResponse;

    // deleteWorkRecord [delete] /projects/{projectId}/workitems/{workItemId}/workrecords/{workRecordId}
    //
    // Summary: Deletes the specified Work Record.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] WorkRecordId (required): The Work Record ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure DeleteWorkRecord(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const WorkRecordId: RawUtf8);

    // getWorkRecord [get] /projects/{projectId}/workitems/{workItemId}/workrecords/{workRecordId}
    //
    // Summary: Returns the specified instance.
    //
    // Params:
    // - [path] ProjectId (required): The Project ID.
    // - [path] WorkItemId (required): The Work Item ID.
    // - [path] WorkRecordId (required): The Work Record ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetWorkRecord(const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
      const WorkRecordId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionWorkrecordsSingleGetResponse;


    // ---------------------------
    //  PROJECT TEMPLATES METHODS
    // ---------------------------

    // getProjectTemplates [get] /projecttemplates
    //
    // Summary: Returns a list of Project Templates.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetProjectTemplates(const Fields: TPolarionSparseFields;
      PageSize: integer = 0; PageNumber: integer = 0;
      const Include: RawUtf8 = ''): TPolarionProjecttemplatesListGetResponse;


    // -------------------
    //  REVISIONS METHODS
    // -------------------

    // getRevisions [get] /revisions
    //
    // Summary: Returns a list of instances.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetRevisions(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = '';
      const Sort: RawUtf8 = ''): TPolarionRevisionsListGetResponse;

    // getRevision [get] /revisions/{repositoryName}/{revision}
    //
    // Summary: Returns the specified instance.
    //
    // Params:
    // - [path] RepositoryName (required): The Repository Name.
    // - [path] Revision (required): The revision ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetRevision(const RepositoryName: RawUtf8; const Revision: RawUtf8;
      const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionRevisionsSingleGetResponse;


    // ---------------
    //  ROLES METHODS
    // ---------------

    // getRole [get] /roles/{roleId}
    //
    // Summary: Returns the specified Global Role.
    //
    // Params:
    // - [path] RoleId (required): The Role ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetRole(const RoleId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = ''): TPolarionGlobalrolesSingleGetResponse;


    // ---------------
    //  USERS METHODS
    // ---------------

    // getCurrentUser [get] /user
    //
    // Summary: Returns the current User.
    //
    // Params:
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetCurrentUser(const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionUsersSingleGetResponse;

    // getUsers [get] /users
    //
    // Summary: Returns a list of Users.
    //
    // Params:
    // - [query] PageSize: Limit the number of entities returned in a single response.
    // See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] PageNumber: Specify the page number to be returned. Counting starts
    // from 1. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Query: The query string.
    // - [query] Sort: The sort string.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetUsers(const Fields: TPolarionSparseFields; PageSize: integer = 0;
      PageNumber: integer = 0; const Include: RawUtf8 = '';
      const Query: RawUtf8 = ''; const Sort: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionUsersListGetResponse;

    // postUsers [post] /users
    //
    // Summary: Creates a list of Users.
    //
    // Params:
    // - [body] Payload  (required)
    //
    // Responses:
    // - 201 (main): Created
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function PostUsers(
      const Payload: TPolarionUsersListPostRequest): TPolarionUsersListPostResponse;

    // getUser [get] /users/{userId}
    //
    // Summary: Returns the specified User.
    //
    // Params:
    // - [path] UserId (required): The User ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetUser(const UserId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionUsersSingleGetResponse;

    // patchUser [patch] /users/{userId}
    //
    // Summary: Updates the specified User.
    //
    // Params:
    // - [path] UserId (required): The User ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure PatchUser(const UserId: RawUtf8;
      const Payload: TPolarionUsersSinglePatchRequest);

    // getAvatar [get] /users/{userId}/actions/getAvatar
    //
    // Summary: Returns the specified User Avatar.
    //
    // Params:
    // - [path] UserId (required): The User ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure GetAvatar(const UserId: RawUtf8);

    // setLicense [post] /users/{userId}/actions/setLicense
    //
    // Summary: Sets the User's license.
    //
    // Params:
    // - [path] UserId (required): The User ID.
    // - [body] Payload  (required)
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure SetLicense(const UserId: RawUtf8;
      const Payload: TPolarionSetLicenseRequestBody);

    // updateAvatar [post] /users/{userId}/actions/updateAvatar
    //
    // Summary: Updates the specified User Avatar.
    //
    // Params:
    // - [path] UserId (required): The User ID.
    //
    // Responses:
    // - 204 (main): No Content
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 409: Conflict
    // - 413: Request Entity Too Large
    // - 415: Unsupported Media Type
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    procedure UpdateAvatar(const UserId: RawUtf8);


    // ---------------------
    //  USER GROUPS METHODS
    // ---------------------

    // getUserGroup [get] /usergroups/{groupId}
    //
    // Summary: Returns the specified User Group.
    //
    // Params:
    // - [path] GroupId (required): The Group ID.
    // - [query] Fields: Filter returned resource fields. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Include: Include related entities. See <a href="https://docs.sw.siemens.com/en-US/doc/230235217/PL20250606201928474.polarion_help_sc.xid2134849/xid2134871"
    // target="_blank">REST API User Guide</a> for details.
    // - [query] Revision: The revision ID.
    //
    // Responses:
    // - 200 (main): OK
    // - 400: Bad Request
    // - 401: Unauthorized
    // - 403: Forbidden
    // - 404: Not Found
    // - 406: Not Acceptable
    // - 4XX-5XX [EPolarionErrors]: Error responses have the following structure:
    // - 500: Internal Server Error
    // - 503: Service Unavailable
    function GetUserGroup(const GroupId: RawUtf8; const Fields: TPolarionSparseFields;
      const Include: RawUtf8 = '';
      const Revision: RawUtf8 = ''): TPolarionUsergroupsSingleGetResponse;

    // access to the associated HTTP/JSON client instance
    property JsonClient: IJsonClient
      read fClient write fClient;
  end;


implementation


{ ************ Custom Exceptions }

{ EPolarionErrors }

constructor EPolarionErrors.CreateResp(const Format: RawUtf8;
  const Args: array of const; const Resp: TJsonResponse);
begin
  inherited CreateResp(Format, Args, Resp);
  LoadJson(fError, Resp.Content, TypeInfo(TPolarionErrors));
end;


{ ************ Main TPolarionClient Class }

{ TPolarionClient}

constructor TPolarionClient.Create(const aClient: IJsonClient);
begin
  fClient := aClient;
  fClient.Options := OPENAPI_OPTIONS;
  fClient.UrlEncoder := OPENAPI_URLENCODER;
end;

function TPolarionClient.GetGlobalFieldsMetadata(const ResourceType: RawUtf8;
  const TargetType: RawUtf8): TPolarionFieldsMetadataActionResponseBody;
begin
  fClient.Request('GET', '/actions/getFieldsMetadata', [], [
    'resourceType', ResourceType,
    'targetType', TargetType], [],
    result, TypeInfo(TPolarionFieldsMetadataActionResponseBody));
end;

function TPolarionClient.GetAllDocuments(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentsListGetResponse;
begin
  fClient.Request('GET', '/all/documents', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentsListGetResponse));
end;

function TPolarionClient.BranchDocuments(
  const Payload: TPolarionBranchDocumentsRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/all/documents/actions/branch', [], [], [],
    Payload, result, TypeInfo(TPolarionBranchDocumentsRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetAllPages(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionPagesListGetResponse;
begin
  fClient.Request('GET', '/all/pages', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPagesListGetResponse));
end;

procedure TPolarionClient.DeleteAllWorkItems(
  const Payload: TPolarionWorkitemsListDeleteRequest);
begin
  fClient.Request('DELETE', '/all/workitems', [], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemsListDeleteRequest), nil);
end;

function TPolarionClient.GetAllWorkItems(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemsListGetResponse;
begin
  fClient.Request('GET', '/all/workitems', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemsListGetResponse));
end;

procedure TPolarionClient.PatchAllWorkItems(
  const Payload: TPolarionWorkitemsListPatchRequest; const WorkflowAction: RawUtf8);
begin
  fClient.Request('PATCH', '/all/workitems', [], [
    'workflowAction', WorkflowAction], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemsListPatchRequest), nil);
end;

function TPolarionClient.PostGlobalCustomFields(
  const Payload: TPolarionCustomfieldsListPostRequest): TPolarionCustomfieldsListPostResponse;
begin
  fClient.Request('POST', '/customfields', [], [], [],
    Payload, result, TypeInfo(TPolarionCustomfieldsListPostRequest), TypeInfo(TPolarionCustomfieldsListPostResponse));
end;

procedure TPolarionClient.DeleteGlobalCustomFields(const ResourceType: RawUtf8;
  const TargetType: RawUtf8);
begin
  fClient.Request('DELETE', '/customfields/%/%', [ResourceType, TargetType], [], []);
end;

function TPolarionClient.GetGlobalCustomFields(const ResourceType: RawUtf8;
  const TargetType: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionCustomfieldsSingleGetResponse;
begin
  fClient.Request('GET', '/customfields/%/%', [ResourceType, TargetType], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionCustomfieldsSingleGetResponse));
end;

procedure TPolarionClient.PatchGlobalCustomFields(const ResourceType: RawUtf8;
  const TargetType: RawUtf8; const Payload: TPolarionCustomfieldsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/customfields/%/%', [ResourceType, TargetType], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionCustomfieldsSinglePatchRequest), nil);
end;

function TPolarionClient.GetGlobalEnumerations(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer): TPolarionEnumerationsListGetResponse;
begin
  fClient.Request('GET', '/enumerations', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionEnumerationsListGetResponse));
end;

function TPolarionClient.PostGlobalEnumeration(
  const Payload: TPolarionEnumerationsListPostRequest): TPolarionEnumerationsListPostResponse;
begin
  fClient.Request('POST', '/enumerations', [], [], [],
    Payload, result, TypeInfo(TPolarionEnumerationsListPostRequest), TypeInfo(TPolarionEnumerationsListPostResponse));
end;

procedure TPolarionClient.DeleteGlobalEnumeration(const EnumContext: RawUtf8;
  const EnumName: RawUtf8; const TargetType: RawUtf8);
begin
  fClient.Request('DELETE', '/enumerations/%/%/%', [EnumContext, EnumName, TargetType], [], []);
end;

function TPolarionClient.GetGlobalEnumeration(const EnumContext: RawUtf8;
  const EnumName: RawUtf8; const TargetType: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionEnumerationsSingleGetResponse;
begin
  fClient.Request('GET', '/enumerations/%/%/%', [EnumContext, EnumName, TargetType], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionEnumerationsSingleGetResponse));
end;

procedure TPolarionClient.PatchGlobalEnumeration(const EnumContext: RawUtf8;
  const EnumName: RawUtf8; const TargetType: RawUtf8;
  const Payload: TPolarionEnumerationsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/enumerations/%/%/%', [EnumContext, EnumName, TargetType], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionEnumerationsSinglePatchRequest), nil);
end;

function TPolarionClient.GetDefaultIcons(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer): TPolarionIconsListGetResponse;
begin
  fClient.Request('GET', '/enumerations/defaulticons', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsListGetResponse));
end;

function TPolarionClient.GetDefaultIcon(const IconId: RawUtf8;
  const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;
begin
  fClient.Request('GET', '/enumerations/defaulticons/%', [IconId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsSingleGetResponse));
end;

function TPolarionClient.GetGlobalIcons(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer): TPolarionIconsListGetResponse;
begin
  fClient.Request('GET', '/enumerations/icons', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsListGetResponse));
end;

function TPolarionClient.PostGlobalIcons(): TPolarionIconsListPostResponse;
begin
  fClient.Request('POST', '/enumerations/icons', [], [], [],
    result, TypeInfo(TPolarionIconsListPostResponse));
end;

function TPolarionClient.GetGlobalIcon(const IconId: RawUtf8;
  const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;
begin
  fClient.Request('GET', '/enumerations/icons/%', [IconId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsSingleGetResponse));
end;

function TPolarionClient.GetJobs(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const ProjectId: RawUtf8): TPolarionJobsListGetResponse;
begin
  fClient.Request('GET', '/jobs', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'projectId', ProjectId], [],
    result, TypeInfo(TPolarionJobsListGetResponse));
end;

function TPolarionClient.GetJob(const JobId: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionJobsSingleGetResponse;
begin
  fClient.Request('GET', '/jobs/%', [JobId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionJobsSingleGetResponse));
end;

procedure TPolarionClient.GetJobResultFileContent(const JobId: RawUtf8;
  const Filename: RawUtf8);
begin
  fClient.Request('GET', '/jobs/%/actions/download/%', [JobId, Filename], [], []);
end;

procedure TPolarionClient.GetJobLogContent(const JobId: RawUtf8);
begin
  fClient.Request('GET', '/jobs/%/log/content', [JobId], [], []);
end;

function TPolarionClient.ExecuteJob(
  const Payload: TPolarionExecuteJobRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/jobs/actions/execute', [], [], [],
    Payload, result, TypeInfo(TPolarionExecuteJobRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetLicense(const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionLicenseSingleGetResponse;
begin
  fClient.Request('GET', '/license', [], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionLicenseSingleGetResponse));
end;

procedure TPolarionClient.PatchLicense(
  const Payload: TPolarionLicenseSinglePatchRequest);
begin
  fClient.Request('PATCH', '/license', [], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLicenseSinglePatchRequest), nil);
end;

function TPolarionClient.GetLicenseAssignments(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  ActiveOnly: boolean): TPolarionLicenseAssignmentsListGetResponse;
begin
  fClient.Request('GET', '/license/assignments', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'activeOnly', ActiveOnly], [],
    result, TypeInfo(TPolarionLicenseAssignmentsListGetResponse));
end;

procedure TPolarionClient.PatchLicenseAssignments(
  const Payload: TPolarionLicenseAssignmentsListPatchRequest);
begin
  fClient.Request('PATCH', '/license/assignments', [], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLicenseAssignmentsListPatchRequest), nil);
end;

function TPolarionClient.GetLicenseAssignmentsForUser(const UserId: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionLicenseAssignmentsSingleGetResponse;
begin
  fClient.Request('GET', '/license/assignments/%', [UserId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionLicenseAssignmentsSingleGetResponse));
end;

procedure TPolarionClient.DeleteLicenseSlots(const TypeId: RawUtf8;
  const Payload: TPolarionLicenseSlotsListDeleteRequest);
begin
  fClient.Request('DELETE', '/license/types/%/slots', [TypeId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLicenseSlotsListDeleteRequest), nil);
end;

function TPolarionClient.GetLicenseSlots(const TypeId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionLicenseSlotsListGetResponse;
begin
  fClient.Request('GET', '/license/types/%/slots', [TypeId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionLicenseSlotsListGetResponse));
end;

function TPolarionClient.PostLicenseSlots(const TypeId: RawUtf8;
  const Payload: TPolarionLicenseSlotsListPostRequest): TPolarionLicenseSlotsListPostResponse;
begin
  fClient.Request('POST', '/license/types/%/slots', [TypeId], [], [],
    Payload, result, TypeInfo(TPolarionLicenseSlotsListPostRequest), TypeInfo(TPolarionLicenseSlotsListPostResponse));
end;

function TPolarionClient.GetLicenseSlot(const TypeId: RawUtf8; const Model: RawUtf8;
  const Group: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionLicenseSlotsSingleGetResponse;
begin
  fClient.Request('GET', '/license/types/%/slots/%/%', [TypeId, Model, Group], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionLicenseSlotsSingleGetResponse));
end;

function TPolarionClient.GetMetadata(const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionMetadataSingleGetResponse;
begin
  fClient.Request('GET', '/metadata', [], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionMetadataSingleGetResponse));
end;

function TPolarionClient.GetGlobalPages(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8): TPolarionPagesListGetResponse;
begin
  fClient.Request('GET', '/pages', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort], [],
    result, TypeInfo(TPolarionPagesListGetResponse));
end;

function TPolarionClient.GetProjects(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionProjectsListGetResponse;
begin
  fClient.Request('GET', '/projects', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionProjectsListGetResponse));
end;

function TPolarionClient.DeleteProject(
  const ProjectId: RawUtf8): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('DELETE', '/projects/%', [ProjectId], [], [],
    result, TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetProject(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionProjectsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%', [ProjectId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionProjectsSingleGetResponse));
end;

procedure TPolarionClient.PatchProject(const ProjectId: RawUtf8;
  const Payload: TPolarionProjectsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionProjectsSinglePatchRequest), nil);
end;

function TPolarionClient.GetProjectFieldsMetadata(const ProjectId: RawUtf8;
  const ResourceType: RawUtf8;
  const TargetType: RawUtf8): TPolarionFieldsMetadataActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/actions/getFieldsMetadata', [ProjectId], [
    'resourceType', ResourceType,
    'targetType', TargetType], [],
    result, TypeInfo(TPolarionFieldsMetadataActionResponseBody));
end;

function TPolarionClient.MoveProjectAction(const ProjectId: RawUtf8;
  const Payload: TPolarionMoveProjectRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/actions/moveProject', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionMoveProjectRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.UnmarkProject(
  const ProjectId: RawUtf8): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/actions/unmarkProject', [ProjectId], [], [],
    result, TypeInfo(TPolarionJobsSinglePostResponse));
end;

procedure TPolarionClient.DeleteCollections(const ProjectId: RawUtf8;
  const Payload: TPolarionCollectionsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/collections', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionCollectionsListDeleteRequest), nil);
end;

function TPolarionClient.GetCollections(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionCollectionsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/collections', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionCollectionsListGetResponse));
end;

function TPolarionClient.PostCollections(const ProjectId: RawUtf8;
  const Payload: TPolarionCollectionsListPostRequest): TPolarionCollectionsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/collections', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionCollectionsListPostRequest), TypeInfo(TPolarionCollectionsListPostResponse));
end;

procedure TPolarionClient.DeleteCollection(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/collections/%', [ProjectId, CollectionId], [], []);
end;

function TPolarionClient.GetCollection(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionCollectionsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/collections/%', [ProjectId, CollectionId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionCollectionsSingleGetResponse));
end;

procedure TPolarionClient.PatchCollections(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const Payload: TPolarionCollectionsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/collections/%', [ProjectId, CollectionId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionCollectionsSinglePatchRequest), nil);
end;

procedure TPolarionClient.CloseCollection(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8);
begin
  fClient.Request('POST', '/projects/%/collections/%/actions/close', [ProjectId, CollectionId], [], []);
end;

procedure TPolarionClient.ReopenCollection(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8);
begin
  fClient.Request('POST', '/projects/%/collections/%/actions/reopen', [ProjectId, CollectionId], [], []);
end;

function TPolarionClient.ReuseCollection(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const Payload: TPolarionReuseCollectionRequestBody;
  const Revision: RawUtf8): TPolarionCollectionsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/collections/%/actions/reuse', [ProjectId, CollectionId], [
    'revision', Revision], [],
    Payload, result, TypeInfo(TPolarionReuseCollectionRequestBody), TypeInfo(TPolarionCollectionsSinglePostResponse));
end;

procedure TPolarionClient.DeleteCollectionsRelationship(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: TPolarionRelationshipsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/collections/%/relationships/%', [ProjectId, CollectionId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionRelationshipsListDeleteRequest), nil);
end;

function TPolarionClient.GetCollectionsRelationship(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const RelationshipId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Revision: RawUtf8): variant;
begin
  fClient.Request('GET', '/projects/%/collections/%/relationships/%', [ProjectId, CollectionId, RelationshipId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(variant));
end;

procedure TPolarionClient.PatchCollectionsRelationships(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('PATCH', '/projects/%/collections/%/relationships/%', [ProjectId, CollectionId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

procedure TPolarionClient.PostCollectionsRelationships(const ProjectId: RawUtf8;
  const CollectionId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('POST', '/projects/%/collections/%/relationships/%', [ProjectId, CollectionId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

function TPolarionClient.PostProjectCustomFields(const ProjectId: RawUtf8;
  const Payload: TPolarionCustomfieldsListPostRequest): TPolarionCustomfieldsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/customfields', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionCustomfieldsListPostRequest), TypeInfo(TPolarionCustomfieldsListPostResponse));
end;

procedure TPolarionClient.DeleteProjectCustomFields(const ProjectId: RawUtf8;
  const ResourceType: RawUtf8; const TargetType: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/customfields/%/%', [ProjectId, ResourceType, TargetType], [], []);
end;

function TPolarionClient.GetProjectCustomFields(const ProjectId: RawUtf8;
  const ResourceType: RawUtf8; const TargetType: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionCustomfieldsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/customfields/%/%', [ProjectId, ResourceType, TargetType], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionCustomfieldsSingleGetResponse));
end;

procedure TPolarionClient.PatchCustomField(const ProjectId: RawUtf8;
  const ResourceType: RawUtf8; const TargetType: RawUtf8;
  const Payload: TPolarionCustomfieldsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/customfields/%/%', [ProjectId, ResourceType, TargetType], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionCustomfieldsSinglePatchRequest), nil);
end;

function TPolarionClient.GetDocuments(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/documents', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentsListGetResponse));
end;

function TPolarionClient.GetAvailableEnumOptionsForDocumentType(
  const ProjectId: RawUtf8; const FieldId: RawUtf8; PageSize: integer;
  PageNumber: integer; const _Type: RawUtf8): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/documents/fields/%/actions/getAvailableOptions', [ProjectId, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'type', _Type], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

function TPolarionClient.GetProjectEnumerations(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer): TPolarionEnumerationsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/enumerations', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionEnumerationsListGetResponse));
end;

function TPolarionClient.PostProjectEnumeration(const ProjectId: RawUtf8;
  const Payload: TPolarionEnumerationsListPostRequest): TPolarionEnumerationsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/enumerations', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionEnumerationsListPostRequest), TypeInfo(TPolarionEnumerationsListPostResponse));
end;

procedure TPolarionClient.DeleteProjectEnumeration(const ProjectId: RawUtf8;
  const EnumContext: RawUtf8; const EnumName: RawUtf8; const TargetType: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/enumerations/%/%/%', [ProjectId, EnumContext, EnumName, TargetType], [], []);
end;

function TPolarionClient.GetProjectEnumeration(const ProjectId: RawUtf8;
  const EnumContext: RawUtf8; const EnumName: RawUtf8; const TargetType: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionEnumerationsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/enumerations/%/%/%', [ProjectId, EnumContext, EnumName, TargetType], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionEnumerationsSingleGetResponse));
end;

procedure TPolarionClient.PatchProjectEnumeration(const ProjectId: RawUtf8;
  const EnumContext: RawUtf8; const EnumName: RawUtf8; const TargetType: RawUtf8;
  const Payload: TPolarionEnumerationsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/enumerations/%/%/%', [ProjectId, EnumContext, EnumName, TargetType], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionEnumerationsSinglePatchRequest), nil);
end;

function TPolarionClient.GetProjectIcons(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer): TPolarionIconsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/enumerations/icons', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsListGetResponse));
end;

function TPolarionClient.PostProjectIcons(
  const ProjectId: RawUtf8): TPolarionIconsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/enumerations/icons', [ProjectId], [], [],
    result, TypeInfo(TPolarionIconsListPostResponse));
end;

function TPolarionClient.GetProjectIcon(const ProjectId: RawUtf8;
  const IconId: RawUtf8;
  const Fields: TPolarionSparseFields): TPolarionIconsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/enumerations/icons/%', [ProjectId, IconId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields[')], [],
    result, TypeInfo(TPolarionIconsSingleGetResponse));
end;

function TPolarionClient.GetPages(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionPagesListGetResponse;
begin
  fClient.Request('GET', '/projects/%/pages', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPagesListGetResponse));
end;

procedure TPolarionClient.DeletePlans(const ProjectId: RawUtf8;
  const Payload: TPolarionPlansListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/plans', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionPlansListDeleteRequest), nil);
end;

function TPolarionClient.GetPlans(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8; Templates: boolean): TPolarionPlansListGetResponse;
begin
  fClient.Request('GET', '/projects/%/plans', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision,
    'templates', Templates], [],
    result, TypeInfo(TPolarionPlansListGetResponse));
end;

function TPolarionClient.PostPlans(const ProjectId: RawUtf8;
  const Payload: TPolarionPlansListPostRequest): TPolarionPlansListPostResponse;
begin
  fClient.Request('POST', '/projects/%/plans', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionPlansListPostRequest), TypeInfo(TPolarionPlansListPostResponse));
end;

procedure TPolarionClient.DeletePlan(const ProjectId: RawUtf8; const PlanId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/plans/%', [ProjectId, PlanId], [], []);
end;

function TPolarionClient.GetPlan(const ProjectId: RawUtf8; const PlanId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionPlansSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/plans/%', [ProjectId, PlanId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPlansSingleGetResponse));
end;

procedure TPolarionClient.PatchPlan(const ProjectId: RawUtf8; const PlanId: RawUtf8;
  const Payload: TPolarionPlansSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/plans/%', [ProjectId, PlanId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionPlansSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeletePlanRelationship(const ProjectId: RawUtf8;
  const PlanId: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: TPolarionRelationshipsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/plans/%/relationships/%', [ProjectId, PlanId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionRelationshipsListDeleteRequest), nil);
end;

function TPolarionClient.GetPlanRelationship(const ProjectId: RawUtf8;
  const PlanId: RawUtf8; const RelationshipId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Revision: RawUtf8): variant;
begin
  fClient.Request('GET', '/projects/%/plans/%/relationships/%', [ProjectId, PlanId, RelationshipId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(variant));
end;

procedure TPolarionClient.PatchPlanRelationships(const ProjectId: RawUtf8;
  const PlanId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('PATCH', '/projects/%/plans/%/relationships/%', [ProjectId, PlanId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

procedure TPolarionClient.PostPlanRelationships(const ProjectId: RawUtf8;
  const PlanId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('POST', '/projects/%/plans/%/relationships/%', [ProjectId, PlanId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

function TPolarionClient.GetSpaceDocuments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8; const Query: RawUtf8;
  const Sort: RawUtf8): TPolarionDocumentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents', [ProjectId, SpaceId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort], [],
    result, TypeInfo(TPolarionDocumentsListGetResponse));
end;

function TPolarionClient.PostDocuments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8;
  const Payload: TPolarionDocumentsListPostRequest): TPolarionDocumentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents', [ProjectId, SpaceId], [], [],
    Payload, result, TypeInfo(TPolarionDocumentsListPostRequest), TypeInfo(TPolarionDocumentsListPostResponse));
end;

function TPolarionClient.GetDocument(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%', [ProjectId, SpaceId, DocumentName], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentsSingleGetResponse));
end;

procedure TPolarionClient.PatchDocument(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionDocumentsSinglePatchRequest; const WorkflowAction: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/documents/%', [ProjectId, SpaceId, DocumentName], [
    'workflowAction', WorkflowAction], [],
    Payload, {dummy:}self, TypeInfo(TPolarionDocumentsSinglePatchRequest), nil);
end;

function TPolarionClient.BranchDocument(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionBranchDocumentRequestBody;
  const Revision: RawUtf8): TPolarionDocumentsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/actions/branch', [ProjectId, SpaceId, DocumentName], [
    'revision', Revision], [],
    Payload, result, TypeInfo(TPolarionBranchDocumentRequestBody), TypeInfo(TPolarionDocumentsSinglePostResponse));
end;

function TPolarionClient.CopyDocument(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionCopyDocumentRequestBody;
  const Revision: RawUtf8): TPolarionDocumentsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/actions/copy', [ProjectId, SpaceId, DocumentName], [
    'revision', Revision], [],
    Payload, result, TypeInfo(TPolarionCopyDocumentRequestBody), TypeInfo(TPolarionDocumentsSinglePostResponse));
end;

function TPolarionClient.MergeDocumentFromMaster(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionMergeDocumentRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/actions/mergeFromMaster', [ProjectId, SpaceId, DocumentName], [], [],
    Payload, result, TypeInfo(TPolarionMergeDocumentRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.MergeDocumentToMaster(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionMergeDocumentRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/actions/mergeToMaster', [ProjectId, SpaceId, DocumentName], [], [],
    Payload, result, TypeInfo(TPolarionMergeDocumentRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetDocumentAttachments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/attachments', [ProjectId, SpaceId, DocumentName], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentAttachmentsListGetResponse));
end;

function TPolarionClient.PostDocumentItemAttachments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8;
  const DocumentName: RawUtf8): TPolarionDocumentAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/attachments', [ProjectId, SpaceId, DocumentName], [], [],
    result, TypeInfo(TPolarionDocumentAttachmentsListPostResponse));
end;

function TPolarionClient.GetDocumentAttachment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const AttachmentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/attachments/%', [ProjectId, SpaceId, DocumentName, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchDocumentAttachment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/documents/%/attachments/%', [ProjectId, SpaceId, DocumentName, AttachmentId], [], []);
end;

procedure TPolarionClient.GetDocumentAttachmentContent(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const AttachmentId: RawUtf8;
  const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/attachments/%/content', [ProjectId, SpaceId, DocumentName, AttachmentId], [
    'revision', Revision], []);
end;

function TPolarionClient.GetDocumentComments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentCommentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/comments', [ProjectId, SpaceId, DocumentName], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentCommentsListGetResponse));
end;

function TPolarionClient.PostDocumentComments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionDocumentCommentsListPostRequest): TPolarionDocumentCommentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/comments', [ProjectId, SpaceId, DocumentName], [], [],
    Payload, result, TypeInfo(TPolarionDocumentCommentsListPostRequest), TypeInfo(TPolarionDocumentCommentsListPostResponse));
end;

function TPolarionClient.GetDocumentComment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const CommentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentCommentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/comments/%', [ProjectId, SpaceId, DocumentName, CommentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentCommentsSingleGetResponse));
end;

procedure TPolarionClient.PatchDocumentComment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const CommentId: RawUtf8;
  const Payload: TPolarionDocumentCommentsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/documents/%/comments/%', [ProjectId, SpaceId, DocumentName, CommentId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionDocumentCommentsSinglePatchRequest), nil);
end;

function TPolarionClient.GetAvailableEnumOptionsForDocument(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const FieldId: RawUtf8;
  PageSize: integer; PageNumber: integer): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/fields/%/actions/getAvailableOptions', [ProjectId, SpaceId, DocumentName, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

function TPolarionClient.GetCurrentEnumerationOptionsForDocument(
  const ProjectId: RawUtf8; const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const FieldId: RawUtf8; PageSize: integer; PageNumber: integer;
  const Revision: RawUtf8): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/fields/%/actions/getCurrentOptions', [ProjectId, SpaceId, DocumentName, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'revision', Revision], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

function TPolarionClient.GetDocumentParts(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentPartsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/parts', [ProjectId, SpaceId, DocumentName], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentPartsListGetResponse));
end;

function TPolarionClient.PostDocumentParts(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8;
  const Payload: TPolarionDocumentPartsListPostRequest): TPolarionDocumentPartsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/parts', [ProjectId, SpaceId, DocumentName], [], [],
    Payload, result, TypeInfo(TPolarionDocumentPartsListPostRequest), TypeInfo(TPolarionDocumentPartsListPostResponse));
end;

function TPolarionClient.GetDocumentPart(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const PartId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionDocumentPartsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/documents/%/parts/%', [ProjectId, SpaceId, DocumentName, PartId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionDocumentPartsSingleGetResponse));
end;

procedure TPolarionClient.MoveDocumentParts(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const DocumentName: RawUtf8; const PartId: RawUtf8;
  const Payload: TPolarionMoveDocumentPartRequestBody);
begin
  fClient.Request('POST', '/projects/%/spaces/%/documents/%/parts/%/actions/move', [ProjectId, SpaceId, DocumentName, PartId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionMoveDocumentPartRequestBody), nil);
end;

function TPolarionClient.GetSpacePages(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8; const Query: RawUtf8;
  const Sort: RawUtf8): TPolarionPagesListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages', [ProjectId, SpaceId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort], [],
    result, TypeInfo(TPolarionPagesListGetResponse));
end;

function TPolarionClient.PostPages(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
  const Payload: TPolarionPagesListPostRequest): TPolarionPagesListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/pages', [ProjectId, SpaceId], [], [],
    Payload, result, TypeInfo(TPolarionPagesListPostRequest), TypeInfo(TPolarionPagesListPostResponse));
end;

procedure TPolarionClient.DeletePage(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/spaces/%/pages/%', [ProjectId, SpaceId, PageName], [], []);
end;

function TPolarionClient.GetPage(const ProjectId: RawUtf8; const SpaceId: RawUtf8;
  const PageName: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8; const Revision: RawUtf8): TPolarionPagesSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%', [ProjectId, SpaceId, PageName], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPagesSingleGetResponse));
end;

procedure TPolarionClient.PatchRichPage(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8;
  const Payload: TPolarionPagesSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/pages/%', [ProjectId, SpaceId, PageName], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionPagesSinglePatchRequest), nil);
end;

function TPolarionClient.GetPageAttachments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionPageAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/attachments', [ProjectId, SpaceId, PageName], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPageAttachmentsListGetResponse));
end;

function TPolarionClient.PostPageAttachments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8;
  const PageName: RawUtf8): TPolarionPageAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/pages/%/attachments', [ProjectId, SpaceId, PageName], [], [],
    result, TypeInfo(TPolarionPageAttachmentsListPostResponse));
end;

procedure TPolarionClient.DeletePageAttachment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/spaces/%/pages/%/attachments/%', [ProjectId, SpaceId, PageName, AttachmentId], [], []);
end;

function TPolarionClient.GetPageAttachment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const AttachmentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionPageAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/attachments/%', [ProjectId, SpaceId, PageName, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPageAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchPageAttachment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/pages/%/attachments/%', [ProjectId, SpaceId, PageName, AttachmentId], [], []);
end;

procedure TPolarionClient.GetPageAttachmentContent(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const AttachmentId: RawUtf8;
  const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/attachments/%/content', [ProjectId, SpaceId, PageName, AttachmentId], [
    'revision', Revision], []);
end;

function TPolarionClient.GetPageComments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionPageCommentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/comments', [ProjectId, SpaceId, PageName], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPageCommentsListGetResponse));
end;

function TPolarionClient.PostPageComments(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8;
  const Payload: TPolarionPageCommentsListPostRequest): TPolarionPageCommentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/spaces/%/pages/%/comments', [ProjectId, SpaceId, PageName], [], [],
    Payload, result, TypeInfo(TPolarionPageCommentsListPostRequest), TypeInfo(TPolarionPageCommentsListPostResponse));
end;

function TPolarionClient.GetPageComment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const CommentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionPageCommentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/comments/%', [ProjectId, SpaceId, PageName, CommentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPageCommentsSingleGetResponse));
end;

procedure TPolarionClient.PatchPageComment(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const CommentId: RawUtf8;
  const Payload: TPolarionPageCommentsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/pages/%/comments/%', [ProjectId, SpaceId, PageName, CommentId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionPageCommentsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeletePageRelationships(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: TPolarionRelationshipsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/spaces/%/pages/%/relationships/%', [ProjectId, SpaceId, PageName, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionRelationshipsListDeleteRequest), nil);
end;

function TPolarionClient.GetPageRelationships(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const RelationshipId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Revision: RawUtf8): variant;
begin
  fClient.Request('GET', '/projects/%/spaces/%/pages/%/relationships/%', [ProjectId, SpaceId, PageName, RelationshipId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(variant));
end;

procedure TPolarionClient.PatchPageRelationships(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: variant);
begin
  fClient.Request('PATCH', '/projects/%/spaces/%/pages/%/relationships/%', [ProjectId, SpaceId, PageName, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

procedure TPolarionClient.PostPageRelationships(const ProjectId: RawUtf8;
  const SpaceId: RawUtf8; const PageName: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: variant);
begin
  fClient.Request('POST', '/projects/%/spaces/%/pages/%/relationships/%', [ProjectId, SpaceId, PageName, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

procedure TPolarionClient.DeleteProjectTestParameterDefinitions(
  const ProjectId: RawUtf8;
  const Payload: TPolarionTestparameterDefinitionsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testparameterdefinitions', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestparameterDefinitionsListDeleteRequest), nil);
end;

function TPolarionClient.GetProjectTestParameterDefinitions(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8): TPolarionTestparameterDefinitionsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testparameterdefinitions', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsListGetResponse));
end;

function TPolarionClient.PostProjectTestParameterDefinitions(
  const ProjectId: RawUtf8;
  const Payload: TPolarionTestparameterDefinitionsListPostRequest): TPolarionTestparameterDefinitionsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testparameterdefinitions', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionTestparameterDefinitionsListPostRequest), TypeInfo(TPolarionTestparameterDefinitionsListPostResponse));
end;

procedure TPolarionClient.DeleteProjectTestParameterDefinition(
  const ProjectId: RawUtf8; const TestParamId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testparameterdefinitions/%', [ProjectId, TestParamId], [], []);
end;

function TPolarionClient.GetProjectTestParameterDefinition(const ProjectId: RawUtf8;
  const TestParamId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionTestparameterDefinitionsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testparameterdefinitions/%', [ProjectId, TestParamId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsSingleGetResponse));
end;

procedure TPolarionClient.DeleteTestRuns(const ProjectId: RawUtf8;
  const Payload: TPolarionTestrunsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testruns', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunsListDeleteRequest), nil);
end;

function TPolarionClient.GetTestRuns(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8; Templates: boolean): TPolarionTestrunsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision,
    'templates', Templates], [],
    result, TypeInfo(TPolarionTestrunsListGetResponse));
end;

procedure TPolarionClient.PatchTestRuns(const ProjectId: RawUtf8;
  const Payload: TPolarionTestrunsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunsListPatchRequest), nil);
end;

function TPolarionClient.PostTestRuns(const ProjectId: RawUtf8;
  const Payload: TPolarionTestrunsListPostRequest): TPolarionTestrunsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionTestrunsListPostRequest), TypeInfo(TPolarionTestrunsListPostResponse));
end;

procedure TPolarionClient.DeleteTestRun(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%', [ProjectId, TestRunId], [], []);
end;

function TPolarionClient.GetTestRun(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrunsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%', [ProjectId, TestRunId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrunsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestRun(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Payload: TPolarionTestrunsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%', [ProjectId, TestRunId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunsSinglePatchRequest), nil);
end;

function TPolarionClient.GetExportExcelTests(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Query: RawUtf8; const SortBy: RawUtf8;
  const Template: RawUtf8): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/actions/exportTestsToExcel', [ProjectId, TestRunId], [
    'query', Query,
    'sortBy', SortBy,
    'template', Template], [],
    result, TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetWorkflowActionsForTestRun(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; PageSize: integer; PageNumber: integer;
  const Revision: RawUtf8): TPolarionWorkflowActionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/testruns/%/actions/getWorkflowActions', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkflowActionsActionResponseBody));
end;

function TPolarionClient.ImportExcelTestResults(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/actions/importExcelTestResults', [ProjectId, TestRunId], [], [],
    result, TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.ImportXUnitTestResults(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/actions/importXUnitTestResults', [ProjectId, TestRunId], [], [],
    result, TypeInfo(TPolarionJobsSinglePostResponse));
end;

procedure TPolarionClient.DeleteTestRunAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8;
  const Payload: TPolarionTestrunAttachmentsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/attachments', [ProjectId, TestRunId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunAttachmentsListDeleteRequest), nil);
end;

function TPolarionClient.GetTestRunAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrunAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/attachments', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrunAttachmentsListGetResponse));
end;

function TPolarionClient.PostTestRunAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8): TPolarionTestrunAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/attachments', [ProjectId, TestRunId], [], [],
    result, TypeInfo(TPolarionTestrunAttachmentsListPostResponse));
end;

procedure TPolarionClient.DeleteTestRunAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/attachments/%', [ProjectId, TestRunId, AttachmentId], [], []);
end;

function TPolarionClient.GetTestRunAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const AttachmentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrunAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/attachments/%', [ProjectId, TestRunId, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrunAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestRunAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/attachments/%', [ProjectId, TestRunId, AttachmentId], [], []);
end;

procedure TPolarionClient.GetTestRunAttachmentContent(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const AttachmentId: RawUtf8; const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/testruns/%/attachments/%/content', [ProjectId, TestRunId, AttachmentId], [
    'revision', Revision], []);
end;

function TPolarionClient.GetTestRunComments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrunCommentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/comments', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrunCommentsListGetResponse));
end;

procedure TPolarionClient.PatchTestRunComments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Payload: TPolarionTestrunCommentsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/comments', [ProjectId, TestRunId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunCommentsListPatchRequest), nil);
end;

function TPolarionClient.PostTestRunComments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8;
  const Payload: TPolarionTestrunCommentsListPostRequest): TPolarionTestrunCommentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/comments', [ProjectId, TestRunId], [], [],
    Payload, result, TypeInfo(TPolarionTestrunCommentsListPostRequest), TypeInfo(TPolarionTestrunCommentsListPostResponse));
end;

function TPolarionClient.GetTestRunComment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const CommentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrunCommentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/comments/%', [ProjectId, TestRunId, CommentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrunCommentsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestRunComment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const CommentId: RawUtf8;
  const Payload: TPolarionTestrunCommentsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/comments/%', [ProjectId, TestRunId, CommentId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrunCommentsSinglePatchRequest), nil);
end;

function TPolarionClient.GetTestRunTestParameterDefinitions(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparameterDefinitionsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testparameterdefinitions', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsListGetResponse));
end;

function TPolarionClient.PostTestRunParameterDefinitions(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8;
  const Payload: TPolarionTestparameterDefinitionsListPostRequest): TPolarionTestparameterDefinitionsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testparameterdefinitions', [ProjectId, TestRunId], [], [],
    Payload, result, TypeInfo(TPolarionTestparameterDefinitionsListPostRequest), TypeInfo(TPolarionTestparameterDefinitionsListPostResponse));
end;

procedure TPolarionClient.DeleteTestRunTestParameterDefinition(
  const ProjectId: RawUtf8; const TestRunId: RawUtf8; const TestParamId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testparameterdefinitions/%', [ProjectId, TestRunId, TestParamId], [], []);
end;

function TPolarionClient.GetTestRunTestParameterDefinition(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestParamId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparameterDefinitionsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testparameterdefinitions/%', [ProjectId, TestRunId, TestParamId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsSingleGetResponse));
end;

procedure TPolarionClient.DeleteTestRunTestParameters(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Payload: TPolarionTestparametersListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testparameters', [ProjectId, TestRunId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestparametersListDeleteRequest), nil);
end;

function TPolarionClient.GetTestRunTestParameters(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparametersListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testparameters', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparametersListGetResponse));
end;

function TPolarionClient.PostTestRunTestParameters(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8;
  const Payload: TPolarionTestparametersListPostRequest): TPolarionTestparametersListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testparameters', [ProjectId, TestRunId], [], [],
    Payload, result, TypeInfo(TPolarionTestparametersListPostRequest), TypeInfo(TPolarionTestparametersListPostResponse));
end;

procedure TPolarionClient.DeleteTestRunTestParameter(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestParamId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testparameters/%', [ProjectId, TestRunId, TestParamId], [], []);
end;

function TPolarionClient.GetTestRunTestParameter(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestParamId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparametersSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testparameters/%', [ProjectId, TestRunId, TestParamId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparametersSingleGetResponse));
end;

function TPolarionClient.GetTestRecords(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8; const Revision: RawUtf8;
  const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
  const TestResultId: RawUtf8): TPolarionTestrecordsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords', [ProjectId, TestRunId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision,
    'testCaseProjectId', TestCaseProjectId,
    'testCaseId', TestCaseId,
    'testResultId', TestResultId], [],
    result, TypeInfo(TPolarionTestrecordsListGetResponse));
end;

procedure TPolarionClient.PatchTestRecords(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const Payload: TPolarionTestrecordsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords', [ProjectId, TestRunId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrecordsListPatchRequest), nil);
end;

function TPolarionClient.PostTestRecords(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8;
  const Payload: TPolarionTestrecordsListPostRequest): TPolarionTestrecordsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testrecords', [ProjectId, TestRunId], [], [],
    Payload, result, TypeInfo(TPolarionTestrecordsListPostRequest), TypeInfo(TPolarionTestrecordsListPostResponse));
end;

procedure TPolarionClient.DeleteTestRecord(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], []);
end;

function TPolarionClient.GetTestRecord(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrecordsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrecordsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestRecord(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Payload: TPolarionTestrecordsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords/%/%/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrecordsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeleteTestRecordAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Payload: TPolarionTestrecordAttachmentsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTestrecordAttachmentsListDeleteRequest), nil);
end;

function TPolarionClient.GetTestRecordAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrecordAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrecordAttachmentsListGetResponse));
end;

function TPolarionClient.PostTestRecordAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8;
  const Iteration: RawUtf8): TPolarionTestrecordAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testrecords/%/%/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    result, TypeInfo(TPolarionTestrecordAttachmentsListPostResponse));
end;

procedure TPolarionClient.DeleteTestRecordAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, AttachmentId], [], []);
end;

function TPolarionClient.GetTestRecordAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const AttachmentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestrecordAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestrecordAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestRecordAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords/%/%/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, AttachmentId], [], []);
end;

procedure TPolarionClient.GetTestRecordAttachmentContent(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const AttachmentId: RawUtf8;
  const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/attachments/%/content', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, AttachmentId], [
    'revision', Revision], []);
end;

function TPolarionClient.GetTestRecordTestParameters(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparametersListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/testparameters', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparametersListGetResponse));
end;

function TPolarionClient.PostTestRecordTestParameters(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Payload: TPolarionTestparametersListPostRequest): TPolarionTestparametersListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testrecords/%/%/%/testparameters', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    Payload, result, TypeInfo(TPolarionTestparametersListPostRequest), TypeInfo(TPolarionTestparametersListPostResponse));
end;

procedure TPolarionClient.DeleteTestRecordTestParameter(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestParamId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%/testparameters/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestParamId], [], []);
end;

function TPolarionClient.GetTestRecordTestParameter(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestParamId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparametersSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/testparameters/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestParamId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparametersSingleGetResponse));
end;

function TPolarionClient.GetTestStepResults(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepResultsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepResultsListGetResponse));
end;

procedure TPolarionClient.PatchTestStepResults(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Payload: TPolarionTeststepResultsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepResultsListPatchRequest), nil);
end;

function TPolarionClient.PostTestStepResults(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const Payload: TPolarionTeststepResultsListPostRequest): TPolarionTeststepResultsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration], [], [],
    Payload, result, TypeInfo(TPolarionTeststepResultsListPostRequest), TypeInfo(TPolarionTeststepResultsListPostResponse));
end;

function TPolarionClient.GetTestStepResult(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepResultsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepResultsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestStepResult(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const Payload: TPolarionTeststepResultsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepResultsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeleteTestStepResultAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const Payload: TPolarionTeststepresultAttachmentsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepresultAttachmentsListDeleteRequest), nil);
end;

function TPolarionClient.GetTestStepResultAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepresultAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepresultAttachmentsListGetResponse));
end;

function TPolarionClient.PostTestStepResultAttachments(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8;
  const TestStepIndex: RawUtf8): TPolarionTeststepresultAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex], [], [],
    result, TypeInfo(TPolarionTeststepresultAttachmentsListPostResponse));
end;

procedure TPolarionClient.DeleteTestStepResultAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const AttachmentId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex, AttachmentId], [], []);
end;

function TPolarionClient.GetTestStepResultAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const AttachmentId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepresultAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepresultAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestStepResultAttachment(const ProjectId: RawUtf8;
  const TestRunId: RawUtf8; const TestCaseProjectId: RawUtf8;
  const TestCaseId: RawUtf8; const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments/%', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex, AttachmentId], [], []);
end;

procedure TPolarionClient.GetTestStepResultAttachmentContent(
  const ProjectId: RawUtf8; const TestRunId: RawUtf8;
  const TestCaseProjectId: RawUtf8; const TestCaseId: RawUtf8;
  const Iteration: RawUtf8; const TestStepIndex: RawUtf8;
  const AttachmentId: RawUtf8; const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/testruns/%/testrecords/%/%/%/teststepresults/%/attachments/%/content', [ProjectId, TestRunId, TestCaseProjectId, TestCaseId, Iteration, TestStepIndex, AttachmentId], [
    'revision', Revision], []);
end;

procedure TPolarionClient.DeleteWorkItems(const ProjectId: RawUtf8;
  const Payload: TPolarionWorkitemsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems', [ProjectId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemsListDeleteRequest), nil);
end;

function TPolarionClient.GetWorkItems(const ProjectId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems', [ProjectId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemsListGetResponse));
end;

procedure TPolarionClient.PatchWorkItems(const ProjectId: RawUtf8;
  const Payload: TPolarionWorkitemsListPatchRequest; const WorkflowAction: RawUtf8;
  const ChangeTypeTo: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/workitems', [ProjectId], [
    'workflowAction', WorkflowAction,
    'changeTypeTo', ChangeTypeTo], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemsListPatchRequest), nil);
end;

function TPolarionClient.PostWorkItems(const ProjectId: RawUtf8;
  const Payload: TPolarionWorkitemsListPostRequest): TPolarionWorkitemsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems', [ProjectId], [], [],
    Payload, result, TypeInfo(TPolarionWorkitemsListPostRequest), TypeInfo(TPolarionWorkitemsListPostResponse));
end;

function TPolarionClient.GetWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%', [ProjectId, WorkItemId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemsSingleGetResponse));
end;

procedure TPolarionClient.PatchWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Payload: TPolarionWorkitemsSinglePatchRequest;
  const WorkflowAction: RawUtf8; const ChangeTypeTo: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%', [ProjectId, WorkItemId], [
    'workflowAction', WorkflowAction,
    'changeTypeTo', ChangeTypeTo], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemsSinglePatchRequest), nil);
end;

function TPolarionClient.GetWorkflowActionsForWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; PageSize: integer; PageNumber: integer;
  const Revision: RawUtf8): TPolarionWorkflowActionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/workitems/%/actions/getWorkflowActions', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkflowActionsActionResponseBody));
end;

procedure TPolarionClient.MoveFromDocument(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8);
begin
  fClient.Request('POST', '/projects/%/workitems/%/actions/moveFromDocument', [ProjectId, WorkItemId], [], []);
end;

procedure TPolarionClient.MoveToDocument(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionMoveWorkItemToDocumentRequestBody);
begin
  fClient.Request('POST', '/projects/%/workitems/%/actions/moveToDocument', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionMoveWorkItemToDocumentRequestBody), nil);
end;

procedure TPolarionClient.DeleteApprovals(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionWorkitemApprovalsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/approvals', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemApprovalsListDeleteRequest), nil);
end;

function TPolarionClient.GetWorkItemApprovals(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemApprovalsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/approvals', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemApprovalsListGetResponse));
end;

procedure TPolarionClient.PatchWorkItemApprovals(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionWorkitemApprovalsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/approvals', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemApprovalsListPatchRequest), nil);
end;

function TPolarionClient.PostWorkItemApprovals(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionWorkitemApprovalsListPostRequest): TPolarionWorkitemApprovalsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/approvals', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionWorkitemApprovalsListPostRequest), TypeInfo(TPolarionWorkitemApprovalsListPostResponse));
end;

procedure TPolarionClient.DeleteApproval(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const UserId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/approvals/%', [ProjectId, WorkItemId, UserId], [], []);
end;

function TPolarionClient.GetWorkItemApproval(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const UserId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemApprovalsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/approvals/%', [ProjectId, WorkItemId, UserId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemApprovalsSingleGetResponse));
end;

procedure TPolarionClient.PatchWorkItemApproval(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const UserId: RawUtf8;
  const Payload: TPolarionWorkitemApprovalsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/approvals/%', [ProjectId, WorkItemId, UserId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemApprovalsSinglePatchRequest), nil);
end;

function TPolarionClient.GetWorkItemAttachments(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemAttachmentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/attachments', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemAttachmentsListGetResponse));
end;

function TPolarionClient.PostWorkItemAttachments(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8): TPolarionWorkitemAttachmentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/attachments', [ProjectId, WorkItemId], [], [],
    result, TypeInfo(TPolarionWorkitemAttachmentsListPostResponse));
end;

procedure TPolarionClient.DeleteWorkItemAttachment(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/attachments/%', [ProjectId, WorkItemId, AttachmentId], [], []);
end;

function TPolarionClient.GetWorkItemAttachment(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const AttachmentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemAttachmentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/attachments/%', [ProjectId, WorkItemId, AttachmentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemAttachmentsSingleGetResponse));
end;

procedure TPolarionClient.PatchWorkItemAttachment(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const AttachmentId: RawUtf8);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/attachments/%', [ProjectId, WorkItemId, AttachmentId], [], []);
end;

procedure TPolarionClient.GetWorkItemAttachmentContent(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const AttachmentId: RawUtf8; const Revision: RawUtf8);
begin
  fClient.Request('GET', '/projects/%/workitems/%/attachments/%/content', [ProjectId, WorkItemId, AttachmentId], [
    'revision', Revision], []);
end;

function TPolarionClient.GetBacklinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionLinkedworkitemsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/backlinkedworkitems', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionLinkedworkitemsListGetResponse));
end;

function TPolarionClient.PostBacklinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionBacklinkedworkitemsListPostRequest): TPolarionLinkedworkitemsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/backlinkedworkitems', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionBacklinkedworkitemsListPostRequest), TypeInfo(TPolarionLinkedworkitemsListPostResponse));
end;

function TPolarionClient.GetComments(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemCommentsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/comments', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemCommentsListGetResponse));
end;

function TPolarionClient.PostComments(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionWorkitemCommentsListPostRequest): TPolarionWorkitemCommentsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/comments', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionWorkitemCommentsListPostRequest), TypeInfo(TPolarionWorkitemCommentsListPostResponse));
end;

function TPolarionClient.GetComment(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const CommentId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkitemCommentsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/comments/%', [ProjectId, WorkItemId, CommentId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkitemCommentsSingleGetResponse));
end;

procedure TPolarionClient.PatchComment(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const CommentId: RawUtf8;
  const Payload: TPolarionWorkitemCommentsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/comments/%', [ProjectId, WorkItemId, CommentId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkitemCommentsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeleteExternallyLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionExternallylinkedworkitemsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/externallylinkedworkitems', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionExternallylinkedworkitemsListDeleteRequest), nil);
end;

function TPolarionClient.GetExternallyLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionExternallylinkedworkitemsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/externallylinkedworkitems', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionExternallylinkedworkitemsListGetResponse));
end;

function TPolarionClient.PostExternallyLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionExternallylinkedworkitemsListPostRequest): TPolarionExternallylinkedworkitemsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/externallylinkedworkitems', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionExternallylinkedworkitemsListPostRequest), TypeInfo(TPolarionExternallylinkedworkitemsListPostResponse));
end;

procedure TPolarionClient.DeleteExternallyLinkedWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RoleId: RawUtf8; const Hostname: RawUtf8;
  const TargetProjectId: RawUtf8; const LinkedWorkItemId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/externallylinkedworkitems/%/%/%/%', [ProjectId, WorkItemId, RoleId, Hostname, TargetProjectId, LinkedWorkItemId], [], []);
end;

function TPolarionClient.GetExternallyLinkedWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RoleId: RawUtf8; const Hostname: RawUtf8;
  const TargetProjectId: RawUtf8; const LinkedWorkItemId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionExternallylinkedworkitemsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/externallylinkedworkitems/%/%/%/%', [ProjectId, WorkItemId, RoleId, Hostname, TargetProjectId, LinkedWorkItemId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionExternallylinkedworkitemsSingleGetResponse));
end;

function TPolarionClient.GetFeatureSelections(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionFeatureselectionsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/featureselections', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionFeatureselectionsListGetResponse));
end;

function TPolarionClient.GetFeatureSelection(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const SelectionTypeId: RawUtf8;
  const TargetProjectId: RawUtf8; const TargetWorkItemId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionFeatureselectionsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/featureselections/%/%/%', [ProjectId, WorkItemId, SelectionTypeId, TargetProjectId, TargetWorkItemId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionFeatureselectionsSingleGetResponse));
end;

function TPolarionClient.GetAvailableEnumOptionsForWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const FieldId: RawUtf8; PageSize: integer;
  PageNumber: integer): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/workitems/%/fields/%/actions/getAvailableOptions', [ProjectId, WorkItemId, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

function TPolarionClient.GetCurrentEnumOptionsForWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const FieldId: RawUtf8; PageSize: integer;
  PageNumber: integer;
  const Revision: RawUtf8): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/workitems/%/fields/%/actions/getCurrentOptions', [ProjectId, WorkItemId, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'revision', Revision], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

procedure TPolarionClient.DeleteOslcResources(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionLinkedoslcresourcesListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/linkedoslcresources', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLinkedoslcresourcesListDeleteRequest), nil);
end;

function TPolarionClient.GetOslcResources(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8; const Query: RawUtf8;
  const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionLinkedoslcresourcesListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/linkedoslcresources', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionLinkedoslcresourcesListGetResponse));
end;

function TPolarionClient.PostOslcResources(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionLinkedoslcresourcesListPostRequest): TPolarionLinkedoslcresourcesListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/linkedoslcresources', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionLinkedoslcresourcesListPostRequest), TypeInfo(TPolarionLinkedoslcresourcesListPostResponse));
end;

procedure TPolarionClient.DeleteLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Payload: TPolarionLinkedworkitemsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/linkedworkitems', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLinkedworkitemsListDeleteRequest), nil);
end;

function TPolarionClient.GetLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionLinkedworkitemsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/linkedworkitems', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionLinkedworkitemsListGetResponse));
end;

function TPolarionClient.PostLinkedWorkItems(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionLinkedworkitemsListPostRequest): TPolarionLinkedworkitemsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/linkedworkitems', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionLinkedworkitemsListPostRequest), TypeInfo(TPolarionLinkedworkitemsListPostResponse));
end;

procedure TPolarionClient.DeleteLinkedWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
  const LinkedWorkItemId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/linkedworkitems/%/%/%', [ProjectId, WorkItemId, RoleId, TargetProjectId, LinkedWorkItemId], [], []);
end;

function TPolarionClient.GetLinkedWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
  const LinkedWorkItemId: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionLinkedworkitemsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/linkedworkitems/%/%/%', [ProjectId, WorkItemId, RoleId, TargetProjectId, LinkedWorkItemId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionLinkedworkitemsSingleGetResponse));
end;

procedure TPolarionClient.PatchLinkedWorkItem(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RoleId: RawUtf8; const TargetProjectId: RawUtf8;
  const LinkedWorkItemId: RawUtf8;
  const Payload: TPolarionLinkedworkitemsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/linkedworkitems/%/%/%', [ProjectId, WorkItemId, RoleId, TargetProjectId, LinkedWorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionLinkedworkitemsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeleteWorkItemsRelationship(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
  const Payload: TPolarionRelationshipsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/relationships/%', [ProjectId, WorkItemId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionRelationshipsListDeleteRequest), nil);
end;

function TPolarionClient.GetWorkItemsRelationships(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RelationshipId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Revision: RawUtf8): variant;
begin
  fClient.Request('GET', '/projects/%/workitems/%/relationships/%', [ProjectId, WorkItemId, RelationshipId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(variant));
end;

procedure TPolarionClient.PatchWorkItemRelationships(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/relationships/%', [ProjectId, WorkItemId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

procedure TPolarionClient.PostWorkItemRelationships(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const RelationshipId: RawUtf8; const Payload: variant);
begin
  fClient.Request('POST', '/projects/%/workitems/%/relationships/%', [ProjectId, WorkItemId, RelationshipId], [], [],
    Payload, {dummy:}self, TypeInfo(variant), nil);
end;

function TPolarionClient.GetWorkItemTestParameterDefinitions(
  const ProjectId: RawUtf8; const WorkItemId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparameterDefinitionsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/testparameterdefinitions', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsListGetResponse));
end;

function TPolarionClient.GetWorkItemTestParameterDefinition(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const TestParamId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTestparameterDefinitionsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/testparameterdefinitions/%', [ProjectId, WorkItemId, TestParamId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTestparameterDefinitionsSingleGetResponse));
end;

procedure TPolarionClient.DeleteTestSteps(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Payload: TPolarionTeststepsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/teststeps', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepsListDeleteRequest), nil);
end;

function TPolarionClient.GetTestSteps(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/teststeps', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepsListGetResponse));
end;

procedure TPolarionClient.PatchTestSteps(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Payload: TPolarionTeststepsListPatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/teststeps', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepsListPatchRequest), nil);
end;

function TPolarionClient.PostTestSteps(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionTeststepsListPostRequest): TPolarionTeststepsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/teststeps', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionTeststepsListPostRequest), TypeInfo(TPolarionTeststepsListPostResponse));
end;

procedure TPolarionClient.DeleteTestStep(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const TestStepIndex: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/teststeps/%', [ProjectId, WorkItemId, TestStepIndex], [], []);
end;

function TPolarionClient.GetTestStep(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const TestStepIndex: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionTeststepsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/teststeps/%', [ProjectId, WorkItemId, TestStepIndex], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionTeststepsSingleGetResponse));
end;

procedure TPolarionClient.PatchTestStep(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const TestStepIndex: RawUtf8;
  const Payload: TPolarionTeststepsSinglePatchRequest);
begin
  fClient.Request('PATCH', '/projects/%/workitems/%/teststeps/%', [ProjectId, WorkItemId, TestStepIndex], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionTeststepsSinglePatchRequest), nil);
end;

procedure TPolarionClient.DeleteWorkRecords(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Payload: TPolarionWorkrecordsListDeleteRequest);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/workrecords', [ProjectId, WorkItemId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionWorkrecordsListDeleteRequest), nil);
end;

function TPolarionClient.GetWorkRecords(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const Fields: TPolarionSparseFields; PageSize: integer;
  PageNumber: integer; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkrecordsListGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/workrecords', [ProjectId, WorkItemId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkrecordsListGetResponse));
end;

function TPolarionClient.PostWorkRecords(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8;
  const Payload: TPolarionWorkrecordsListPostRequest): TPolarionWorkrecordsListPostResponse;
begin
  fClient.Request('POST', '/projects/%/workitems/%/workrecords', [ProjectId, WorkItemId], [], [],
    Payload, result, TypeInfo(TPolarionWorkrecordsListPostRequest), TypeInfo(TPolarionWorkrecordsListPostResponse));
end;

procedure TPolarionClient.DeleteWorkRecord(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const WorkRecordId: RawUtf8);
begin
  fClient.Request('DELETE', '/projects/%/workitems/%/workrecords/%', [ProjectId, WorkItemId, WorkRecordId], [], []);
end;

function TPolarionClient.GetWorkRecord(const ProjectId: RawUtf8;
  const WorkItemId: RawUtf8; const WorkRecordId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionWorkrecordsSingleGetResponse;
begin
  fClient.Request('GET', '/projects/%/workitems/%/workrecords/%', [ProjectId, WorkItemId, WorkRecordId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionWorkrecordsSingleGetResponse));
end;

function TPolarionClient.GetAvailableEnumOptionsForWorkItemType(
  const ProjectId: RawUtf8; const FieldId: RawUtf8; PageSize: integer;
  PageNumber: integer; const _Type: RawUtf8): TPolarionEnumOptionsActionResponseBody;
begin
  fClient.Request('GET', '/projects/%/workitems/fields/%/actions/getAvailableOptions', [ProjectId, FieldId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    'type', _Type], [],
    result, TypeInfo(TPolarionEnumOptionsActionResponseBody));
end;

function TPolarionClient.CreateProject(
  const Payload: TPolarionCreateProjectRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/actions/createProject', [], [], [],
    Payload, result, TypeInfo(TPolarionCreateProjectRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.MarkProject(
  const Payload: TPolarionCreateProjectRequestBody): TPolarionJobsSinglePostResponse;
begin
  fClient.Request('POST', '/projects/actions/markProject', [], [], [],
    Payload, result, TypeInfo(TPolarionCreateProjectRequestBody), TypeInfo(TPolarionJobsSinglePostResponse));
end;

function TPolarionClient.GetProjectTemplates(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer;
  const Include: RawUtf8): TPolarionProjecttemplatesListGetResponse;
begin
  fClient.Request('GET', '/projecttemplates', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionProjecttemplatesListGetResponse));
end;

function TPolarionClient.GetRevisions(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8): TPolarionRevisionsListGetResponse;
begin
  fClient.Request('GET', '/revisions', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort], [],
    result, TypeInfo(TPolarionRevisionsListGetResponse));
end;

function TPolarionClient.GetRevision(const RepositoryName: RawUtf8;
  const Revision: RawUtf8; const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionRevisionsSingleGetResponse;
begin
  fClient.Request('GET', '/revisions/%/%', [RepositoryName, Revision], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionRevisionsSingleGetResponse));
end;

function TPolarionClient.GetRole(const RoleId: RawUtf8;
  const Fields: TPolarionSparseFields;
  const Include: RawUtf8): TPolarionGlobalrolesSingleGetResponse;
begin
  fClient.Request('GET', '/roles/%', [RoleId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include], [],
    result, TypeInfo(TPolarionGlobalrolesSingleGetResponse));
end;

function TPolarionClient.GetRepositorySpacePages(const SpaceId: RawUtf8;
  const Fields: TPolarionSparseFields; PageSize: integer; PageNumber: integer;
  const Include: RawUtf8; const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionPagesListGetResponse;
begin
  fClient.Request('GET', '/spaces/%/pages', [SpaceId], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionPagesListGetResponse));
end;

function TPolarionClient.GetCurrentUser(const Fields: TPolarionSparseFields;
  const Include: RawUtf8; const Revision: RawUtf8): TPolarionUsersSingleGetResponse;
begin
  fClient.Request('GET', '/user', [], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionUsersSingleGetResponse));
end;

function TPolarionClient.GetUserGroup(const GroupId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionUsergroupsSingleGetResponse;
begin
  fClient.Request('GET', '/usergroups/%', [GroupId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionUsergroupsSingleGetResponse));
end;

function TPolarionClient.GetUsers(const Fields: TPolarionSparseFields;
  PageSize: integer; PageNumber: integer; const Include: RawUtf8;
  const Query: RawUtf8; const Sort: RawUtf8;
  const Revision: RawUtf8): TPolarionUsersListGetResponse;
begin
  fClient.Request('GET', '/users', [], [
    'page[size]', PageSize,
    'page[number]', PageNumber,
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'query', Query,
    'sort', Sort,
    'revision', Revision], [],
    result, TypeInfo(TPolarionUsersListGetResponse));
end;

function TPolarionClient.PostUsers(
  const Payload: TPolarionUsersListPostRequest): TPolarionUsersListPostResponse;
begin
  fClient.Request('POST', '/users', [], [], [],
    Payload, result, TypeInfo(TPolarionUsersListPostRequest), TypeInfo(TPolarionUsersListPostResponse));
end;

function TPolarionClient.GetUser(const UserId: RawUtf8;
  const Fields: TPolarionSparseFields; const Include: RawUtf8;
  const Revision: RawUtf8): TPolarionUsersSingleGetResponse;
begin
  fClient.Request('GET', '/users/%', [UserId], [
    '=fields', DeepObjectEncode(@Fields, TypeInfo(TPolarionSparseFields), 'fields['),
    'include', Include,
    'revision', Revision], [],
    result, TypeInfo(TPolarionUsersSingleGetResponse));
end;

procedure TPolarionClient.PatchUser(const UserId: RawUtf8;
  const Payload: TPolarionUsersSinglePatchRequest);
begin
  fClient.Request('PATCH', '/users/%', [UserId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionUsersSinglePatchRequest), nil);
end;

procedure TPolarionClient.GetAvatar(const UserId: RawUtf8);
begin
  fClient.Request('GET', '/users/%/actions/getAvatar', [UserId], [], []);
end;

procedure TPolarionClient.SetLicense(const UserId: RawUtf8;
  const Payload: TPolarionSetLicenseRequestBody);
begin
  fClient.Request('POST', '/users/%/actions/setLicense', [UserId], [], [],
    Payload, {dummy:}self, TypeInfo(TPolarionSetLicenseRequestBody), nil);
end;

procedure TPolarionClient.UpdateAvatar(const UserId: RawUtf8);
begin
  fClient.Request('POST', '/users/%/actions/updateAvatar', [UserId], [], []);
end;


end.
