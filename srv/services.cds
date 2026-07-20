using { leverx_hw_2 as my } from '../db/schema.cds';

@path: '/service/leverx_hw_2'
@requires: 'authenticated-user'
service leverx_hw_2Srv {
  entity Employees as projection on my.Employees;
  entity Systems as projection on my.Systems;
  @odata.draft.enabled
  entity AccessRequests as projection on my.AccessRequests actions {
    @requires: 'admin'
    action approve(comment: String(500)) returns AccessRequests;

    @requires: 'admin'
    action reject(comment: String(500)) returns AccessRequests;
  };
  entity ApprovalHistory as projection on my.ApprovalHistory; 
}

annotate leverx_hw_2Srv.Employees with @restrict: [
  {
    grant: 'READ',
    to: ['viewer', 'admin']
  },
  {
    grant: ['CREATE', 'UPDATE', 'DELETE'],
    to: 'admin'
  }
];

annotate leverx_hw_2Srv.Systems with @restrict: [
  {
    grant: 'READ',
    to: ['viewer', 'admin']
  },
  {
    grant: ['CREATE', 'UPDATE', 'DELETE'],
    to: 'admin'
  }
];

annotate leverx_hw_2Srv.AccessRequests with @restrict: [
  {
    grant: ['READ', 'CREATE'],
    to: ['viewer', 'admin']
  },
  {
    grant: ['UPDATE', 'DELETE', 'approve', 'reject'],
    to: 'admin'
  }
];

annotate leverx_hw_2Srv.ApprovalHistory with @restrict: [
  {
    grant: 'READ',
    to: ['viewer', 'admin']
  },
  {
    grant: ['CREATE', 'UPDATE', 'DELETE'],
    to: 'admin'
  }
];