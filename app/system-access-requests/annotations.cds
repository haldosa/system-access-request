using { leverx_hw_2Srv } from '../../srv/services.cds';

annotate leverx_hw_2Srv.AccessRequests with @UI.HeaderInfo: {
  TypeName: 'Access Request',
  TypeNamePlural: 'Access Requests',
  Title: { Value: requestId }
};

annotate leverx_hw_2Srv.AccessRequests with {
  ID @UI.Hidden;
  requestId     @title: 'Request ID';
  justification @title: 'Justification';
  status        @title: 'Status';
  duration      @title: 'Duration (days)';
  employee      @Common.Label: 'Employee';
  system        @Common.Label: 'System';
  approvalHistory @Common.Label: 'Approval History';
};

annotate leverx_hw_2Srv.AccessRequests with {
  status     @Common.FieldControl: #ReadOnly;
  createdAt  @Common.FieldControl: #ReadOnly;
  createdBy  @Common.FieldControl: #ReadOnly;
  modifiedAt @Common.FieldControl: #ReadOnly;
  modifiedBy @Common.FieldControl: #ReadOnly;
};

annotate leverx_hw_2Srv.AccessRequests with @UI.LineItem: [
  { $Type: 'UI.DataField', Value: requestId },
  { $Type: 'UI.DataField', Value: status },
  { $Type: 'UI.DataField', Value: duration },
  { $Type: 'UI.DataField', Label: 'Employee', Value: employee_ID },
  { $Type: 'UI.DataField', Label: 'System', Value: system_ID }
];

annotate leverx_hw_2Srv.AccessRequests with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType',
  Data: [
    { $Type: 'UI.DataField', Value: requestId },
    { $Type: 'UI.DataField', Value: justification },
    { $Type: 'UI.DataField', Value: status },
    { $Type: 'UI.DataField', Value: duration },
    { $Type: 'UI.DataField', Label: 'Employee', Value: employee_ID },
    { $Type: 'UI.DataField', Label: 'System', Value: system_ID },
    { $Type: 'UI.DataField', Label: 'Created At', Value: createdAt },
    { $Type: 'UI.DataField', Label: 'Created By', Value: createdBy },
    { $Type: 'UI.DataField', Label: 'Modified At', Value: modifiedAt },
    { $Type: 'UI.DataField', Label: 'Modified By', Value: modifiedBy }
  ]
};

annotate leverx_hw_2Srv.AccessRequests with @UI.Facets: [
  {
    $Type: 'UI.ReferenceFacet',
    ID: 'Main',
    Label: 'General Information',
    Target: '@UI.FieldGroup#Main'
  },
  {
    $Type: 'UI.ReferenceFacet',
    ID: 'ApprovalHistory',
    Label: 'Approval History',
    Target: 'approvalHistory/@UI.LineItem'
  }
];

annotate leverx_hw_2Srv.AccessRequests with @UI.SelectionFields: [
  employee_ID,
  system_ID,
  status
];

annotate leverx_hw_2Srv.AccessRequests with {
  employee @Common.ValueList: {
    CollectionPath: 'Employees',
    SearchSupported: true,
    Parameters: [
      {
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: employee_ID,
        ValueListProperty: 'ID'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'employeeId'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'firstName'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'lastName'
      }
    ]
  };

  system @Common.ValueList: {
    CollectionPath: 'Systems',
    SearchSupported: true,
    Parameters: [
      {
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: system_ID,
        ValueListProperty: 'ID'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'systemName'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'systemId'
      },
      {
        $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'systemType'
      }
    ]
  };
};
annotate leverx_hw_2Srv.AccessRequests with {
  employee @Common.Text: {
    $value: employee.firstName,
    ![@UI.TextArrangement]: #TextOnly
  };

  system @Common.Text: {
    $value: system.systemName,
    ![@UI.TextArrangement]: #TextOnly
  };
};
annotate leverx_hw_2Srv.AccessRequests with @UI.Identification: [
  { $Type: 'UI.DataField', Value: requestId },
  {
    $Type: 'UI.DataFieldForAction',
    Label: 'Approve',
    Action: 'leverx_hw_2Srv.approve',
    InvocationGrouping: #Isolated
  },
  {
    $Type: 'UI.DataFieldForAction',
    Label: 'Reject',
    Action: 'leverx_hw_2Srv.reject',
    InvocationGrouping: #Isolated
  }
];

annotate leverx_hw_2Srv.ApprovalHistory with @UI.HeaderInfo: {
  TypeName: 'Approval History',
  TypeNamePlural: 'Approval History',
  Title: { Value: entryId }
};

annotate leverx_hw_2Srv.ApprovalHistory with @(
  Capabilities.InsertRestrictions.Insertable: false,
  Capabilities.UpdateRestrictions.Updatable: false,
  Capabilities.DeleteRestrictions.Deletable: false
);

annotate leverx_hw_2Srv.ApprovalHistory with {
  ID @UI.Hidden;
  entryId   @title: 'Entry ID'    @Common.FieldControl: #ReadOnly;
  decision  @title: 'Decision'    @Common.FieldControl: #ReadOnly;
  comments  @title: 'Comments'    @Common.FieldControl: #ReadOnly;
  entryDate @title: 'Entry Date'  @Common.FieldControl: #ReadOnly;
  request   @Common.Label: 'Access Request';
};

annotate leverx_hw_2Srv.ApprovalHistory with @UI.LineItem: [
  { $Type: 'UI.DataField', Value: entryId },
  { $Type: 'UI.DataField', Value: decision },
  { $Type: 'UI.DataField', Value: comments },
  { $Type: 'UI.DataField', Value: entryDate }
];

annotate leverx_hw_2Srv.Employees with {
  employeeId @Search.defaultSearchElement;
  firstName  @Search.defaultSearchElement;
  lastName   @Search.defaultSearchElement;
};

annotate leverx_hw_2Srv.Systems with {
  systemId   @Search.defaultSearchElement;
  systemName @Search.defaultSearchElement;
  systemType @Search.defaultSearchElement;
};