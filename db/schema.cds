namespace leverx_hw_2;
using { cuid, managed } from '@sap/cds/common';

@assert.unique: { employeeId: [employeeId] }
entity Employees : cuid {
  employeeId: String(50) @mandatory;
  firstName: String(100);
  lastName: String(100);
}

@assert.unique: { systemId: [systemId] }
entity Systems : cuid {
  systemId: String(50) @mandatory;
  systemName: String(100);
  systemType: String(50);
}

@assert.unique: { requestId: [requestId] }
entity AccessRequests : cuid, managed {
  requestId: String(50) @mandatory;
  justification: String(500) @mandatory;
  status: String(20) @mandatory;
  duration: Integer @mandatory;
  employee: Association to Employees @mandatory;
  system: Association to Systems @mandatory;
  approvalHistory: Composition of many ApprovalHistory on approvalHistory.request = $self;
}

@assert.unique: { entryId: [entryId] }
entity ApprovalHistory : cuid {
  entryId: String(50) @mandatory;
  decision: String(20);
  comments: String(500);
  entryDate: Date;
  request: Association to AccessRequests;
}

